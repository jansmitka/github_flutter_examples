import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';

part 'game_config_event.dart';
part 'game_config_state.dart';
part 'game_config_bloc.freezed.dart';

class GameConfigBloc extends Bloc<GameConfigEvent, GameConfigState> {
  final GameConfigRepository repo;

  GameConfigBloc(this.repo)
      : super(const GameConfigState(
          isLoading: true,
          screenState: GameConfigScreenState.loading,
        )) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(_Load event, Emitter<GameConfigState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
      errorMessage: null,
      screenState: GameConfigScreenState.loading,
    ));

    try {
      final config = await repo.load();
      if (config.items.isEmpty &&
          config.chests.isEmpty &&
          config.eggs.isEmpty &&
          config.creatureTraits.isEmpty &&
          config.creatures.isEmpty) {
        emit(state.copyWith(
          isLoading: false,
          screenState: GameConfigScreenState.empty,
        ));
        return;
      }

      emit(state.copyWith(
        isLoading: false,
        screenState: GameConfigScreenState.ready,
        config: config,
      ));
    } catch (error) {
      debugPrint('Failed to load game config: $error');
      emit(state.copyWith(
        isLoading: false,
        isError: true,
        screenState: GameConfigScreenState.error,
        errorMessage: error.toString(),
      ));
    }
  }
}
