part of 'user_bloc.dart';

@freezed
class UserEvent with _$UserEvent {
  const factory UserEvent.init() = _Init;
  const factory UserEvent.getUserData(User user) = _GetUserData;
  const factory UserEvent.itemsChanged(List<FaItem> items) = _ItemsChanged;
  const factory UserEvent.creaturesChanged(List<FaCreature> creatures) =
      _CreaturesChanged;
  const factory UserEvent.userChanged(FAUser user) = _UserChanged;
  const factory UserEvent.loadoutChanged(FaLoadout loadout) = _LoadoutChanged;
  const factory UserEvent.runUserTravelCleanup() = _RunUserTravelCleanup;
  const factory UserEvent.blueprintsChanged(List<FaBlueprint> blueprints) =
      _BlueprintsChanged;
}
