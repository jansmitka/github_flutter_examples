part of 'battle_engine_test_bloc.dart';

@freezed
class BattleEngineTestState with _$BattleEngineTestState {
  const factory BattleEngineTestState({
    @Default(false) bool initialized,
    FaBattle? battleConfig,
    BattleState? battleState,
    @Default(<BattleStateEvent>[]) List<BattleStateEvent> lastEvents,
    @Default(<BattleLog>[]) List<BattleLog> lastLogs,
    FaBattleInfo? battleInfo,
    @Default(false) bool isSelectingSwapTarget,
    BattleCommand? preparedEnemyCommand,
    Side? awaitingInputFrom,
    @Default(false) bool battleEnded,
    Side? winner,
    String? message,
  }) = _BattleEngineTestState;
}
