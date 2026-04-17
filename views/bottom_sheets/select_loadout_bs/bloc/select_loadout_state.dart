part of 'select_loadout_bloc.dart';

@freezed
class SelectLoadoutState with _$SelectLoadoutState {
  const factory SelectLoadoutState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    FAUser? user,
    @Default(<FaLoadout>[]) List<FaLoadout> loadouts,
  }) = _SelectLoadoutState;
}
