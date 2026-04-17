part of 'battle_bloc.dart';

enum BattleProgress {
  idle,
  inProgress,
  finished,
}

@freezed
class BattleState with _$BattleState {
  const factory BattleState({
    @Default(false) bool isLoading,
    @Default(false) bool isBattleLoading,
    @Default(false) bool isError,
    @Default(null) FaGameConfig? gameConfig,
    FAUser? user,
    String? userId,
    FaLoadout? loadout,
    FaBattle? battle,
    engine.BattleState? battleEngineState,
    FaCreature? activeEnemyCreature,
    FaCreature? activePlayerCreature,
    @Default(<FaCreature>[]) List<FaCreature> enemyCreatures,
    @Default(<FaCreature>[]) List<FaCreature> playerCreatures,
    @Default(<FaCreature>[]) List<FaCreature> playerCreaturesAll,
    @Default(<CreatureTrait>[]) List<CreatureTrait> playerCombatTraits,
    @Default(<CreatureTrait>[]) List<CreatureTrait> enemyCombatTraits,
    @Default(0) double currentBattleSuccessRate,
    @Default(0) double enemyCp,
    @Default(0) double playerCp,
    @Default(0) double winProbability,
    @Default(<BattleLog>[]) List<BattleLog> battleLogs,
    @Default(<BattleLog>[]) List<BattleLog> lastFrameLogs,
    battle_events.BattleCommand? preparedEnemyCommand,
    engine.Side? awaitingInputFrom,
    @Default(0) int currentTurn,
    @Default(0) int playerPower,
    @Default(0) int enemyPower,
    bool? currentStepPlayerWins,
    @Default(false) bool playerWin,
    @Default(false) bool playerLose,
    @Default(BattleProgress.idle) BattleProgress battleProgress,
  }) = _BattleState;
}
