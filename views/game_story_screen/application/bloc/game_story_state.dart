part of 'game_story_bloc.dart';

@freezed
class GameStoryState with _$GameStoryState {
  const factory GameStoryState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default(false) bool isCompleted,
    @Default('') String userId,
    @Default(<FaStoryScene>[]) List<FaStoryScene> stories,
    @Default(null) FaStoryScene? selectedStory,
    @Default(null) FaStorySceneStep? selectedStoryStep,
    @Default(null) FaStorySceneStepPhase? selectedStoryStepPhase,
  }) = _GameStoryState;
}
