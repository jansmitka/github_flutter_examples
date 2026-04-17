import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_blueprint.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/blueprint_repository.dart';
import 'package:fantarise/src/domain/repositories/creatures_repository.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/items_repository.dart';
import 'package:fantarise/src/domain/repositories/loadout_repository.dart';
import 'package:fantarise/src/domain/repositories/user_reporitory.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_event.dart';
part 'user_state.dart';
part 'user_bloc.freezed.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final _userRepository = getIt<UserRepository>();
  final _firebaseMessaging = getIt<FirebaseMessaging>();
  final _itemRepository = getIt<ItemsRepository>();
  final _creaturesRepository = getIt<CreaturesRepository>();
  final _loadoutRepository = getIt<LoadoutRepository>();
  final _blueprintRepository = getIt<BlueprintRepository>();
  final _configRepo = getIt<GameConfigRepository>();
  final clock = getIt<FAClock>();

  StreamSubscription<List<FaCreature>>? _creatureSub;
  StreamSubscription<List<FaItem>>? _itemSub;
  StreamSubscription<FAUser>? _userSub;
  StreamSubscription<FaLoadout>? _loadoutSub;
  StreamSubscription<List<FaBlueprint>>? _blueprintSub;
  Timer? _travelCleanupTimer;

  UserBloc() : super(const UserState()) {
    _travelCleanupTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (state.user != null) {
        add(const UserEvent.runUserTravelCleanup());
      }
    });

    on<_Init>((event, emit) {
      emit(state.copyWith(
        isLoading: false,
        isError: false,
        gameConfig: _configRepo.getConfig(),
      ));
    });

    on<_GetUserData>((event, emit) async {
      try {
        final config = await _configRepo.load();
        emit(state.copyWith(
          isLoading: true,
          isError: false,
          userInitialLoaded: false,
          itemsInitialLoaded: false,
          creaturesInitialLoaded: false,
          loadoutInitialLoaded: false,
          gameConfig: config,
        ));

        final userId = event.user.uid;

        // cancel old subs
        await _creatureSub?.cancel();
        await _itemSub?.cancel();
        await _userSub?.cancel();
        await _loadoutSub?.cancel();
        await _blueprintSub?.cancel();

        // FCM token
        final token = await _firebaseMessaging.getToken();
        if (token != null) {
          await _userRepository.updateUserFcmToken(userId, token);
        }

        // subscribe and forward updates as events
        _creatureSub = _creaturesRepository
            .getUserCreaturesStream(userId)
            .listen((creatures) => add(UserEvent.creaturesChanged(creatures)));

        _blueprintSub = _blueprintRepository.getBlueprintsStream(userId).listen(
            (blueprints) => add(UserEvent.blueprintsChanged(blueprints)));

        _itemSub = _itemRepository
            .getUserItemsStream(userId)
            .listen((items) => add(UserEvent.itemsChanged(items)));

        _userSub = _userRepository.getUserStream(userId).listen((user) {
          add(UserEvent.userChanged(user));
        });
      } catch (e) {
        debugPrint('UserBloc _GetUserData error: $e');
        emit(state.copyWith(isLoading: false, isError: true));
      }
    });

    on<_ItemsChanged>((event, emit) {
      emit(state.copyWith(
        rawItems: event.items,
        itemsInitialLoaded: true,
      ));
    });

    on<_BlueprintsChanged>((event, emit) {
      emit(state.copyWith(
        rawBlueprints: event.blueprints,
        itemsInitialLoaded: true,
      ));
    });

    on<_CreaturesChanged>((event, emit) {
      emit(state.copyWith(
        rawCreatures: event.creatures,
        creaturesInitialLoaded: true,
      ));
    });

    on<_RunUserTravelCleanup>((event, emit) async {
      final userId = state.user?.userId;
      if (userId == null) {
        return;
      }
      await _userRepository.cleanupArrivedTravelNodes(
        userId,
        state.user?.travel,
      );
    });

    on<_LoadoutChanged>((event, emit) {
      final traits = getAccountWideTraits(event.loadout, onlyUnique: true);
      emit(state.copyWith(
        activeLoadout: event.loadout,
        loadoutInitialLoaded: true,
        isLoading: false,
        activeAwTraits: event.loadout.isPresent ? traits : [],
      ));
    });

    on<_UserChanged>((event, emit) async {
      final restoreAt = event.user.dailyRestoreAt;
      final nowUtc = clock.nowUtc();
      if (restoreAt == null || nowUtc.isAfter(restoreAt)) {
        resolveDailyUpdate(event.user);
      }
      emit(state.copyWith(
        user: event.user,
        missingUserInfo: event.user.missingRequiredInfo(),
        userInitialLoaded: true,
        isLoading: false,
      ));

      // Handle loadout stream wiring
      final newLoadoutId = event.user.activeLoadoutId;
      final currentActiveId = state.activeLoadout?.id ?? '';

      if (newLoadoutId != currentActiveId && event.user.userId != null) {
        await _loadoutSub?.cancel();

        _loadoutSub = _loadoutRepository
            .getLoadoutStream(event.user.userId!, newLoadoutId)
            .listen((loadout) => add(UserEvent.loadoutChanged(loadout)));
      }
    });
  }

  Future<void> resolveDailyUpdate(FAUser user) async {
    final userId = user.userId;
    if (userId != null) {
      await _userRepository.updateDailyRestoreTime(userId);
      await _userRepository.resolveDailyRestores(user);
    }
  }

  @override
  Future<void> close() async {
    _travelCleanupTimer?.cancel();
    await _creatureSub?.cancel();
    await _itemSub?.cancel();
    await _userSub?.cancel();
    await _loadoutSub?.cancel();
    await _blueprintSub?.cancel();
    return super.close();
  }
}
