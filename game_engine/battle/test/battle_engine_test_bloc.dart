import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_battle.dart';
import 'package:fantarise/src/domain/models/fa_battle_info.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/game_engine/battle/battle_configs/battle_configs.dart';
import 'package:fantarise/src/game_engine/battle/battle_engine.dart';
import 'package:fantarise/src/game_engine/battle/battle_events/battle_events.dart';
import 'package:fantarise/src/game_engine/battle/battle_log.dart';
import 'package:fantarise/src/game_engine/battle/battle_result.dart';
import 'package:fantarise/src/game_engine/battle/battle_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'battle_engine_test_event.dart';
part 'battle_engine_test_state.dart';
part 'battle_engine_test_bloc.freezed.dart';

class BattleEngineTestBloc
    extends Bloc<BattleEngineTestEvent, BattleEngineTestState> {
  final BattleEngine _engine;

  BattleEngineTestBloc({BattleEngine? engine})
      : _engine = engine ?? BattleEngine(),
        super(const BattleEngineTestState()) {
    on<_Started>(_onStarted);
    on<_StartBattle>(_onStartBattle);
    on<_PlayerBasicAttack>(_onPlayerBasicAttack);
    on<_PlayerUseAbility>(_onPlayerUseAbility);
    on<_PlayerUsePotion>(_onPlayerUsePotion);
    on<_SwapSelectionRequested>(_onSwapSelectionRequested);
    on<_SwapSelectionCancelled>(_onSwapSelectionCancelled);
    on<_PlayerSwap>(_onPlayerSwap);
  }

  /// Creates deterministic sandbox battle setup and keeps the bloc idle.
  void _onStarted(_Started event, Emitter<BattleEngineTestState> emit) {
    if (event.playerCreatures.isEmpty ||
        event.battleConfig.enemyCreatures.isEmpty) {
      emit(state.copyWith(
        initialized: true,
        battleConfig: event.battleConfig,
        battleState: null,
        lastEvents: const [],
        lastLogs: const [],
        battleInfo: null,
        isSelectingSwapTarget: false,
        preparedEnemyCommand: null,
        awaitingInputFrom: null,
        battleEnded: false,
        winner: null,
        message: 'Cannot initialize battle: missing creatures.',
      ));
      return;
    }

    final initialState = _engine.createInitialState(
      playerCreatures: event.playerCreatures,
      battleConfig: event.battleConfig,
      environmentEffects: event.enviromentEffects ?? const [],
    );

    emit(state.copyWith(
      initialized: true,
      battleConfig: event.battleConfig,
      battleState: initialState,
      lastEvents: const [],
      lastLogs: const [],
      battleInfo: null,
      isSelectingSwapTarget: false,
      preparedEnemyCommand: null,
      awaitingInputFrom: null,
      battleEnded: false,
      winner: null,
      message: 'Idle. Press Start Battle.',
    ));
  }

  /// Starts the configured battle and processes first tick so the engine can
  /// immediately request player input for turn 1.
  Future<void> _onStartBattle(
    _StartBattle event,
    Emitter<BattleEngineTestState> emit,
  ) async {
    final current = state.battleState;
    if (current == null) {
      emit(state.copyWith(
        message: 'Cannot start battle: battle is not initialized.',
        battleInfo: null,
      ));
      return;
    }

    if (current.tick > 0) {
      return;
    }

    emit(state.copyWith(
      isSelectingSwapTarget: false,
      preparedEnemyCommand: null,
    ));
    final firstResult = _engine.tick(current);
    await _resolveUntilPlayerInput(emit, firstResult);
  }

  Future<void> _onPlayerBasicAttack(
    _PlayerBasicAttack event,
    Emitter<BattleEngineTestState> emit,
  ) async {
    final current = state.battleState;
    if (current == null) return;
    final preparedEnemyCommand = state.preparedEnemyCommand;
    emit(state.copyWith(
      isSelectingSwapTarget: false,
      preparedEnemyCommand: null,
    ));
    final result = _engine.tick(
      current,
      command: BasicAttack(side: Side.player),
      enemyCommand: preparedEnemyCommand,
      autoSelectEnemyCommand: preparedEnemyCommand == null,
    );
    await _resolveUntilPlayerInput(emit, result);
  }

  Future<void> _onPlayerUseAbility(
    _PlayerUseAbility event,
    Emitter<BattleEngineTestState> emit,
  ) async {
    final current = state.battleState;
    if (current == null) return;
    final preparedEnemyCommand = state.preparedEnemyCommand;
    emit(state.copyWith(
      isSelectingSwapTarget: false,
      preparedEnemyCommand: null,
    ));
    final result = _engine.tick(
      current,
      command: UseAbility(
        side: Side.player,
        abilityId: event.abilityId,
      ),
      enemyCommand: preparedEnemyCommand,
      autoSelectEnemyCommand: preparedEnemyCommand == null,
    );
    await _resolveUntilPlayerInput(emit, result);
  }

  Future<void> _onPlayerUsePotion(
    _PlayerUsePotion event,
    Emitter<BattleEngineTestState> emit,
  ) async {
    final current = state.battleState;
    if (current == null) return;
    final preparedEnemyCommand = state.preparedEnemyCommand;
    emit(state.copyWith(
      isSelectingSwapTarget: false,
      preparedEnemyCommand: null,
    ));
    final result = _engine.tick(
      current,
      command: UseItem(
        side: Side.player,
        itemId: 'minor_potion',
        healAmount: 18,
      ),
      enemyCommand: preparedEnemyCommand,
      autoSelectEnemyCommand: preparedEnemyCommand == null,
    );
    await _resolveUntilPlayerInput(emit, result);
  }

  void _onSwapSelectionRequested(
    _SwapSelectionRequested event,
    Emitter<BattleEngineTestState> emit,
  ) {
    final canSelect = state.awaitingInputFrom == Side.player &&
        !state.battleEnded &&
        state.battleState != null &&
        state.battleState!.player.loadout.isNotEmpty;
    if (!canSelect) {
      return;
    }

    emit(state.copyWith(isSelectingSwapTarget: true));
  }

  void _onSwapSelectionCancelled(
    _SwapSelectionCancelled event,
    Emitter<BattleEngineTestState> emit,
  ) {
    if (!state.isSelectingSwapTarget) {
      return;
    }

    emit(state.copyWith(isSelectingSwapTarget: false));
  }

  Future<void> _onPlayerSwap(
    _PlayerSwap event,
    Emitter<BattleEngineTestState> emit,
  ) async {
    final current = state.battleState;
    if (current == null) return;
    final preparedEnemyCommand = state.preparedEnemyCommand;
    emit(state.copyWith(
      isSelectingSwapTarget: false,
      preparedEnemyCommand: null,
    ));
    final result = _engine.tick(
      current,
      command: SwapActive(
        side: Side.player,
        newIndex: event.index,
      ),
      enemyCommand: preparedEnemyCommand,
      autoSelectEnemyCommand: preparedEnemyCommand == null,
    );
    await _resolveUntilPlayerInput(emit, result);
  }

  Future<void> _resolveUntilPlayerInput(
    Emitter<BattleEngineTestState> emit,
    EngineResult initialResult,
  ) async {
    var result = initialResult;

    while (true) {
      await _applyResult(emit, result);

      if (result.state.ended ||
          result.awaitingInputFrom == Side.player ||
          result.frames.isEmpty) {
        return;
      }

      result = _engine.tick(result.state);
    }
  }

  /// Normalizes one engine result into UI-friendly state slices.
  Future<void> _applyResult(
    Emitter<BattleEngineTestState> emit,
    EngineResult result,
  ) async {
    if (result.frames.isEmpty) {
      emit(state.copyWith(
        initialized: true,
        battleState: result.state,
        lastEvents: const [],
        lastLogs: const [],
        battleInfo: null,
        preparedEnemyCommand: result.awaitingInputFrom == Side.player
            ? result.preparedEnemyCommand
            : null,
        awaitingInputFrom: result.awaitingInputFrom,
        battleEnded: result.state.ended,
        winner: result.state.winner,
        message: result.state.ended
            ? 'Battle ended. Winner: ${result.state.winner?.label}'
            : result.awaitingInputFrom == Side.player
                ? 'Waiting for player command.'
                : 'Turn resolved.',
      ));
      return;
    }

    for (var index = 0; index < result.frames.length; index++) {
      final frame = result.frames[index];
      emit(state.copyWith(
        initialized: true,
        battleState: frame.state,
        lastEvents: frame.events,
        lastLogs: frame.logs,
        battleInfo: FaBattleInfo.fromFrame(
          logs: frame.logs,
          events: frame.events,
        ),
        preparedEnemyCommand: frame.state.awaitingInputFrom == Side.player
            ? result.preparedEnemyCommand
            : null,
        awaitingInputFrom: frame.state.awaitingInputFrom,
        battleEnded: frame.state.ended,
        winner: frame.state.winner,
        message: frame.state.ended
            ? 'Battle ended. Winner: ${frame.state.winner?.label}'
            : frame.state.awaitingInputFrom == Side.player
                ? 'Waiting for player command.'
                : 'Turn ${frame.state.turnNumber}, tick ${frame.state.tick}',
      ));

      final delay = _delayAfterFrame(result.frames, index);
      if (delay > 0) {
        await Future<void>.delayed(
          Duration(milliseconds: delay),
        );
      }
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
        nextFrame.state.awaitingInputFrom == Side.player) {
      return 0;
    }

    return BattleConfig.globalBattleDelayinMs;
  }

  bool _isSkippedBecauseDefeated(BattleFrame frame) {
    for (final event in frame.events) {
      if (event is ActionSkipped &&
          (event.reason == 'Active creature is defeated.' ||
              event.reason == 'No active creature.')) {
        return true;
      }
    }
    return false;
  }
}
