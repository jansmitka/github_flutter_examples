import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/missions_repository.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'missions_event.dart';
part 'missions_state.dart';
part 'missions_bloc.freezed.dart';

class MissionsBloc extends Bloc<MissionsEvent, MissionsState> {
  final _configRepo = getIt<GameConfigRepository>();
  final _missionRepo = getIt<MissionsRepository>();
  StreamSubscription<List<FaMission>>? _missionsSub;

  MissionsBloc() : super(const MissionsState()) {
    on<_Init>(_onInit);
    on<_MissionsChanged>(_onMissionsChanged);
  }

  Future<void> _onInit(_Init event, Emitter<MissionsState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
      user: event.user,
      gameConfig: _configRepo.getConfig(),
    ));

    await _missionsSub?.cancel();

    _missionsSub = _missionRepo
        .getMissionsStream(event.user.userId!)
        .listen((missions) => add(MissionsEvent.missionsChanged(missions)));

    emit(state.copyWith(
      isLoading: false,
      isError: false,
    ));
  }

  Future<void> _onMissionsChanged(
      _MissionsChanged event, Emitter<MissionsState> emit) async {
    final sortedMissions = List<FaMission>.of(event.missions)
      ..sort((a, b) {
        final aDate = a.validUntil;
        final bDate = b.validUntil;
        if (aDate == null && bDate == null) return 0;
        if (aDate == null) return 1;
        if (bDate == null) return -1;
        return aDate.compareTo(bDate);
      });
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      playersMissions: sortedMissions,
    ));
  }

  @override
  Future<void> close() async {
    await _missionsSub?.cancel();
    return super.close();
  }
}
