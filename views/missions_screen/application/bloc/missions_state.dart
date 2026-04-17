part of 'missions_bloc.dart';

@freezed
class MissionsState with _$MissionsState {
  const factory MissionsState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default(null) FAUser? user,
    @Default(null) FaGameConfig? gameConfig,
    @Default(<FaMission>[]) List<FaMission> playersMissions,
  }) = _MissionsState;
}
