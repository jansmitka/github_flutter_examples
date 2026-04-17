import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_mission_objective.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/loadout_repository.dart';
import 'package:fantarise/src/domain/repositories/missions_repository.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/game_engine/traits_calculator/traits_calculator.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'mission_result_event.dart';
part 'mission_result_state.dart';
part 'mission_result_bloc.freezed.dart';

class _MissionStep {
  final FaCreature creature;
  final FaMissionObjective objective;
  final double playerCp;
  final double objectiveCp;
  final double successRate;
  final bool playerWins;

  _MissionStep({
    required this.creature,
    required this.objective,
    required this.playerCp,
    required this.objectiveCp,
    required this.successRate,
    required this.playerWins,
  });
}

class MissionResultBloc extends Bloc<MissionResultEvent, MissionResultState> {
  final _loadoutRepo = getIt<LoadoutRepository>();
  final _missionRepo = getIt<MissionsRepository>();
  final Random _rng = Random.secure();
  final List<_MissionStep> _plannedSteps = [];
  final List<FaCreature> _replayCreatureQueue = [];
  final List<FaMissionObjective> _replayObjectiveQueue = [];
  int _stepIndex = 0;
  bool? _questWin;

  MissionResultBloc() : super(const MissionResultState()) {
    on<_Init>(_onInit);
    on<_AddKeyToCreature>(_onAddKeyToCreature);
    on<_AddKeyToObjective>(_onAddKeyToObjective);
    on<_StartMission>(_onStartMission);
    on<_ProgressToNextStep>(_onProgressToNextStep);
  }

  Future<void> _onInit(_Init event, Emitter<MissionResultState> emit) async {
    _plannedSteps.clear();
    _replayCreatureQueue.clear();
    _replayObjectiveQueue.clear();
    _stepIndex = 0;
    _questWin = null;

    emit(state.copyWith(
      isLoading: true,
      isError: false,
      user: event.user,
      mission: event.mission,
      loadout: null,
      creaturesKeys: const [],
      objectivesKeys: const [],
      allCreatures: const [],
      allObjectives: const [],
      activeCreature: null,
      activeObjective: null,
      waitingCreatures: const [],
      pendingObjectives: const [],
      playerCombatTraits: const [],
      currentSuccessRate: 0,
      playerCp: 0,
      objectiveCp: 0,
      currentStepPlayerWins: null,
      playerWon: false,
      playerLost: false,
      missionProgress: MissionProgress.idle,
      stepToken: 0,
    ));

    final result = await _loadoutRepo.getUserLoadout(
        event.user.userId!, event.mission.loadoutId!);

    if (result.isSuccess) {
      final sortedPlayerCreatures = List<FaCreature>.from(
        result.value!.creatures,
      )..sort((a, b) => a.slotIndex.compareTo(b.slotIndex));
      final resultLoadout =
          result.value!.copyWith(creatures: sortedPlayerCreatures);
      final creatureKeys = List<GlobalKey>.generate(
        resultLoadout.creatures.length,
        (_) => GlobalKey(),
      );
      final objectiveKeys = List<GlobalKey>.generate(
        event.mission.objectives.length,
        (_) => GlobalKey(),
      );

      final playerCombatTraits =
          getAccountWideCombatTraits(result.value!.creatures);

      emit(state.copyWith(
        isLoading: false,
        isMissionCalculating: false,
        isError: false,
        loadout: resultLoadout,
        creaturesKeys: creatureKeys,
        objectivesKeys: objectiveKeys,
        allCreatures: resultLoadout.creatures,
        allObjectives: event.mission.objectives,
        activeCreature: null,
        activeObjective: null,
        waitingCreatures: const [],
        pendingObjectives: const [],
        playerCombatTraits: playerCombatTraits,
        currentSuccessRate: 0,
        playerCp: 0,
        objectiveCp: 0,
        currentStepPlayerWins: null,
        playerWon: false,
        playerLost: false,
        missionProgress: MissionProgress.idle,
        stepToken: 0,
      ));
    } else {
      emit(state.copyWith(
        isLoading: false,
        isMissionCalculating: false,
        isError: true,
      ));
    }
  }

  void _onAddKeyToCreature(
      _AddKeyToCreature event, Emitter<MissionResultState> emit) {
    final newList = List<GlobalKey>.from(state.creaturesKeys)..add(event.key);
    emit(state.copyWith(
      creaturesKeys: newList,
    ));
  }

  void _onAddKeyToObjective(
      _AddKeyToObjective event, Emitter<MissionResultState> emit) {
    final newList = List<GlobalKey>.from(state.objectivesKeys)..add(event.key);
    emit(state.copyWith(
      objectivesKeys: newList,
    ));
  }

  Future<void> _onStartMission(
      _StartMission event, Emitter<MissionResultState> emit) async {
    if (state.loadout == null || state.mission == null) return;

    emit(state.copyWith(
      isMissionCalculating: true,
      isError: false,
    ));

    _plannedSteps.clear();
    _replayCreatureQueue
      ..clear()
      ..addAll(state.loadout!.creatures);
    _replayObjectiveQueue
      ..clear()
      ..addAll(state.mission!.objectives);
    _stepIndex = 0;
    _questWin = null;

    if (_replayCreatureQueue.isEmpty || _replayObjectiveQueue.isEmpty) {
      emit(state.copyWith(
        isMissionCalculating: false,
        missionProgress: MissionProgress.finished,
        playerWon: _replayObjectiveQueue.isEmpty,
        playerLost: _replayCreatureQueue.isEmpty,
      ));
      return;
    }

    final computedStats =
        computeCreaturesEffectiveStats(state.loadout!.creatures);
    final itemSuccessBonuses =
        getItemSuccessRateModifiersByCreature(state.loadout!.creatures);

    final creatureQueue = List<FaCreature>.from(state.loadout!.creatures);
    final objectiveQueue =
        List<FaMissionObjective>.from(state.mission!.objectives);

    while (creatureQueue.isNotEmpty && objectiveQueue.isNotEmpty) {
      final creature = creatureQueue.first;
      final objective = objectiveQueue.first;

      final playerCp =
          computeCreatureCombatPower(creature, computedStats[creature.id]);
      final objectiveCp = objective.combatPower;

      const double maxDiff = 100.0;
      final diff = playerCp - objectiveCp;
      double rawChance;
      if (diff >= maxDiff) {
        rawChance = 1.0;
      } else if (diff <= -maxDiff) {
        rawChance = 0.0;
      } else {
        rawChance = 0.5 + (diff / (2 * maxDiff));
      }

      final traitBoost = getCombinedEffectValueOfTraits(
        state.playerCombatTraits,
        type: TraitStat.fightSuccess,
      );
      final itemBoost = itemSuccessBonuses[creature.id] ?? 0.0;

      double successRate = 0.0;
      rawChance > 0
          ? successRate = (rawChance + traitBoost + itemBoost).clamp(0.0, 1.0)
          : 0.0;
      final playerWins = _rng.nextDouble() < successRate;

      _plannedSteps.add(_MissionStep(
        creature: creature,
        objective: objective,
        playerCp: playerCp,
        objectiveCp: objectiveCp,
        successRate: successRate,
        playerWins: playerWins,
      ));

      if (playerWins) {
        objectiveQueue.removeAt(0);
        if (objectiveQueue.isEmpty) {
          _questWin = true;
        }
      } else {
        creatureQueue.removeAt(0);
        if (creatureQueue.isEmpty) {
          _questWin = false;
        }
      }
    }

    //Resolve the quest and push all the data to BE
    await _missionRepo.resolveMission(
      userId: state.user!.userId!,
      mission: state.mission!,
      userCreatures: state.allCreatures,
      isVictorious: _questWin ?? false,
    );

    if (_plannedSteps.isEmpty) {
      emit(state.copyWith(
        isMissionCalculating: false,
        missionProgress: MissionProgress.finished,
        playerWon: _questWin ?? false,
        playerLost: !(_questWin ?? true),
      ));
      return;
    }

    final first = _plannedSteps.first;
    // Remove the active ones from the replay queues so waiting/pending match.
    _replayCreatureQueue.removeWhere((c) => c.id == first.creature.id);
    _replayObjectiveQueue.remove(first.objective);

    emit(state.copyWith(
      isMissionCalculating: false,
      missionProgress: MissionProgress.inProgress,
      activeCreature: first.creature,
      activeObjective: first.objective,
      waitingCreatures: List<FaCreature>.from(_replayCreatureQueue),
      pendingObjectives: List<FaMissionObjective>.from(_replayObjectiveQueue),
      currentSuccessRate: first.successRate,
      playerCp: first.playerCp,
      objectiveCp: first.objectiveCp,
      currentStepPlayerWins: first.playerWins,
      playerWon: _questWin ?? false,
      playerLost: _questWin == null ? false : !_questWin!,
      stepToken: state.stepToken + 1,
    ));
  }

  Future<void> _onProgressToNextStep(
      _ProgressToNextStep event, Emitter<MissionResultState> emit) async {
    if (_plannedSteps.isEmpty) return;

    emit(state.copyWith(isLoading: true, isError: false));

    final current = _plannedSteps[_stepIndex];

    final nextIndex = _stepIndex + 1;
    _stepIndex = nextIndex;

    if (nextIndex >= _plannedSteps.length) {
      emit(state.copyWith(
        isLoading: false,
        isError: false,
        // Keep the last active creature visible when the quest ends (especially on win).
        activeCreature: _questWin == true ? current.creature : null,
        activeObjective: null,
        waitingCreatures: List<FaCreature>.from(_replayCreatureQueue),
        pendingObjectives: List<FaMissionObjective>.from(_replayObjectiveQueue),
        currentStepPlayerWins: current.playerWins,
        missionProgress: MissionProgress.finished,
        playerWon: _questWin ?? false,
        playerLost: _questWin == null ? false : !_questWin!,
        stepToken: state.stepToken + 1,
      ));
      return;
    }

    final next = _plannedSteps[nextIndex];

    // Update queues to remove whatever becomes active next.
    _replayCreatureQueue.removeWhere((c) => c.id == next.creature.id);
    _replayObjectiveQueue.remove(next.objective);

    emit(state.copyWith(
      isLoading: false,
      isError: false,
      activeCreature: next.creature,
      activeObjective: next.objective,
      waitingCreatures: List<FaCreature>.from(_replayCreatureQueue),
      pendingObjectives: List<FaMissionObjective>.from(_replayObjectiveQueue),
      currentSuccessRate: next.successRate,
      playerCp: next.playerCp,
      objectiveCp: next.objectiveCp,
      currentStepPlayerWins: next.playerWins,
      missionProgress: MissionProgress.inProgress,
      stepToken: state.stepToken + 1,
    ));
  }
}
