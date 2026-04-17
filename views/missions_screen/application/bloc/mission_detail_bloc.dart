import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/missions_repository.dart';
import 'package:fantarise/src/domain/repositories/user_reporitory.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'mission_detail_event.dart';
part 'mission_detail_state.dart';
part 'mission_detail_bloc.freezed.dart';

class MissionDetailBloc extends Bloc<MissionDetailEvent, MissionDetailState> {
  final _missionRepo = getIt<MissionsRepository>();
  final _userRepo = getIt<UserRepository>();
  StreamSubscription<FaMission>? _missionSub;
  StreamSubscription<FAUser>? _userSub;
  MissionDetailBloc() : super(const MissionDetailState()) {
    on<_Init>(_onInit);
    on<_MissionsChanged>(_onMissionsChanged);
    on<_StartMission>(_onStartMission);
    on<_UserChanged>(_onUserChanged);
  }

  Future<void> _onInit(_Init event, Emitter<MissionDetailState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
      user: event.user,
      mission: event.mission,
    ));

    await _missionSub?.cancel();
    await _userSub?.cancel();

    _missionSub = _missionRepo
        .getMissionStream(event.user.userId!, event.mission.id)
        .listen((mission) => add(MissionDetailEvent.missionsChanged(mission)));
    _userSub = _userRepo
        .getUserStream(event.user.userId!)
        .listen((user) => add(MissionDetailEvent.userChanged(user)));

    emit(state.copyWith(
      isLoading: false,
      isError: false,
    ));
  }

  Future<void> _onMissionsChanged(
      _MissionsChanged event, Emitter<MissionDetailState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      mission: event.mission,
    ));
  }

  Future<void> _onUserChanged(
      _UserChanged event, Emitter<MissionDetailState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      user: event.user,
    ));
  }

  Future<void> _onStartMission(
      _StartMission event, Emitter<MissionDetailState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    final userId = state.user?.userId;
    if (userId == null) {
      emit(state.copyWith(
        isLoading: false,
        isError: true,
      ));
      return;
    }

    final questTimeTraits = getActiveTraitType(
      event.loadout.activeAwTraits,
      type: TraitStat.questTime,
      scope: TraitScope.account,
    );

    final questTimeModifier = getCombinedEffectValueOfTraits(
      questTimeTraits,
      type: TraitStat.questTime,
    );

    final adjustedSeconds =
        (event.mission.secondsToComplete * (1 + questTimeModifier)).round();

    final secondsToComplete =
        adjustedSeconds > 0 ? adjustedSeconds : 1; // prevent zero/negative

    final finishesAt =
        getIt<FAClock>().nowUtc().add(Duration(seconds: secondsToComplete));

    final result = await _missionRepo.startMission(
      userId,
      event.mission,
      finishesAt,
      event.loadout.id,
    );

    emit(state.copyWith(
      isLoading: false,
      isError: result.isError,
    ));
  }

  @override
  Future<void> close() async {
    await _missionSub?.cancel();
    return super.close();
  }
}
