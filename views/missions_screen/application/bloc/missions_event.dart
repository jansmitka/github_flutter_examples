part of 'missions_bloc.dart';

@freezed
class MissionsEvent with _$MissionsEvent {
  const factory MissionsEvent.init(FAUser user) = _Init;
  const factory MissionsEvent.missionsChanged(List<FaMission> missions) =
      _MissionsChanged;
}
