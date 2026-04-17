part of 'mission_detail_bloc.dart';

// @freezed
// class MissionDetailEvent with _$MissionDetailEvent {
//   const factory MissionDetailEvent.started() = _Started;
// }

@freezed
class MissionDetailEvent with _$MissionDetailEvent {
  const factory MissionDetailEvent.init(FAUser user, FaMission mission) = _Init;
  const factory MissionDetailEvent.missionsChanged(FaMission mission) =
      _MissionsChanged;
  const factory MissionDetailEvent.userChanged(FAUser user) = _UserChanged;
  const factory MissionDetailEvent.startMission(
      FaMission mission, FaLoadout loadout) = _StartMission;
}
