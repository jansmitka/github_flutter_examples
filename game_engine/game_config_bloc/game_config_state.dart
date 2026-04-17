part of 'game_config_bloc.dart';

enum GameConfigScreenState {
  loading,
  ready,
  empty,
  error,
}

@freezed
class GameConfigState with _$GameConfigState {
  const factory GameConfigState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default(GameConfigScreenState.loading) GameConfigScreenState screenState,
    FaGameConfig? config,
    String? errorMessage,
  }) = _GameConfigState;
}
