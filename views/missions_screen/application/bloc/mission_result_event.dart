part of 'mission_result_bloc.dart';

@freezed
class MissionResultEvent with _$MissionResultEvent {
  const factory MissionResultEvent.init(FAUser user, FaMission mission) = _Init;
  const factory MissionResultEvent.addKeyToCreature(GlobalKey key) =
      _AddKeyToCreature;
  const factory MissionResultEvent.addKeyToObjective(GlobalKey key) =
      _AddKeyToObjective;
  const factory MissionResultEvent.startMission() = _StartMission;
  const factory MissionResultEvent.progressToNextStep() = _ProgressToNextStep;
}
