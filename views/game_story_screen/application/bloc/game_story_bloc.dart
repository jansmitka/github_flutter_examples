import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_story_scene.dart';
import 'package:fantarise/src/domain/repositories/user_reporitory.dart';
import 'package:fantarise/src/settings/constants/jsons.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/services.dart';

part 'game_story_event.dart';
part 'game_story_state.dart';
part 'game_story_bloc.freezed.dart';

class GameStoryBloc extends Bloc<GameStoryEvent, GameStoryState> {
  final _firebaseAuth = getIt<FirebaseAuth>();
  final _userRepo = getIt<UserRepository>();
  GameStoryBloc() : super(const GameStoryState()) {
    on<_Init>(_onInit);
    on<_PlayStoryDialog>(_onPlayStoryDialog);
    on<_AlwaysPlayStoryDialo>(_onAlwaysPlayStoryDialo);
    on<_ProggressToNextPhase>(_onProggressToNextPhase);
  }

  Future<void> _onInit(_Init event, Emitter<GameStoryState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      isCompleted: false,
      userId: _firebaseAuth.currentUser?.uid ?? '',
    ));
    final rawStory = await rootBundle.loadString(
      FAJsons.storyEldara,
    );
    final storiesJson = jsonDecode(rawStory) as Map<String, dynamic>;
    final stories = <FaStoryScene>[
      for (final entry in storiesJson.entries)
        if (entry.value is Map<String, dynamic>)
          FaStoryScene.fromJsonWithId(
            entry.key,
            Map<String, dynamic>.from(entry.value as Map),
          ),
    ];
    emit(state.copyWith(stories: stories));
  }

  Future<void> _onPlayStoryDialog(
      _PlayStoryDialog event, Emitter<GameStoryState> emit) async {
    final normalizedStoryId = _normalizeStoryId(event.storyId);
    FaStoryScene? selectedStory;
    for (final story in state.stories) {
      if (story.sceneId == event.storyId) {
        selectedStory = story;
        break;
      }
    }
    if (selectedStory?.displayOnce == true && normalizedStoryId.isNotEmpty) {
      final user = getIt<UserBloc>().state.user;
      final seenStoryIds = user?.storyDialogIdSeen ?? const <String>[];
      if (seenStoryIds.contains(normalizedStoryId)) {
        return;
      }
      final userId =
          state.userId.isNotEmpty ? state.userId : user?.userId ?? '';
      if (userId.isNotEmpty) {
        await _userRepo.addUserProfileStoryDialog(userId, normalizedStoryId);
      }
    }
    emit(
      state.copyWith(
        selectedStory: null,
        selectedStoryStep: null,
        selectedStoryStepPhase: null,
      ),
    );

    emit(
      state.copyWith(
        selectedStory: selectedStory,
        selectedStoryStep: selectedStory?.steps.first,
        selectedStoryStepPhase: selectedStory?.steps.first.phases?.first,
      ),
    );
  }

  Future<void> _onAlwaysPlayStoryDialo(
      _AlwaysPlayStoryDialo event, Emitter<GameStoryState> emit) async {
    FaStoryScene? selectedStory;
    for (final story in state.stories) {
      if (story.sceneId == event.storyId) {
        selectedStory = story;
        break;
      }
    }

    emit(
      state.copyWith(
        selectedStory: null,
        selectedStoryStep: null,
        selectedStoryStepPhase: null,
      ),
    );

    emit(
      state.copyWith(
        selectedStory: selectedStory,
        selectedStoryStep: selectedStory?.steps.first,
        selectedStoryStepPhase: selectedStory?.steps.first.phases?.first,
      ),
    );
  }

  Future<void> _onProggressToNextPhase(
      _ProggressToNextPhase event, Emitter<GameStoryState> emit) async {
    final story = state.selectedStory;
    final currentStep = state.selectedStoryStep;
    if (story == null || currentStep == null) {
      return;
    }

    final phases = currentStep.phases ?? const <FaStorySceneStepPhase>[];
    final currentPhase = state.selectedStoryStepPhase;
    FaStorySceneStepPhase? nextPhase;
    if (phases.isNotEmpty) {
      if (currentPhase == null) {
        nextPhase = phases.first;
      } else {
        final currentPhaseIndex = phases.indexWhere((p) => p == currentPhase);
        final nextPhaseIndex = currentPhaseIndex + 1;
        if (currentPhaseIndex != -1 && nextPhaseIndex < phases.length) {
          nextPhase = phases[nextPhaseIndex];
        }
      }
    }

    if (nextPhase != null) {
      emit(
        state.copyWith(
          selectedStoryStepPhase: nextPhase,
          isCompleted: false,
        ),
      );
      return;
    }

    final steps = story.steps;
    final currentStepIndex = steps.indexWhere(
      (step) =>
          step.stepId.isNotEmpty && step.stepId == currentStep.stepId ||
          step == currentStep,
    );
    final nextStepIndex = currentStepIndex + 1;
    if (currentStepIndex != -1 && nextStepIndex < steps.length) {
      final nextStep = steps[nextStepIndex];
      emit(
        state.copyWith(
          selectedStoryStep: nextStep,
          selectedStoryStepPhase: nextStep.phases?.first,
          isCompleted: false,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        selectedStory: null,
        selectedStoryStep: null,
        selectedStoryStepPhase: null,
        isCompleted: true,
      ),
    );
  }

  String _normalizeStoryId(String id) => id.trim().toLowerCase();
}
