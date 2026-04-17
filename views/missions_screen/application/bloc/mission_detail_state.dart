part of 'mission_detail_bloc.dart';

@freezed
class MissionDetailState with _$MissionDetailState {
  const factory MissionDetailState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default(null) FAUser? user,
    FaMission? mission,
  }) = _MissionDetailState;
}
