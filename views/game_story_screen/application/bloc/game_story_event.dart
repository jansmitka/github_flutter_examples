part of 'game_story_bloc.dart';

@freezed
class GameStoryEvent with _$GameStoryEvent {
  const factory GameStoryEvent.init() = _Init;
  const factory GameStoryEvent.playStoryDialog(String storyId) =
      _PlayStoryDialog;
  const factory GameStoryEvent.alwaysPlayStoryDialo(String storyId) =
      _AlwaysPlayStoryDialo;
  const factory GameStoryEvent.proggressToNextPhase() = _ProggressToNextPhase;
}
