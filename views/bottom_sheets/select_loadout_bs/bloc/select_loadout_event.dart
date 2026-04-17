part of 'select_loadout_bloc.dart';

@freezed
class SelectLoadoutEvent with _$SelectLoadoutEvent {
  const factory SelectLoadoutEvent.init({required FAUser user}) = _Init;
  const factory SelectLoadoutEvent.selectLoadout({required FaLoadout loadout}) =
      _SelectLoadout;
  const factory SelectLoadoutEvent.renameLoadout({
    required FaLoadout loadout,
    required String name,
  }) = _RenameLoadout;
  const factory SelectLoadoutEvent.buyLoadout() = _BuyLoadout;
}
