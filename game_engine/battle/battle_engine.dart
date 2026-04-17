import 'dart:math';

import 'package:fantarise/src/domain/models/fa_battle.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_ability.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/game_engine/battle/battle_configs/battle_configs.dart';
import 'package:fantarise/src/game_engine/battle/battle_events/battle_events.dart';
import 'package:fantarise/src/game_engine/battle/battle_log.dart';
import 'package:fantarise/src/game_engine/battle/battle_result.dart';
import 'package:fantarise/src/game_engine/battle/battle_state.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/settings/constants/icons.dart';

class BattleEngine {
  final Random _rng;

  BattleEngine({Random? rng}) : _rng = rng ?? Random.secure();

  BattleState createInitialState({
    required List<FaCreature> playerCreatures,
    required FaBattle battleConfig,
    List<BattleEffect> environmentEffects = const [],
    List<BattleEffect> playerSideEffects = const [],
    List<BattleEffect> enemySideEffects = const [],
    bool isBossEncounter = false,
  }) {
    return BattleState.initial(
      playerCreatures: _prepareCreaturesForBattle(playerCreatures),
      enemyCreatures: _prepareCreaturesForBattle(battleConfig.enemyCreatures),
      environmentEffects: environmentEffects,
      playerSideEffects: playerSideEffects,
      enemySideEffects: enemySideEffects,
      isBossEncounter: isBossEncounter,
    );
  }

  EngineResult tick(
    BattleState state, {
    BattleCommand? command,
    BattleCommand? enemyCommand,
    bool autoSelectPlayerCommand = false,
    bool autoSelectEnemyCommand = true,
  }) {
    final run = _BattleRun(state.copyWith(clearAwaitingInput: true));

    if (run.state.ended) {
      run.pushFrame(
        BattleFrameType.battleEnd,
        events: [TextLog('Battle already ended.')],
        logs: [
          const _PendingLog(
            source: 'system',
            definition: BattleLogDefinitions.ignoredTick,
            description: 'Battle already ended.',
          ),
        ],
      );
      return run.finish();
    }

    if (!run.state.started) {
      _ensureOpeningActives(run);
    } else {
      _ensureActive(run, Side.player);
      _ensureActive(run, Side.enemy);
    }
    _checkBattleEnd(run);
    if (run.state.ended) {
      return run.finish();
    }

    final playerCommand = command?.side == Side.player
        ? command
        : (autoSelectPlayerCommand
            ? _buildAutoCommand(run.state, Side.player)
            : null);

    final resolvedPlayerCommand = playerCommand;
    final resolvedEnemyCommand = enemyCommand?.side == Side.enemy
        ? enemyCommand!
        : (autoSelectEnemyCommand
            ? _buildAutoCommand(run.state, Side.enemy)
            : BasicAttack(side: Side.enemy));

    if (resolvedPlayerCommand == null) {
      run.state = run.state.copyWith(awaitingInputFrom: Side.player);
      run.pushFrame(
        BattleFrameType.awaitingInput,
        events: [PlayerInputRequested(Side.player)],
        logs: [
          const _PendingLog(
            source: 'system',
            definition: BattleLogDefinitions.awaitInput,
            description: 'Waiting for player command.',
            icon: FAIcons.time,
          ),
        ],
      );
      return run.finish(
        preparedEnemyCommand: resolvedEnemyCommand,
      );
    }

    run.state = run.state.copyWith(
      started: true,
      turnNumber: run.state.turnNumber + 1,
      clearAwaitingInput: true,
    );
    run.pushFrame(
      BattleFrameType.turnStart,
      events: [TurnStarted(run.state.turnNumber)],
      logs: [
        _PendingLog(
          source: 'system',
          definition: BattleLogDefinitions.turnStart,
          description: 'Turn ${run.state.turnNumber} started.',
        ),
      ],
    );

    _resolveEnvironmentEffects(run, EffectTiming.onTurnStart);
    _resolveBattleEffects(run, EffectTiming.onTurnStart);
    _checkBattleEnd(run);
    if (run.state.ended) {
      return run.finish();
    }

    final order = _initiativeOrder(run.state);
    final commands = <Side, BattleCommand>{
      Side.player: resolvedPlayerCommand,
      Side.enemy: resolvedEnemyCommand,
    };

    final firstOutcome = _resolveAction(
      run,
      order.first,
      commands[order.first]!,
    );
    _checkBattleEnd(run);
    if (run.state.ended) {
      return run.finish();
    }

    if (!firstOutcome.skipOpponentTurn) {
      _resolveAction(
        run,
        order.last,
        commands[order.last]!,
      );
      _checkBattleEnd(run);
      if (run.state.ended) {
        return run.finish();
      }
    }

    _resolveEnvironmentEffects(run, EffectTiming.onTurnEnd);
    _resolveBattleEffects(run, EffectTiming.onTurnEnd);
    _decreaseAndExpireEffects(run);
    _checkBattleEnd(run);

    if (!run.state.ended) {
      run.pushFrame(
        BattleFrameType.turnEnd,
        events: [TurnEnded(run.state.turnNumber)],
        logs: [
          _PendingLog(
            source: 'system',
            definition: BattleLogDefinitions.turnEnd,
            description: 'Turn ${run.state.turnNumber} ended.',
          ),
        ],
      );
    }

    return run.finish();
  }

  void _ensureOpeningActives(_BattleRun run) {
    final setupEvents = <BattleStateEvent>[];
    final setupLogs = <_PendingLog>[];
    var nextState = run.state;

    for (final side in const [Side.player, Side.enemy]) {
      final loadout = nextState.loadoutFor(side);
      if (loadout.active != null) {
        continue;
      }

      final nextIndex = loadout.nextAvailableIndex();
      if (nextIndex == null) {
        continue;
      }

      final nextBench = List<FaCreature>.from(loadout.loadout);
      final nextActive = nextBench.removeAt(nextIndex);

      nextState = nextState.withLoadout(
        side,
        loadout.copyWith(
          loadout: nextBench,
          active: nextActive,
        ),
      );

      setupEvents.add(
        ActiveSwapped(
          side: side,
          from: -1,
          to: nextIndex,
          reason: 'set_active',
        ),
      );
      setupLogs.add(
        _PendingLog(
          source: side.label,
          definition: BattleLogDefinitions.setActive,
          description: '${nextActive.name} became active.',
          creature: nextActive,
          icon: FAIcons.travel,
        ),
      );
    }

    if (setupEvents.isEmpty) {
      return;
    }

    run.state = nextState;
    run.pushFrame(
      BattleFrameType.setup,
      events: setupEvents,
      logs: setupLogs,
    );
  }

  BattleCommand _buildAutoCommand(BattleState state, Side side) {
    final active = state.loadoutFor(side).active;
    if (active == null) {
      return BasicAttack(side: side);
    }

    final power = state.powerFor(side);
    final healThreshold = active.stamina * 0.35;
    if (power >= BattleConfig.powerCostOfItemUse &&
        active.currentStamina <= healThreshold) {
      return UseItem(
        side: side,
        itemId: 'battle_potion',
        healAmount: max(12, active.stamina * 0.25),
      );
    }

    final affordableAbilities = active.abilities
        .where((ability) =>
            ability.energyCost <= power && _canUseAbilityInBattle(ability))
        .toList(growable: false)
      ..sort((a, b) => _abilityPriorityScore(state, side, b).compareTo(
            _abilityPriorityScore(state, side, a),
          ));

    if (affordableAbilities.isNotEmpty) {
      final ability = affordableAbilities.first;
      return UseAbility(
        side: side,
        abilityId: ability.id.isNotEmpty ? ability.id : ability.abilityId,
      );
    }

    return BasicAttack(side: side);
  }

  int _abilityPriorityScore(BattleState state, Side side, FaAbility ability) {
    if (ability.abilityType == AbilityType.demage) {
      return previewAbilityDamage(
            state: state,
            side: side,
            ability: ability,
          ).value ??
          0;
    }

    return (ability.value ?? 0).round();
  }

  List<Side> _initiativeOrder(BattleState state) {
    final player = _resolvedActiveCreature(state, Side.player);
    final enemy = _resolvedActiveCreature(state, Side.enemy);
    if (player == null || enemy == null) {
      return const [Side.player, Side.enemy];
    }

    if (player.speed == enemy.speed) {
      return _rng.nextBool()
          ? const [Side.player, Side.enemy]
          : const [Side.enemy, Side.player];
    }

    return player.speed > enemy.speed
        ? const [Side.player, Side.enemy]
        : const [Side.enemy, Side.player];
  }

  void _ensureActive(_BattleRun run, Side side) {
    final loadout = run.state.loadoutFor(side);
    if (loadout.active != null) {
      return;
    }

    final nextIndex = loadout.nextAvailableIndex();
    if (nextIndex == null) {
      return;
    }

    final nextBench = List<FaCreature>.from(loadout.loadout);
    final nextActive = nextBench.removeAt(nextIndex);

    run.state = run.state.withLoadout(
      side,
      loadout.copyWith(
        loadout: nextBench,
        active: nextActive,
      ),
    );

    run.pushFrame(
      BattleFrameType.setup,
      events: [
        ActiveSwapped(
          side: side,
          from: -1,
          to: nextIndex,
          reason: 'set_active',
        ),
      ],
      logs: [
        _PendingLog(
          source: side.label,
          definition: BattleLogDefinitions.setActive,
          description: '${nextActive.name} became active.',
          creature: nextActive,
          icon: FAIcons.travel,
        ),
      ],
    );
  }

  _ActionOutcome _resolveAction(
    _BattleRun run,
    Side side,
    BattleCommand command,
  ) {
    if (run.state.ended) {
      return const _ActionOutcome();
    }

    final beforeEffectsChanged = _resolveTargetedEffects(
      run,
      side,
      EffectTiming.onBeforeAction,
    );
    if (beforeEffectsChanged && run.state.ended) {
      return const _ActionOutcome();
    }

    final active = run.state.loadoutFor(side).active;
    if (active == null) {
      run.pushFrame(
        BattleFrameType.action,
        events: [
          ActionSkipped(
            side: side,
            reason: 'No active creature.',
          ),
        ],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.skipAction,
            description: 'No active creature is selected.',
            icon: FAIcons.time,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    if (active.currentStamina <= 0) {
      run.pushFrame(
        BattleFrameType.action,
        events: [
          ActionSkipped(
            side: side,
            reason: 'Active creature is defeated.',
          ),
        ],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.skipAction,
            description: '${active.name} is defeated.',
            creature: active,
            icon: FAIcons.skull,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    if (_isStunned(run.state, side)) {
      run.pushFrame(
        BattleFrameType.action,
        events: [
          ActionSkipped(
            side: side,
            reason: 'Stunned',
          ),
        ],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.stunned,
            description: '${active.name} is stunned and cannot act.',
            creature: active,
            effect: _firstStunEffect(run.state, side),
            icon: FAIcons.time,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    final outcome = switch (command) {
      BasicAttack() => _resolveBasicAttack(run, side),
      UseAbility() => _resolveAbility(run, side, command.abilityId),
      UseItem() => _resolveItem(run, command),
      SwapActive() => _resolveSwap(run, command),
    };

    if (!run.state.ended) {
      _resolveTargetedEffects(run, side, EffectTiming.onAfterAction);
    }

    return outcome;
  }

  _ActionOutcome _resolveBasicAttack(_BattleRun run, Side side) {
    final attacker = _resolvedActiveCreature(run.state, side);
    final defender = _resolvedActiveCreature(run.state, side.opponent);
    if (attacker == null || defender == null) {
      return const _ActionOutcome();
    }

    final accuracy = _normalizeAccuracy(attacker.attackAccuracy);
    if (_rng.nextDouble() > accuracy) {
      run.pushFrame(
        BattleFrameType.action,
        events: [TextLog('${attacker.name} missed the attack.')],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.attackMiss,
            description: '${attacker.name} missed the attack.',
            creature: attacker,
            icon: FAIcons.attack,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    final damage = max(1, getCreatureAttackDemage(attacker, defender).round());
    return _applyOffensiveResolution(
      run,
      side: side,
      damage: damage,
      logDefinition: BattleLogDefinitions.attackDamage,
      description: '${attacker.name} dealt $damage damage to ${defender.name}.',
      sourceLabel: 'basic_attack',
      actionLabel: 'Basic Attack',
      icon: FAIcons.attack,
    );
  }

  _ActionOutcome _resolveAbility(
    _BattleRun run,
    Side side,
    String abilityId,
  ) {
    final rawActive = run.state.loadoutFor(side).active;
    final attacker = _resolvedActiveCreature(run.state, side);
    if (rawActive == null || attacker == null) {
      return const _ActionOutcome();
    }

    final ability = rawActive.abilities.firstWhere(
      (item) => item.id == abilityId || item.abilityId == abilityId,
      orElse: () => const FaAbility(
        abilityId: '',
        name: '',
        description: '',
        image: '',
        energyCost: 0,
        creditCost: 0,
        isObtainableByPlayerCreature: false,
        rarity: Rarity.common,
        type: Type.neutral,
        abilityType: AbilityType.demage,
        target: AbilityTarget.oponent,
        targetScope: AbilityTargetScope.singleTarget,
        abilityValueType: AbilityValueType.flat,
      ),
    );

    if (ability.abilityId.isEmpty && ability.id.isEmpty) {
      run.pushFrame(
        BattleFrameType.action,
        events: [
          ActionSkipped(
            side: side,
            reason: 'Unknown ability',
          ),
        ],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.unsupportedCommand,
            description:
                'Ability $abilityId was not found on ${attacker.name}.',
            creature: attacker,
            icon: FAIcons.speed,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    final currentPower = run.state.powerFor(side);
    if (currentPower < ability.energyCost) {
      run.pushFrame(
        BattleFrameType.action,
        events: [
          ActionSkipped(
            side: side,
            reason: 'Not enough power',
          ),
        ],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.insufficientPower,
            description:
                '${attacker.name} needs ${ability.energyCost} power for ${ability.name}.',
            creature: attacker,
            icon: FAIcons.speed,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    if (!_canUseAbilityInBattle(ability)) {
      run.pushFrame(
        BattleFrameType.action,
        events: [
          ActionSkipped(
            side: side,
            reason: 'Ability exhausted',
          ),
        ],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.skipAction,
            description:
                '${attacker.name} cannot use ${ability.name} again in this battle.',
            creature: attacker,
            actionLabel: ability.name,
            actionImage: ability.image,
            icon: FAIcons.speed,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    _changePower(
      run,
      side,
      -ability.energyCost,
      source: ability.name,
    );
    _consumeAbilityUsageForActive(run, side, ability);

    final targetSide =
        ability.target == AbilityTarget.self ? side : side.opponent;
    final defender = _resolvedActiveCreature(run.state, targetSide);

    var skipOpponentTurn = false;
    if (ability.abilityType == AbilityType.demage && defender != null) {
      final resolvedValue =
          max(1, getCreatureAbilityDemage(attacker, defender, ability).round());
      if (targetSide == side) {
        final healed = _healActive(targetSide, resolvedValue, run.state);
        run.state = healed.state;
        run.pushFrame(
          BattleFrameType.action,
          events: [
            Healed(
              targetSide: targetSide,
              target: healed.creature!,
              amount: healed.amount,
            ),
          ],
          logs: [
            _PendingLog(
              source: side.label,
              definition: BattleLogDefinitions.skillHeal,
              description:
                  '${attacker.name} used ${ability.name} and restored ${healed.amount} stamina.',
              creature: healed.creature,
              actionLabel: ability.name,
              actionImage: ability.image,
              icon: FAIcons.stamina,
              value: healed.amount,
            ),
          ],
        );
      } else {
        final outcome = _applyOffensiveResolution(
          run,
          side: side,
          targetSide: targetSide,
          damage: resolvedValue,
          logDefinition: BattleLogDefinitions.skillDamage,
          description:
              '${attacker.name} used ${ability.name} and dealt $resolvedValue damage to ${defender.name}.',
          sourceLabel: ability.name,
          actionLabel: ability.name,
          actionImage: ability.image,
          icon: FAIcons.speed,
        );
        skipOpponentTurn = outcome.skipOpponentTurn;
      }
    } else {
      run.pushFrame(
        BattleFrameType.action,
        events: [TextLog('${attacker.name} used ${ability.name}.')],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.action(
              ability.name,
              BattleLogType.skill,
            ),
            description: '${attacker.name} used ${ability.name}.',
            creature: attacker,
            actionLabel: ability.name,
            actionImage: ability.image,
            icon: FAIcons.speed,
          ),
        ],
      );
    }

    final generatedEffect =
        ability.createsEffect ?? _buildEffectFromAbility(ability);
    if (generatedEffect != null && !run.state.ended) {
      _applyCreatedEffect(
        run,
        targetSide: targetSide,
        effect: generatedEffect,
        sourceSide: side,
        sourceName: ability.name,
      );
    }

    return _ActionOutcome(skipOpponentTurn: skipOpponentTurn);
  }

  _ActionOutcome _resolveItem(_BattleRun run, UseItem command) {
    final active = run.state.loadoutFor(command.side).active;
    if (active == null) {
      return const _ActionOutcome();
    }

    final currentPower = run.state.powerFor(command.side);
    if (currentPower < BattleConfig.powerCostOfItemUse) {
      run.pushFrame(
        BattleFrameType.action,
        events: [
          ActionSkipped(
            side: command.side,
            reason: 'Not enough power',
          ),
        ],
        logs: [
          _PendingLog(
            source: command.side.label,
            definition: BattleLogDefinitions.insufficientPower,
            description:
                '${active.name} needs ${BattleConfig.powerCostOfItemUse} power to use ${command.itemId}.',
            creature: active,
            icon: FAIcons.stamina,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    _changePower(
      run,
      command.side,
      -BattleConfig.powerCostOfItemUse,
      source: command.itemId,
    );

    final healed =
        _healActive(command.side, command.healAmount.round(), run.state);
    run.state = healed.state;
    run.pushFrame(
      BattleFrameType.action,
      events: [
        Healed(
          targetSide: command.side,
          target: healed.creature!,
          amount: healed.amount,
        ),
      ],
      logs: [
        _PendingLog(
          source: command.side.label,
          definition: BattleLogDefinitions.useItem,
          description:
              '${healed.creature!.name} restored ${healed.amount} stamina with ${command.itemId}.',
          creature: healed.creature,
          actionLabel: _humanizeActionId(command.itemId),
          icon: FAIcons.stamina,
          value: healed.amount,
        ),
      ],
    );
    return const _ActionOutcome();
  }

  _ActionOutcome _resolveSwap(_BattleRun run, SwapActive command) {
    final loadout = run.state.loadoutFor(command.side);
    final currentActive = loadout.active;
    if (currentActive == null) {
      return const _ActionOutcome();
    }

    if (command.newIndex < 0 || command.newIndex >= loadout.loadout.length) {
      run.pushFrame(
        BattleFrameType.swap,
        events: [
          ActionSkipped(
            side: command.side,
            reason: 'Invalid swap index',
          ),
        ],
        logs: [
          _PendingLog(
            source: command.side.label,
            definition: BattleLogDefinitions.swapFailed,
            description: 'Invalid swap index ${command.newIndex}.',
            creature: currentActive,
            icon: FAIcons.travel,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    final nextBench = List<FaCreature>.from(loadout.loadout);
    final nextActive = nextBench[command.newIndex];
    if (nextActive.currentStamina <= 0) {
      run.pushFrame(
        BattleFrameType.swap,
        events: [
          ActionSkipped(
            side: command.side,
            reason: 'Target creature is defeated',
          ),
        ],
        logs: [
          _PendingLog(
            source: command.side.label,
            definition: BattleLogDefinitions.swapFailed,
            description:
                '${nextActive.name} is defeated and cannot be swapped in.',
            creature: nextActive,
            icon: FAIcons.travel,
          ),
        ],
      );
      return const _ActionOutcome();
    }

    nextBench[command.newIndex] = currentActive;
    run.state = run.state.withLoadout(
      command.side,
      loadout.copyWith(
        loadout: nextBench,
        active: nextActive,
      ),
    );

    run.pushFrame(
      BattleFrameType.swap,
      events: [
        ActiveSwapped(
          side: command.side,
          from: -1,
          to: command.newIndex,
          reason: 'manual_swap',
        ),
      ],
      logs: [
        _PendingLog(
          source: command.side.label,
          definition: BattleLogDefinitions.swap,
          description:
              '${currentActive.name} swapped out for ${nextActive.name}.',
          creature: nextActive,
          icon: FAIcons.travel,
        ),
      ],
    );

    _resolveSwitchInEffects(run, command.side);
    return const _ActionOutcome();
  }

  _ActionOutcome _applyOffensiveResolution(
    _BattleRun run, {
    required Side side,
    Side? targetSide,
    required int damage,
    required BattleLogDefinition logDefinition,
    required String description,
    required String sourceLabel,
    String? actionLabel,
    String? actionImage,
    required String icon,
  }) {
    final resolvedTargetSide = targetSide ?? side.opponent;
    final result = _damageActive(resolvedTargetSide, damage, run.state);
    run.state = result.state;

    _changePower(
      run,
      side,
      _powerGainFromDamage(damage),
      source: sourceLabel,
      emitFrame: false,
    );

    run.pushFrame(
      BattleFrameType.action,
      events: [
        DamageApplied(
          targetSide: resolvedTargetSide,
          target: result.creature!,
          amount: result.amount,
        ),
      ],
      logs: [
        _PendingLog(
          source: side.label,
          definition: logDefinition,
          description: description,
          creature: run.state.loadoutFor(side).active,
          actionLabel: actionLabel,
          actionImage: actionImage,
          icon: icon,
          value: -result.amount,
        ),
      ],
    );

    final defeated = result.creature!.currentStamina <= 0;
    if (!defeated) {
      return const _ActionOutcome();
    }

    final battleEnded = _handleDefeatedActive(run, resolvedTargetSide);
    return _ActionOutcome(skipOpponentTurn: !battleEnded);
  }

  bool _resolveTargetedEffects(
    _BattleRun run,
    Side side,
    EffectTiming timing,
  ) {
    var changed = false;
    changed = _resolveEffectsFromEnvironment(
          run,
          timing,
          onlyTarget: side,
          frameType: BattleFrameType.environment,
        ) ||
        changed;
    changed = _resolveEffectsFromSide(
          run,
          Side.player,
          timing,
          onlyTarget: side,
          frameType: BattleFrameType.battleEffect,
        ) ||
        changed;
    changed = _resolveEffectsFromSide(
          run,
          Side.enemy,
          timing,
          onlyTarget: side,
          frameType: BattleFrameType.battleEffect,
        ) ||
        changed;
    changed = _resolveEffectsFromActive(
          run,
          side,
          timing,
          frameType: BattleFrameType.battleEffect,
        ) ||
        changed;
    return changed;
  }

  void _resolveEnvironmentEffects(_BattleRun run, EffectTiming timing) {
    _resolveEffectsFromEnvironment(
      run,
      timing,
      frameType: BattleFrameType.environment,
    );
  }

  void _resolveBattleEffects(_BattleRun run, EffectTiming timing) {
    _resolveEffectsFromSide(
      run,
      Side.player,
      timing,
      frameType: BattleFrameType.battleEffect,
    );
    _resolveEffectsFromSide(
      run,
      Side.enemy,
      timing,
      frameType: BattleFrameType.battleEffect,
    );
    _resolveEffectsFromActive(
      run,
      Side.player,
      timing,
      frameType: BattleFrameType.battleEffect,
    );
    _resolveEffectsFromActive(
      run,
      Side.enemy,
      timing,
      frameType: BattleFrameType.battleEffect,
    );
  }

  void _resolveDeathEffects(_BattleRun run, Side defeatedSide) {
    _resolveEffectsForTiming(
      run,
      EffectTiming.onPlayerActiveDies,
      defeatedSide: defeatedSide,
    );
    _resolveEffectsForTiming(
      run,
      EffectTiming.onEnemyActiveDies,
      defeatedSide: defeatedSide,
    );
  }

  void _resolveEffectsForTiming(
    _BattleRun run,
    EffectTiming timing, {
    required Side defeatedSide,
  }) {
    _resolveEffectsFromEnvironment(
      run,
      timing,
      frameType: BattleFrameType.environment,
      defeatedSide: defeatedSide,
    );
    _resolveEffectsFromSide(
      run,
      Side.player,
      timing,
      frameType: BattleFrameType.battleEffect,
      defeatedSide: defeatedSide,
    );
    _resolveEffectsFromSide(
      run,
      Side.enemy,
      timing,
      frameType: BattleFrameType.battleEffect,
      defeatedSide: defeatedSide,
    );
    _resolveEffectsFromActive(
      run,
      Side.player,
      timing,
      frameType: BattleFrameType.battleEffect,
      defeatedSide: defeatedSide,
    );
    _resolveEffectsFromActive(
      run,
      Side.enemy,
      timing,
      frameType: BattleFrameType.battleEffect,
      defeatedSide: defeatedSide,
    );
  }

  bool _resolveEffectsFromEnvironment(
    _BattleRun run,
    EffectTiming timing, {
    required BattleFrameType frameType,
    Side? onlyTarget,
    Side? defeatedSide,
  }) {
    return _resolveEffectsFromList(
      run,
      List<BattleEffect>.from(run.state.environmentEffects),
      owner: null,
      timing: timing,
      frameType: frameType,
      onlyTarget: onlyTarget,
      defeatedSide: defeatedSide,
      applyUpdatedEffects: (nextEffects) {
        run.state = run.state.copyWith(environmentEffects: nextEffects);
      },
    );
  }

  bool _resolveEffectsFromSide(
    _BattleRun run,
    Side owner,
    EffectTiming timing, {
    required BattleFrameType frameType,
    Side? onlyTarget,
    Side? defeatedSide,
  }) {
    return _resolveEffectsFromList(
      run,
      List<BattleEffect>.from(run.state.sideEffectsFor(owner)),
      owner: owner,
      timing: timing,
      frameType: frameType,
      onlyTarget: onlyTarget,
      defeatedSide: defeatedSide,
      applyUpdatedEffects: (nextEffects) {
        run.state = run.state.withSideEffects(owner, nextEffects);
      },
    );
  }

  bool _resolveEffectsFromActive(
    _BattleRun run,
    Side owner,
    EffectTiming timing, {
    required BattleFrameType frameType,
    Side? defeatedSide,
  }) {
    final active = run.state.loadoutFor(owner).active;
    if (active == null) {
      return false;
    }

    return _resolveEffectsFromList(
      run,
      List<BattleEffect>.from(active.battleEffects ?? const <BattleEffect>[]),
      owner: owner,
      timing: timing,
      frameType: frameType,
      defeatedSide: defeatedSide,
      applyUpdatedEffects: (nextEffects) {
        final currentLoadout = run.state.loadoutFor(owner);
        final currentActive = currentLoadout.active;
        if (currentActive == null) {
          return;
        }

        run.state = run.state.withLoadout(
          owner,
          currentLoadout.updateActive(
            currentActive.copyWith(battleEffects: nextEffects),
          ),
        );
      },
    );
  }

  bool _resolveEffectsFromList(
    _BattleRun run,
    List<BattleEffect> effects, {
    required Side? owner,
    required EffectTiming timing,
    required BattleFrameType frameType,
    required void Function(List<BattleEffect>) applyUpdatedEffects,
    Side? onlyTarget,
    Side? defeatedSide,
  }) {
    var changed = false;
    var nextEffects = List<BattleEffect>.from(effects);

    for (final effect in effects) {
      if (effect.timing != timing || effect.isExpired) {
        continue;
      }
      if (defeatedSide != null &&
          !_matchesDeathEvent(
            owner: owner,
            timing: timing,
            defeatedSide: defeatedSide,
          )) {
        continue;
      }

      final targetSides = _activeTargetSides(
        run.state,
        effect,
        owner: owner,
        onlyTarget: onlyTarget,
      );
      if (targetSides.isEmpty) {
        continue;
      }

      final effectTriggered = effect.target == EffectTarget.bothActives
          ? _resolveBothActivesEffect(
              run,
              effect: effect,
              owner: owner,
              frameType: frameType,
              targetSides: targetSides,
            )
          : _resolveEffectPerTarget(
              run,
              effect: effect,
              owner: owner,
              frameType: frameType,
              targetSides: targetSides,
            );

      if (effectTriggered) {
        changed = true;
      }

      _checkBattleEnd(run);
      if (run.state.ended) {
        return true;
      }

      if (effectTriggered &&
          effect.effectDepletion == EffectDepletion.singleUse) {
        nextEffects = _removeTriggeredEffect(nextEffects, effect);
        applyUpdatedEffects(nextEffects);
      }
    }

    return changed;
  }

  List<Side> _activeTargetSides(
    BattleState state,
    BattleEffect effect, {
    required Side? owner,
    Side? onlyTarget,
  }) {
    final baseTargets = _targetsFor(effect, owner);
    final resolvedTargets = <Side>[];

    for (final side in baseTargets) {
      if (effect.target != EffectTarget.bothActives &&
          onlyTarget != null &&
          onlyTarget != side) {
        continue;
      }

      final active = state.loadoutFor(side).active;
      if (active == null) {
        continue;
      }

      resolvedTargets.add(side);
    }

    return resolvedTargets;
  }

  bool _resolveEffectPerTarget(
    _BattleRun run, {
    required BattleEffect effect,
    required Side? owner,
    required BattleFrameType frameType,
    required List<Side> targetSides,
  }) {
    var effectTriggered = false;

    for (final targetSide in targetSides) {
      final target = run.state.loadoutFor(targetSide).active;
      if (target == null) {
        continue;
      }

      effectTriggered = true;
      final source = owner?.label ?? 'Environment';
      final events = <BattleStateEvent>[
        EffectTriggered(
          id: effect.effectId.isNotEmpty ? effect.effectId : effect.id,
          target: targetSide.label,
        ),
      ];
      final logs = <_PendingLog>[
        _PendingLog(
          source: source,
          definition: BattleLogDefinitions.effectTrigger,
          description: '${effect.name} triggered on ${target.name}.',
          creature: target,
          effect: effect,
        ),
      ];

      switch (effect.type) {
        case BattleEffectType.damageOverTime:
          final result = _damageActive(
            targetSide,
            max(1, effect.value.round()),
            run.state,
          );
          run.state = result.state;
          events.add(DamageApplied(
            targetSide: targetSide,
            target: result.creature!,
            amount: result.amount,
          ));
          logs.add(_PendingLog(
            source: source,
            definition: BattleLogDefinitions.effectDamage,
            description:
                '${target.name} took ${result.amount} damage from ${effect.name}.',
            creature: target,
            effect: effect,
            value: -result.amount,
          ));
          run.pushFrame(frameType, events: events, logs: logs);
          if (result.creature!.currentStamina <= 0) {
            _handleDefeatedActive(run, targetSide);
          }
          break;
        case BattleEffectType.healOverTime:
        case BattleEffectType.heal:
          final result = _healActive(
            targetSide,
            _healAmountFromEffect(effect, target),
            run.state,
          );
          run.state = result.state;
          events.add(Healed(
            targetSide: targetSide,
            target: result.creature!,
            amount: result.amount,
          ));
          logs.add(_PendingLog(
            source: source,
            definition: BattleLogDefinitions.effectHeal,
            description:
                '${target.name} healed ${result.amount} stamina from ${effect.name}.',
            creature: target,
            effect: effect,
            value: result.amount,
          ));
          run.pushFrame(frameType, events: events, logs: logs);
          break;
        case BattleEffectType.stun:
        case BattleEffectType.attackModifier:
        case BattleEffectType.defenseModifier:
        case BattleEffectType.speedModifier:
        case BattleEffectType.expModifier:
        case BattleEffectType.statsModifier:
        case BattleEffectType.battleSuccessRateModifier:
          run.pushFrame(frameType, events: events, logs: logs);
          break;
      }

      _checkBattleEnd(run);
      if (run.state.ended) {
        return true;
      }
    }

    return effectTriggered;
  }

  bool _resolveBothActivesEffect(
    _BattleRun run, {
    required BattleEffect effect,
    required Side? owner,
    required BattleFrameType frameType,
    required List<Side> targetSides,
  }) {
    if (targetSides.isEmpty) {
      return false;
    }

    final source = owner?.label ?? 'Environment';
    final targetLabel =
        targetSides.length > 1 ? 'Both' : targetSides.first.label;
    final events = <BattleStateEvent>[
      EffectTriggered(
        id: effect.effectId.isNotEmpty ? effect.effectId : effect.id,
        target: targetLabel,
      ),
    ];
    final resolutions = <_EffectTargetResolution>[];
    var nextState = run.state;

    switch (effect.type) {
      case BattleEffectType.damageOverTime:
        for (final targetSide in targetSides) {
          final target = nextState.loadoutFor(targetSide).active;
          if (target == null) {
            continue;
          }

          final result = _damageActive(
            targetSide,
            max(1, effect.value.round()),
            nextState,
          );
          nextState = result.state;
          events.add(DamageApplied(
            targetSide: targetSide,
            target: result.creature!,
            amount: result.amount,
          ));
          resolutions.add(_EffectTargetResolution(
            side: targetSide,
            creature: result.creature!,
            amount: result.amount,
          ));
        }
        run.state = nextState;
        run.pushFrame(
          frameType,
          events: events,
          logs: [
            _PendingLog(
              source: source,
              definition: BattleLogDefinitions.effectDamage,
              description: _combinedDamageDescription(effect, resolutions),
              effect: effect,
              value: resolutions.isEmpty ? null : -resolutions.first.amount,
            ),
          ],
        );
        for (final resolution in resolutions) {
          if (resolution.creature.currentStamina <= 0) {
            _handleDefeatedActive(run, resolution.side);
          }
        }
        return resolutions.isNotEmpty;
      case BattleEffectType.healOverTime:
      case BattleEffectType.heal:
        for (final targetSide in targetSides) {
          final target = nextState.loadoutFor(targetSide).active;
          if (target == null) {
            continue;
          }

          final result = _healActive(
            targetSide,
            _healAmountFromEffect(effect, target),
            nextState,
          );
          nextState = result.state;
          events.add(Healed(
            targetSide: targetSide,
            target: result.creature!,
            amount: result.amount,
          ));
          resolutions.add(_EffectTargetResolution(
            side: targetSide,
            creature: result.creature!,
            amount: result.amount,
          ));
        }
        run.state = nextState;
        run.pushFrame(
          frameType,
          events: events,
          logs: [
            _PendingLog(
              source: source,
              definition: BattleLogDefinitions.effectHeal,
              description: _combinedHealDescription(effect, resolutions),
              effect: effect,
              value: resolutions.isEmpty ? null : resolutions.first.amount,
            ),
          ],
        );
        return resolutions.isNotEmpty;
      case BattleEffectType.stun:
      case BattleEffectType.attackModifier:
      case BattleEffectType.defenseModifier:
      case BattleEffectType.speedModifier:
      case BattleEffectType.expModifier:
      case BattleEffectType.statsModifier:
      case BattleEffectType.battleSuccessRateModifier:
        run.pushFrame(
          frameType,
          events: events,
          logs: [
            _PendingLog(
              source: source,
              definition: BattleLogDefinitions.effectTrigger,
              description:
                  _combinedTriggerDescription(effect, targetSides, run.state),
              effect: effect,
            ),
          ],
        );
        return true;
    }
  }

  String _combinedDamageDescription(
    BattleEffect effect,
    List<_EffectTargetResolution> resolutions,
  ) {
    if (resolutions.isEmpty) {
      return '${effect.name} triggered.';
    }

    if (resolutions.length == 1) {
      final resolution = resolutions.first;
      return '${resolution.creature.name} took ${resolution.amount} damage from ${effect.name}.';
    }

    final summary = resolutions
        .map((resolution) => '${resolution.creature.name} ${resolution.amount}')
        .join(', ');
    return '${effect.name} dealt simultaneous damage to both actives: $summary.';
  }

  String _combinedHealDescription(
    BattleEffect effect,
    List<_EffectTargetResolution> resolutions,
  ) {
    if (resolutions.isEmpty) {
      return '${effect.name} triggered.';
    }

    if (resolutions.length == 1) {
      final resolution = resolutions.first;
      return '${resolution.creature.name} healed ${resolution.amount} stamina from ${effect.name}.';
    }

    final summary = resolutions
        .map((resolution) => '${resolution.creature.name} ${resolution.amount}')
        .join(', ');
    return '${effect.name} healed both actives simultaneously: $summary.';
  }

  String _combinedTriggerDescription(
    BattleEffect effect,
    List<Side> targetSides,
    BattleState state,
  ) {
    if (targetSides.length <= 1) {
      final target = state.loadoutFor(targetSides.first).active;
      if (target == null) {
        return '${effect.name} triggered.';
      }
      return '${effect.name} triggered on ${target.name}.';
    }

    final names = targetSides
        .map((side) => state.loadoutFor(side).active?.name)
        .whereType<String>()
        .join(' and ');
    return '${effect.name} triggered on both active creatures: $names.';
  }

  void _resolveSwitchInEffects(_BattleRun run, Side side) {
    _resolveTargetedEffects(run, side, EffectTiming.onSwitchIn);
  }

  void _applyCreatedEffect(
    _BattleRun run, {
    required Side targetSide,
    required BattleEffect effect,
    required Side sourceSide,
    required String sourceName,
  }) {
    final loadout = run.state.loadoutFor(targetSide);
    final active = loadout.active;
    if (active == null) {
      return;
    }

    final updated = active.copyWith(
      battleEffects: [
        ...?active.battleEffects,
        effect,
      ],
    );
    run.state =
        run.state.withLoadout(targetSide, loadout.updateActive(updated));

    run.pushFrame(
      BattleFrameType.battleEffect,
      events: [
        BuffApplied(
          side: targetSide,
          effect: effect,
        ),
      ],
      logs: [
        _PendingLog(
          source: sourceSide.label,
          definition: BattleLogDefinitions.applyEffect,
          description: '$sourceName applied ${effect.name} to ${updated.name}.',
          creature: updated,
          effect: effect,
          value: _signedEffectValue(effect),
        ),
      ],
    );
  }

  BattleEffect? _buildEffectFromAbility(FaAbility ability) {
    switch (ability.abilityType) {
      case AbilityType.demage:
        return null;
      case AbilityType.dot:
        return BattleEffect(
          id: '',
          effectId: ability.abilityId,
          name: ability.name,
          image: ability.image,
          type: BattleEffectType.damageOverTime,
          timing: EffectTiming.onTurnEnd,
          target: EffectTarget.playerActive,
          scope: EffectScope.creature,
          effectOrigin: EffectOrigin.ability,
          multiplierType: EffectMultiplierType.addition,
          effectDepletion: EffectDepletion.multipleUse,
          category: BattleEffectCategory.debuff,
          remainingTurns: 3,
          value: ability.value ?? 0,
        );
      case AbilityType.stun:
      case AbilityType.freeze:
        return BattleEffect(
          id: '',
          effectId: ability.abilityId,
          name: ability.name,
          image: ability.image,
          type: BattleEffectType.stun,
          timing: EffectTiming.onBeforeAction,
          target: EffectTarget.playerActive,
          scope: EffectScope.creature,
          effectOrigin: EffectOrigin.ability,
          multiplierType: EffectMultiplierType.none,
          effectDepletion: EffectDepletion.multipleUse,
          category: BattleEffectCategory.debuff,
          remainingTurns: 1,
          value: 0,
        );
      case AbilityType.buff:
        return BattleEffect(
          id: '',
          effectId: ability.abilityId,
          name: ability.name,
          image: ability.image,
          type: BattleEffectType.statsModifier,
          timing: EffectTiming.onTurnStart,
          target: EffectTarget.playerActive,
          scope: EffectScope.creature,
          effectOrigin: EffectOrigin.ability,
          multiplierType: EffectMultiplierType.addition,
          effectDepletion: EffectDepletion.multipleUse,
          category: BattleEffectCategory.buff,
          remainingTurns: 2,
          value: ability.value ?? 0,
        );
      case AbilityType.debuff:
        return BattleEffect(
          id: '',
          effectId: ability.abilityId,
          name: ability.name,
          image: ability.image,
          type: BattleEffectType.statsModifier,
          timing: EffectTiming.onTurnStart,
          target: EffectTarget.playerActive,
          scope: EffectScope.creature,
          effectOrigin: EffectOrigin.ability,
          multiplierType: EffectMultiplierType.addition,
          effectDepletion: EffectDepletion.multipleUse,
          category: BattleEffectCategory.debuff,
          remainingTurns: 2,
          value: ability.value ?? 0,
        );
    }
  }

  void _changePower(
    _BattleRun run,
    Side side,
    int delta, {
    required String source,
    bool emitFrame = true,
  }) {
    if (delta == 0) {
      return;
    }

    final nextPower = max(0, run.state.powerFor(side) + delta);
    final appliedDelta = nextPower - run.state.powerFor(side);
    if (appliedDelta == 0) {
      return;
    }

    run.state = run.state.withPower(side, nextPower);

    if (!emitFrame) {
      return;
    }

    run.pushFrame(
      BattleFrameType.action,
      events: [
        PowerChanged(
          side: side,
          totalPower: nextPower,
          delta: appliedDelta,
        ),
      ],
      logs: [
        _PendingLog(
          source: side.label,
          definition: BattleLogDefinitions.powerChanged,
          description: appliedDelta > 0
              ? '$source granted $appliedDelta power.'
              : '$source spent ${appliedDelta.abs()} power.',
          icon: FAIcons.exp,
          value: appliedDelta,
        ),
      ],
    );
  }

  bool _handleDefeatedActive(_BattleRun run, Side side) {
    if (run.isResolvingDeathFor(side)) {
      return false;
    }

    var loadout = run.state.loadoutFor(side);
    var active = loadout.active;
    if (active == null || active.currentStamina > 0) {
      return false;
    }

    run.markResolvingDeathFor(side);
    try {
      _resolveDeathEffects(run, side);
      loadout = run.state.loadoutFor(side);
      active = loadout.active;
      if (active == null || active.currentStamina > 0) {
        return false;
      }

      run.pushFrame(
        BattleFrameType.action,
        events: [
          CreatureFainted(
            side: side,
            target: active,
          ),
        ],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.faint,
            description: '${active.name} was defeated.',
            creature: active,
            icon: FAIcons.skull,
          ),
        ],
      );

      final nextIndex = loadout.nextAvailableIndex();
      if (nextIndex == null) {
        run.state = run.state.withLoadout(
          side,
          loadout.copyWith(clearActive: true),
        );
        _checkBattleEnd(run);
        return true;
      }

      final nextBench = List<FaCreature>.from(loadout.loadout);
      final nextActive = nextBench.removeAt(nextIndex);
      run.state = run.state.withLoadout(
        side,
        loadout.copyWith(
          loadout: nextBench,
          active: nextActive,
        ),
      );

      run.pushFrame(
        BattleFrameType.swap,
        events: [
          ActiveSwapped(
            side: side,
            from: -1,
            to: nextIndex,
            reason: 'auto_faint_swap',
          ),
        ],
        logs: [
          _PendingLog(
            source: side.label,
            definition: BattleLogDefinitions.autoSwap,
            description: '${nextActive.name} was sent in automatically.',
            creature: nextActive,
            icon: FAIcons.travel,
          ),
        ],
      );

      _resolveSwitchInEffects(run, side);
      return false;
    } finally {
      run.unmarkResolvingDeathFor(side);
    }
  }

  void _decreaseAndExpireEffects(_BattleRun run) {
    run.state = run.state.copyWith(
      environmentEffects: _decreaseEffects(
        run,
        run.state.environmentEffects,
        owners: const [Side.player, Side.enemy],
      ),
      playerSideEffects: _decreaseEffects(
        run,
        run.state.playerSideEffects,
        owners: const [Side.player],
      ),
      enemySideEffects: _decreaseEffects(
        run,
        run.state.enemySideEffects,
        owners: const [Side.enemy],
      ),
    );

    _decreaseActiveCreatureEffects(run, Side.player);
    _decreaseActiveCreatureEffects(run, Side.enemy);
  }

  List<BattleEffect> _decreaseEffects(
    _BattleRun run,
    List<BattleEffect> source, {
    required List<Side> owners,
  }) {
    final kept = <BattleEffect>[];
    for (final effect in source) {
      final reduced = effect.decreaseDuration();
      if (reduced.isExpired) {
        if (effect.timing == EffectTiming.aways) {
          continue;
        }
        run.pushFrame(
          BattleFrameType.battleEffect,
          events: [
            for (final owner in owners)
              BuffExpired(
                side: owner,
                id: effect.effectId.isNotEmpty ? effect.effectId : effect.id,
              ),
          ],
          logs: [
            _PendingLog(
              source: 'effect',
              definition: BattleLogDefinitions.effectExpire,
              description: '${effect.name} expired.',
              effect: effect,
            ),
          ],
        );
      } else {
        kept.add(reduced);
      }
    }
    return kept;
  }

  void _decreaseActiveCreatureEffects(_BattleRun run, Side side) {
    final loadout = run.state.loadoutFor(side);
    final active = loadout.active;
    if (active == null) {
      return;
    }

    final effects = active.battleEffects ?? const <BattleEffect>[];
    if (effects.isEmpty) {
      return;
    }

    final kept = <BattleEffect>[];
    for (final effect in effects) {
      final reduced = effect.decreaseDuration();
      if (reduced.isExpired) {
        if (effect.timing == EffectTiming.aways) {
          continue;
        }
        run.pushFrame(
          BattleFrameType.battleEffect,
          events: [
            BuffExpired(
              side: side,
              id: effect.effectId.isNotEmpty ? effect.effectId : effect.id,
            ),
          ],
          logs: [
            _PendingLog(
              source: side.label,
              definition: BattleLogDefinitions.effectExpire,
              description: '${effect.name} expired on ${active.name}.',
              creature: active,
              effect: effect,
            ),
          ],
        );
      } else {
        kept.add(reduced);
      }
    }

    run.state = run.state.withLoadout(
      side,
      loadout.updateActive(active.copyWith(battleEffects: kept)),
    );
  }

  void _checkBattleEnd(_BattleRun run) {
    final playerDefeated = run.state.player.isDefeated;
    final enemyDefeated = run.state.enemy.isDefeated;
    if (!playerDefeated && !enemyDefeated) {
      return;
    }

    final winner = playerDefeated ? Side.enemy : Side.player;
    if (run.state.ended) {
      return;
    }

    run.state = run.state.copyWith(
      ended: true,
      winner: winner,
      clearAwaitingInput: true,
    );
    run.pushFrame(
      BattleFrameType.battleEnd,
      events: [BattleEnded(winner)],
      logs: [
        _PendingLog(
          source: 'system',
          definition: BattleLogDefinitions.battleEnd,
          description: '${winner.label} wins the battle.',
          icon: FAIcons.skull,
        ),
      ],
    );
  }

  bool _isStunned(BattleState state, Side side) {
    bool containsStun(Iterable<BattleEffect> items) {
      return items.any((effect) =>
          effect.type == BattleEffectType.stun && !effect.isExpired);
    }

    final active = state.loadoutFor(side).active;
    return containsStun(state.sideEffectsFor(side)) ||
        containsStun(
            _effectsTargetingSide(state.environmentEffects, state, side)) ||
        containsStun(active?.battleEffects ?? const <BattleEffect>[]);
  }

  BattleEffect? _firstStunEffect(BattleState state, Side side) {
    BattleEffect? firstFrom(Iterable<BattleEffect> items) {
      for (final effect in items) {
        if (effect.type == BattleEffectType.stun && !effect.isExpired) {
          return effect;
        }
      }
      return null;
    }

    final active = state.loadoutFor(side).active;
    return firstFrom(active?.battleEffects ?? const <BattleEffect>[]) ??
        firstFrom(state.sideEffectsFor(side)) ??
        firstFrom(_effectsTargetingSide(state.environmentEffects, state, side));
  }

  List<Side> _targetsFor(BattleEffect effect, Side? owner) {
    switch (effect.target) {
      case EffectTarget.playerActive:
        if (owner == null) {
          return const [Side.player, Side.enemy];
        }
        return [owner];
      case EffectTarget.enemyActive:
        if (owner == null) {
          return const [Side.player, Side.enemy];
        }
        return [owner.opponent];
      case EffectTarget.bothActives:
        return const [Side.player, Side.enemy];
    }
  }

  List<BattleEffect> _effectsTargetingSide(
    List<BattleEffect> source,
    BattleState state,
    Side side,
  ) {
    return source
        .where((effect) => _targetsFor(effect, null).contains(side))
        .toList(growable: false);
  }

  FaCreature? _resolvedActiveCreature(BattleState state, Side side) {
    final active = state.loadoutFor(side).active;
    if (active == null) {
      return null;
    }

    final loadout = state.loadoutFor(side);
    final sideCreatures = <FaCreature>[
      active,
      ...loadout.loadout,
    ];
    final extraEffects = <BattleEffect>[
      ..._effectsAffectingSide(state, side),
    ];

    return createResolvedBattleCreature(
      creature: active,
      sideCreatures: sideCreatures,
      extraEffects: extraEffects,
    );
  }

  List<BattleEffect> _effectsAffectingSide(BattleState state, Side side) {
    final effects = <BattleEffect>[];
    for (final effect in state.playerSideEffects) {
      if (_targetsFor(effect, Side.player).contains(side)) {
        effects.add(effect);
      }
    }
    for (final effect in state.enemySideEffects) {
      if (_targetsFor(effect, Side.enemy).contains(side)) {
        effects.add(effect);
      }
    }
    for (final effect in state.environmentEffects) {
      if (_targetsFor(effect, null).contains(side)) {
        effects.add(effect);
      }
    }
    return effects;
  }

  double _normalizeAccuracy(double rawAccuracy) {
    if (rawAccuracy <= 0) {
      return 0;
    }
    if (rawAccuracy > 1) {
      return (rawAccuracy / 100.0).clamp(0.0, 1.0);
    }
    return rawAccuracy.clamp(0.0, 1.0);
  }

  int _powerGainFromDamage(int damage) {
    return max(1, getIncreasedPower(damage.toDouble(), 100).round());
  }

  int _signedEffectValue(BattleEffect effect) {
    final magnitude = effect.value.round().abs();
    switch (effect.type) {
      case BattleEffectType.damageOverTime:
        return -magnitude;
      case BattleEffectType.healOverTime:
        return magnitude;
      case BattleEffectType.heal:
        return effect.multiplierType == EffectMultiplierType.none
            ? 0
            : magnitude;
      case BattleEffectType.stun:
        return 0;
      case BattleEffectType.attackModifier:
      case BattleEffectType.defenseModifier:
      case BattleEffectType.speedModifier:
      case BattleEffectType.expModifier:
      case BattleEffectType.statsModifier:
      case BattleEffectType.battleSuccessRateModifier:
        return effect.category == BattleEffectCategory.debuff
            ? -magnitude
            : magnitude;
    }
  }

  _MutationResult _damageActive(Side side, int amount, BattleState state) {
    final loadout = state.loadoutFor(side);
    final active = loadout.active;
    if (active == null) {
      return _MutationResult(state: state, amount: 0, creature: null);
    }

    final nextHp = max(0, active.currentStamina.round() - amount);
    final updated = active.copyWith(currentStamina: nextHp.toDouble());
    return _MutationResult(
      state: state.withLoadout(side, loadout.updateActive(updated)),
      amount: amount,
      creature: updated,
    );
  }

  _MutationResult _healActive(Side side, int amount, BattleState state) {
    final loadout = state.loadoutFor(side);
    final active = loadout.active;
    if (active == null) {
      return _MutationResult(state: state, amount: 0, creature: null);
    }

    final nextHp = min(
      active.stamina.round(),
      active.currentStamina.round() + amount,
    );
    final actualAmount = nextHp - active.currentStamina.round();
    final updated = active.copyWith(currentStamina: nextHp.toDouble());
    return _MutationResult(
      state: state.withLoadout(side, loadout.updateActive(updated)),
      amount: actualAmount,
      creature: updated,
    );
  }

  bool _matchesDeathEvent({
    required Side? owner,
    required EffectTiming timing,
    required Side defeatedSide,
  }) {
    return switch (timing) {
      EffectTiming.onPlayerActiveDies => owner == null || owner == defeatedSide,
      EffectTiming.onEnemyActiveDies =>
        owner == null || owner.opponent == defeatedSide,
      _ => true,
    };
  }

  List<BattleEffect> _removeTriggeredEffect(
    List<BattleEffect> source,
    BattleEffect triggeredEffect,
  ) {
    var removed = false;
    final kept = <BattleEffect>[];
    for (final effect in source) {
      if (!removed && identical(effect, triggeredEffect)) {
        removed = true;
        continue;
      }
      kept.add(effect);
    }
    return kept;
  }

  int _healAmountFromEffect(BattleEffect effect, FaCreature target) {
    switch (effect.multiplierType) {
      case EffectMultiplierType.addition:
        return max(0, effect.value.round());
      case EffectMultiplierType.percentage:
        return max(0, (target.stamina * (effect.value / 100)).round());
      case EffectMultiplierType.multiply:
        return max(0, (target.stamina * effect.value).round());
      case EffectMultiplierType.none:
        return target.stamina.round();
    }
  }

  List<FaCreature> _prepareCreaturesForBattle(List<FaCreature> creatures) {
    return creatures
        .map(
          (creature) => creature.copyWith(
            abilities: [
              for (final ability in creature.abilities)
                ability.resetBattleUsage(),
            ],
          ),
        )
        .toList(growable: false);
  }

  bool _canUseAbilityInBattle(FaAbility ability) {
    return ability.hasRemainingUsage;
  }

  void _consumeAbilityUsageForActive(
    _BattleRun run,
    Side side,
    FaAbility ability,
  ) {
    final loadout = run.state.loadoutFor(side);
    final active = loadout.active;
    if (active == null) {
      return;
    }

    var updatedIndex = -1;
    final updatedAbilities = <FaAbility>[];
    for (var index = 0; index < active.abilities.length; index++) {
      final current = active.abilities[index];
      final matchesAbility = current.abilityId == ability.abilityId ||
          (current.id.isNotEmpty &&
              ability.id.isNotEmpty &&
              current.id == ability.id);
      if (updatedIndex == -1 && matchesAbility) {
        updatedAbilities.add(current.consumeUsage());
        updatedIndex = index;
        continue;
      }
      updatedAbilities.add(current);
    }

    if (updatedIndex == -1) {
      return;
    }

    run.state = run.state.withLoadout(
      side,
      loadout.updateActive(
        active.copyWith(abilities: updatedAbilities),
      ),
    );
  }
}

class _ActionOutcome {
  final bool skipOpponentTurn;

  const _ActionOutcome({
    this.skipOpponentTurn = false,
  });
}

class _MutationResult {
  final BattleState state;
  final int amount;
  final FaCreature? creature;

  const _MutationResult({
    required this.state,
    required this.amount,
    required this.creature,
  });
}

class _EffectTargetResolution {
  final Side side;
  final FaCreature creature;
  final int amount;

  const _EffectTargetResolution({
    required this.side,
    required this.creature,
    required this.amount,
  });
}

class _PendingLog {
  final String source;
  final BattleLogDefinition definition;
  final String description;
  final FaCreature? creature;
  final BattleEffect? effect;
  final String? actionLabel;
  final String? actionImage;
  final String? icon;
  final int? value;

  const _PendingLog({
    required this.source,
    required this.definition,
    required this.description,
    this.creature,
    this.effect,
    this.actionLabel,
    this.actionImage,
    this.icon,
    this.value,
  });
}

class _BattleRun {
  BattleState state;
  final List<BattleFrame> _frames = <BattleFrame>[];
  final Set<Side> _resolvingDeaths = <Side>{};

  _BattleRun(this.state);

  bool isResolvingDeathFor(Side side) => _resolvingDeaths.contains(side);

  void markResolvingDeathFor(Side side) {
    _resolvingDeaths.add(side);
  }

  void unmarkResolvingDeathFor(Side side) {
    _resolvingDeaths.remove(side);
  }

  void pushFrame(
    BattleFrameType type, {
    List<BattleStateEvent> events = const [],
    List<_PendingLog> logs = const [],
  }) {
    final nextTick = state.tick + 1;
    final materializedLogs = [
      for (final log in logs)
        BattleLog(
          tick: nextTick,
          turn: state.turnNumber,
          source: log.source,
          action: log.definition.action,
          actionLabel: _resolveActionLabel(log),
          description: log.description,
          type: log.definition.type,
          createdAt: DateTime.now(),
          creatureImage: log.creature?.image,
          effectImage: log.effect?.image,
          actionImage: _resolveActionImage(log),
          icon: log.icon ?? _resolveIcon(log.definition, log.effect),
          value: log.value,
        ),
    ];

    state = state.copyWith(
      tick: nextTick,
      logs: [
        ...state.logs,
        ...materializedLogs,
      ],
    );

    _frames.add(BattleFrame(
      type: type,
      state: state,
      events: events,
      logs: materializedLogs,
    ));
  }

  EngineResult finish({
    BattleCommand? preparedEnemyCommand,
  }) {
    return EngineResult(
      state: state,
      frames: _frames,
      awaitingInputFrom: state.awaitingInputFrom,
      preparedEnemyCommand: preparedEnemyCommand,
    );
  }

  String _resolveIcon(BattleLogDefinition definition, BattleEffect? effect) {
    final effectIcon = _iconForEffect(effect);
    if (effectIcon != null) {
      return effectIcon;
    }

    switch (definition.action) {
      case 'turn_start':
      case 'turn_end':
      case 'await_input':
      case 'ignored_tick':
      case 'power_changed':
        return FAIcons.time;
      case 'set_active':
      case 'swap':
      case 'swap_failed':
      case 'auto_swap':
        return FAIcons.travel;
      case 'faint':
      case 'battle_end':
      case 'prune_defeated':
        return FAIcons.skull;
      case 'use_item':
      case 'heal':
        return FAIcons.stamina;
      case 'damage':
      case 'miss':
        return FAIcons.attack;
      case 'apply_effect':
      case 'effect_trigger':
      case 'stunned':
      case 'expire':
      case 'insufficient_power':
        return FAIcons.buffUp;
      default:
        break;
    }

    return switch (definition.type) {
      BattleLogType.attack => FAIcons.attack,
      BattleLogType.skill => FAIcons.speed,
      BattleLogType.creatureSwap => FAIcons.travel,
      BattleLogType.effect => FAIcons.buffUp,
      BattleLogType.system => FAIcons.time,
    };
  }

  String? _resolveActionLabel(_PendingLog log) {
    final explicitLabel = log.actionLabel?.trim();
    if (explicitLabel != null && explicitLabel.isNotEmpty) {
      return explicitLabel;
    }

    final effectName = log.effect?.name.trim();
    if (effectName != null && effectName.isNotEmpty) {
      return effectName;
    }

    return switch (log.definition.type) {
      BattleLogType.attack => 'Attack',
      BattleLogType.skill => 'Ability',
      BattleLogType.creatureSwap => 'Swap',
      BattleLogType.effect => 'Effect',
      BattleLogType.system => null,
    };
  }

  String? _resolveActionImage(_PendingLog log) {
    final explicitImage = log.actionImage?.trim();
    if (explicitImage != null && explicitImage.isNotEmpty) {
      return explicitImage;
    }

    final effectImage = log.effect?.image.trim();
    if (effectImage != null && effectImage.isNotEmpty) {
      return effectImage;
    }

    return null;
  }

  String? _iconForEffect(BattleEffect? effect) {
    if (effect == null) {
      return null;
    }

    switch (effect.type) {
      case BattleEffectType.damageOverTime:
        return FAIcons.skull;
      case BattleEffectType.healOverTime:
      case BattleEffectType.heal:
        return FAIcons.stamina;
      case BattleEffectType.stun:
        return FAIcons.time;
      case BattleEffectType.attackModifier:
        return FAIcons.attack;
      case BattleEffectType.defenseModifier:
        return FAIcons.defense;
      case BattleEffectType.speedModifier:
        return FAIcons.speed;
      case BattleEffectType.expModifier:
        return FAIcons.exp;
      case BattleEffectType.statsModifier:
        return effect.category == BattleEffectCategory.debuff
            ? FAIcons.buffDown
            : FAIcons.buffUp;
      case BattleEffectType.battleSuccessRateModifier:
        return FAIcons.swords;
    }
  }
}

String _humanizeActionId(String value) {
  if (value.isEmpty) {
    return value;
  }

  final normalized = value.replaceAll('_', ' ').trim();
  if (normalized.isEmpty) {
    return value;
  }

  return normalized
      .split(RegExp(r'\s+'))
      .map(
        (part) => part.isEmpty
            ? part
            : '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}',
      )
      .join(' ');
}
