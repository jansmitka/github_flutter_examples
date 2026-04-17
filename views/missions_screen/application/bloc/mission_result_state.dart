part of 'mission_result_bloc.dart';

enum MissionProgress {
  idle,
  inProgress,
  finished,
}

@freezed
class MissionResultState with _$MissionResultState {
  const factory MissionResultState({
    @Default(false) bool isLoading,
    @Default(false) bool isMissionCalculating,
    @Default(false) bool isError,
    @Default(null) FAUser? user,
    FaMission? mission,
    FaLoadout? loadout,
    @Default([]) List<GlobalKey> creaturesKeys,
    @Default([]) List<GlobalKey> objectivesKeys,
    @Default(<FaCreature>[]) List<FaCreature> allCreatures,
    @Default(<FaMissionObjective>[]) List<FaMissionObjective> allObjectives,
    FaCreature? activeCreature,
    FaMissionObjective? activeObjective,
    @Default(<FaCreature>[]) List<FaCreature> waitingCreatures,
    @Default(<FaMissionObjective>[]) List<FaMissionObjective> pendingObjectives,
    @Default(<CreatureTrait>[]) List<CreatureTrait> playerCombatTraits,
    @Default(0.0) double currentSuccessRate,
    @Default(0.0) double playerCp,
    @Default(0.0) double objectiveCp,
    bool? currentStepPlayerWins,
    @Default(false) bool playerWon,
    @Default(false) bool playerLost,
    @Default(MissionProgress.idle) MissionProgress missionProgress,
    @Default(0) int stepToken,
  }) = _MissionResultState;
}
