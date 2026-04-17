part of 'game_config_bloc.dart';

@freezed
class GameConfigEvent with _$GameConfigEvent {
  const factory GameConfigEvent.load() = _Load;
}
