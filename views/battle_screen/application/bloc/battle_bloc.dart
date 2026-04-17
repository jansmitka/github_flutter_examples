import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_battle.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creature_traits.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/battle_repository.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/user_reporitory.dart';
import 'package:fantarise/src/game_engine/battle/battle_configs/battle_configs.dart';
import 'package:fantarise/src/game_engine/battle/battle_engine.dart';
import 'package:fantarise/src/game_engine/battle/battle_events/battle_events.dart'
    as battle_events;
import 'package:fantarise/src/game_engine/battle/battle_log.dart';
import 'package:fantarise/src/game_engine/battle/battle_result.dart';
import 'package:fantarise/src/game_engine/battle/battle_state.dart' as engine;
import 'package:fantarise/src/game_engine/battle_calculator/battle_calculator.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/game_engine/traits_calculator/traits_calculator.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'battle_event.dart';
part 'battle_state.dart';
part 'battle_bloc.freezed.dart';

class BattleBloc extends Bloc<BattleEvent, BattleState> {
  final _configRepo = getIt<GameConfigRepository>();
  final _battleRepo = getIt<BattleRepository>();
  final _userRepo = getIt<UserRepository>();
  final BattleEngine _engine;

  StreamSubscription<FAUser>? _userSub;
  bool _isResolving = false;
  bool _battleOutcomeStored = false;

  BattleBloc({BattleEngine? engine})
      : _engine = engine ?? BattleEngine(),
        super(const BattleState()) {
    on<_Init>(_onInit);
    on<_StartBattle>(_onStartBattle);
    on<_UserChanged>(_onUserChanged);
    on<_ProgressToNextStep>(_onProgressToNextStep);
    on<_PlayerBasicAttack>(_onPlayerBasicAttack);
    on<_PlayerUseAbility>(_onPlayerUseAbility);
    on<_PlayerUseItem>(_onPlayerUseItem);
    on<_PlayerSwap>(_onPlayerSwap);
  }

  Future<void> _onInit(_Init event, Emitter<BattleState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    final gameConfig = _configRepo.getConfig();
    final sortedPlayerCreatures = List<FaCreature>.from(event.loadout.creatures)
      ..sort((a, b) => a.slotIndex.compareTo(b.slotIndex));
    final playerCombatTraits =
        getAccountWideCombatTraits(sortedPlayerCreatures, onlyUnique: true);
    final enemyCombatTraits = getAccountWideCombatTraits(
        event.battle.enemyCreatures,
        onlyUnique: true);

    final battleCalculator = BattleCalculator(config: gameConfig!);
    final overallWinProbability = battleCalculator.computeBattleWinProbability(
      playerCreatures: sortedPlayerCreatures,
      enemyCreatures: event.battle.enemyCreatures,
      playerCombatTraits: playerCombatTraits,
      enemyCombatTraits: enemyCombatTraits,
      playerComputedStats:
          computeCreaturesEffectiveStats(sortedPlayerCreatures),
      enemyComputedStats:
          computeCreaturesEffectiveStats(event.battle.enemyCreatures),
      playerItemSuccessBonuses:
          getItemSuccessRateModifiersByCreature(sortedPlayerCreatures),
      enemyItemSuccessBonuses:
          getItemSuccessRateModifiersByCreature(event.battle.enemyCreatures),
    );

    final initialEngineState = _engine.createInitialState(
      playerCreatures: sortedPlayerCreatures,
      battleConfig: event.battle,
    );

    _battleOutcomeStored = false;
    _userSub?.cancel();
    _userSub = _userRepo
        .getUserStream(event.userId)
        .listen((user) => add(BattleEvent.userChanged(user)));

    emit(state.copyWith(
      isLoading: false,
      isBattleLoading: false,
      isError: false,
      userId: event.userId,
      loadout: event.loadout,
      battle: event.battle,
      gameConfig: gameConfig,
      battleEngineState: initialEngineState,
      activeEnemyCreature: null,
      activePlayerCreature: null,
      enemyCreatures: List<FaCreature>.from(event.battle.enemyCreatures),
      playerCreatures: List<FaCreature>.from(sortedPlayerCreatures),
      playerCreaturesAll: sortedPlayerCreatures,
      enemyCombatTraits: enemyCombatTraits,
      playerCombatTraits: playerCombatTraits,
      currentBattleSuccessRate: 0,
      playerCp: 0,
      enemyCp: 0,
      battleLogs: const [],
      lastFrameLogs: const [],
      preparedEnemyCommand: null,
      awaitingInputFrom: null,
      currentTurn: 0,
      playerPower: 0,
      enemyPower: 0,
      currentStepPlayerWins: null,
      playerWin: false,
      playerLose: false,
      battleProgress: BattleProgress.idle,
      winProbability: overallWinProbability,
    ));
  }

  Future<void> _onUserChanged(
    _UserChanged event,
    Emitter<BattleState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      user: event.user,
    ));
  }

  Future<void> _onStartBattle(
    _StartBattle event,
    Emitter<BattleState> emit,
  ) async {
    if (_isResolving || state.battleEngineState == null) {
      return;
    }

    emit(state.copyWith(
      isBattleLoading: true,
      battleProgress: BattleProgress.inProgress,
      playerWin: false,
      playerLose: false,
      currentStepPlayerWins: null,
      lastFrameLogs: const [],
      preparedEnemyCommand: null,
    ));

    await _playBattleLoop(emit);
  }

  Future<void> _onProgressToNextStep(
    _ProgressToNextStep event,
    Emitter<BattleState> emit,
  ) async {
    if (_isResolving ||
        state.battleEngineState == null ||
        state.battleProgress != BattleProgress.inProgress ||
        state.playerWin ||
        state.playerLose) {
      return;
    }

    await _playBattleLoop(emit);
  }

  Future<void> _onPlayerBasicAttack(
    _PlayerBasicAttack event,
    Emitter<BattleState> emit,
  ) async {
    await _playBattleLoop(
      emit,
      openingPlayerCommand: battle_events.BasicAttack(side: engine.Side.player),
    );
  }

  Future<void> _onPlayerUseAbility(
    _PlayerUseAbility event,
    Emitter<BattleState> emit,
  ) async {
    await _playBattleLoop(
      emit,
      openingPlayerCommand: battle_events.UseAbility(
        side: engine.Side.player,
        abilityId: event.abilityId,
      ),
    );
  }

  Future<void> _onPlayerUseItem(
    _PlayerUseItem event,
    Emitter<BattleState> emit,
  ) async {
    await _playBattleLoop(
      emit,
      openingPlayerCommand: battle_events.UseItem(
        side: engine.Side.player,
        itemId: event.itemId,
        healAmount: event.healAmount,
      ),
    );
  }

  Future<void> _onPlayerSwap(
    _PlayerSwap event,
    Emitter<BattleState> emit,
  ) async {
    await _playBattleLoop(
      emit,
      openingPlayerCommand: battle_events.SwapActive(
        side: engine.Side.player,
        newIndex: event.index,
      ),
    );
  }

  Future<void> _playBattleLoop(
    Emitter<BattleState> emit, {
    battle_events.BattleCommand? openingPlayerCommand,
  }) async {
    if (_isResolving || state.battleEngineState == null) {
      return;
    }

    _isResolving = true;
    try {
      var currentEngineState = state.battleEngineState!;
      var nextPlayerCommand = openingPlayerCommand;
      var nextEnemyCommand =
          openingPlayerCommand == null ? null : state.preparedEnemyCommand;
      var autoSelectPlayerCommand = openingPlayerCommand == null;

      while (!emit.isDone && !currentEngineState.ended) {
        final result = _engine.tick(
          currentEngineState,
          command: nextPlayerCommand,
          enemyCommand: nextEnemyCommand,
          autoSelectPlayerCommand: autoSelectPlayerCommand,
          autoSelectEnemyCommand: nextEnemyCommand == null,
        );

        if (result.frames.isEmpty) {
          break;
        }

        for (var index = 0; index < result.frames.length; index++) {
          final frame = result.frames[index];
          if (emit.isDone) {
            return;
          }

          final preparedEnemyCommand =
              frame.state.awaitingInputFrom == engine.Side.player
                  ? result.preparedEnemyCommand
                  : null;
          emit(_mapFrameToState(
            frame,
            preparedEnemyCommand: preparedEnemyCommand,
          ));

          if (frame.state.ended) {
            break;
          }

          final delay = _delayAfterFrame(result.frames, index);
          if (delay > 0) {
            await Future.delayed(
              Duration(milliseconds: delay),
            );
          }
        }

        currentEngineState = result.state;
        nextPlayerCommand = null;
        nextEnemyCommand = null;
        autoSelectPlayerCommand = true;

        if (currentEngineState.ended || emit.isDone) {
          break;
        }
      }

      if (!emit.isDone && currentEngineState.ended && !_battleOutcomeStored) {
        _battleOutcomeStored = true;
        await _battleRepo.resolveBattle(
          userId: state.userId!,
          battle: state.battle!,
          userCreatures: state.playerCreaturesAll,
          isVictorious: currentEngineState.winner == engine.Side.player,
        );
      }
    } finally {
      _isResolving = false;
    }
  }

  int _delayAfterFrame(List<BattleFrame> frames, int index) {
    if (index >= frames.length - 1) {
      return 0;
    }

    final frame = frames[index];
    final nextFrame = frames[index + 1];
    if (frame.type == BattleFrameType.turnStart ||
        _isSkippedBecauseDefeated(frame) ||
        nextFrame.type == BattleFrameType.awaitingInput ||
        nextFrame.state.awaitingInputFrom == engine.Side.player) {
      return 0;
    }

    final playerActiveChanged = state.activePlayerCreature?.id !=
        _resolvedActive(frame.state, engine.Side.player)?.id;
    final enemyActiveChanged = state.activeEnemyCreature?.id !=
        _resolvedActive(frame.state, engine.Side.enemy)?.id;

    if (playerActiveChanged || enemyActiveChanged) {
      return max(BattleConfig.globalBattleDelayinMs, 650);
    }

    return BattleConfig.globalBattleDelayinMs;
  }

  bool _isSkippedBecauseDefeated(BattleFrame frame) {
    for (final event in frame.events) {
      if (event is battle_events.ActionSkipped &&
          (event.reason == 'Active creature is defeated.' ||
              event.reason == 'No active creature.')) {
        return true;
      }
    }
    return false;
  }

  BattleState _mapFrameToState(
    BattleFrame frame, {
    required battle_events.BattleCommand? preparedEnemyCommand,
  }) {
    final engineState = frame.state;
    final playerActive = _resolvedActive(engineState, engine.Side.player);
    final enemyActive = _resolvedActive(engineState, engine.Side.enemy);
    final stepWinner = _currentStepWinner(frame);

    return state.copyWith(
      isLoading: false,
      isBattleLoading: false,
      isError: false,
      battleEngineState: engineState,
      activePlayerCreature: playerActive,
      activeEnemyCreature: enemyActive,
      playerCreatures: _orderedCreaturesForUi(engineState, engine.Side.player),
      enemyCreatures: _orderedCreaturesForUi(engineState, engine.Side.enemy),
      currentBattleSuccessRate:
          _currentBattleSuccessRate(playerActive, enemyActive),
      playerCp: _currentCreatureCp(playerActive),
      enemyCp: _currentCreatureCp(enemyActive),
      battleLogs: engineState.logs,
      lastFrameLogs: frame.logs,
      preparedEnemyCommand: preparedEnemyCommand,
      awaitingInputFrom: engineState.awaitingInputFrom,
      currentTurn: engineState.turnNumber,
      playerPower: engineState.playerPower,
      enemyPower: engineState.enemyPower,
      currentStepPlayerWins: frame.type == BattleFrameType.turnStart
          ? null
          : (stepWinner ?? state.currentStepPlayerWins),
      playerWin: engineState.winner == engine.Side.player,
      playerLose: engineState.winner == engine.Side.enemy,
      battleProgress: engineState.ended
          ? BattleProgress.finished
          : BattleProgress.inProgress,
    );
  }

  FaCreature? _resolvedActive(engine.BattleState state, engine.Side side) {
    final loadout = state.loadoutFor(side);
    final active = loadout.active;
    if (active == null) {
      return null;
    }

    return createResolvedBattleCreature(
      creature: active,
      sideCreatures: [
        active,
        ...loadout.loadout,
      ],
      extraEffects: _effectsAffectingSide(state, side),
    );
  }

  List<FaCreature> _orderedCreaturesForUi(
    engine.BattleState state,
    engine.Side side,
  ) {
    final loadout = state.loadoutFor(side);
    final creatures = <FaCreature>[
      if (loadout.active != null && loadout.active!.currentStamina > 0)
        _resolvedActive(state, side)!,
      ...loadout.loadout.where((creature) => creature.currentStamina > 0),
    ];
    return creatures;
  }

  List<BattleEffect> _effectsAffectingSide(
    engine.BattleState state,
    engine.Side side,
  ) {
    final effects = <BattleEffect>[];
    for (final effect in state.playerSideEffects) {
      if (_effectTargetsSide(effect, owner: engine.Side.player, side: side)) {
        effects.add(effect);
      }
    }
    for (final effect in state.enemySideEffects) {
      if (_effectTargetsSide(effect, owner: engine.Side.enemy, side: side)) {
        effects.add(effect);
      }
    }
    for (final effect in state.environmentEffects) {
      if (_effectTargetsSide(effect, owner: null, side: side)) {
        effects.add(effect);
      }
    }
    return effects;
  }

  bool _effectTargetsSide(
    BattleEffect effect, {
    required engine.Side? owner,
    required engine.Side side,
  }) {
    switch (effect.target) {
      case EffectTarget.playerActive:
        if (owner == null) {
          return true;
        }
        return owner == side;
      case EffectTarget.enemyActive:
        if (owner == null) {
          return true;
        }
        return owner.opponent == side;
      case EffectTarget.bothActives:
        return true;
    }
  }

  double _currentCreatureCp(FaCreature? creature) {
    if (creature == null) {
      return 0;
    }
    return computeCreatureCombatPower(creature, null);
  }

  double _currentBattleSuccessRate(FaCreature? player, FaCreature? enemy) {
    if (player == null || enemy == null) {
      return 0;
    }

    final playerCp = _currentCreatureCp(player);
    final enemyCp = _currentCreatureCp(enemy);
    final diff = playerCp - enemyCp;
    return (0.5 + (diff / 200.0)).clamp(0.0, 1.0);
  }

  bool? _currentStepWinner(BattleFrame frame) {
    for (final event in frame.events) {
      if (event is battle_events.CreatureFainted) {
        return event.side == engine.Side.enemy;
      }
      if (event is battle_events.BattleEnded) {
        return event.winner == engine.Side.player;
      }
    }
    return null;
  }

  @override
  Future<void> close() async {
    await _userSub?.cancel();
    return super.close();
  }
}
