import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fantarise/src/domain/repositories/battle_repository.dart';
import 'package:fantarise/src/domain/repositories/blueprint_repository.dart';
import 'package:fantarise/src/domain/repositories/creatures_repository.dart';
import 'package:fantarise/src/domain/repositories/eggs_repository.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/items_repository.dart';
import 'package:fantarise/src/domain/repositories/loadout_repository.dart';
import 'package:fantarise/src/domain/repositories/missions_repository.dart';
import 'package:fantarise/src/domain/repositories/quest_repository.dart';
import 'package:fantarise/src/domain/repositories/storage_repository.dart';
import 'package:fantarise/src/domain/repositories/user_auth_repository.dart';
import 'package:fantarise/src/domain/repositories/user_reporitory.dart';
import 'package:fantarise/src/game_engine/game_config_bloc/game_config_bloc.dart';
import 'package:fantarise/src/services/analytics/analytics_service.dart';
import 'package:fantarise/src/services/dialogs/bloc/dialogs_bloc.dart';
import 'package:fantarise/src/services/game_dialogs/bloc/game_dialogs_bloc.dart';
import 'package:fantarise/src/services/notifications/bloc/remote_notifications_bloc.dart';
import 'package:fantarise/src/services/snackbar/bloc/snackbar_bloc.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/views/battle_result_screen/application/bloc/battle_result_bloc.dart';
import 'package:fantarise/src/views/battle_screen/application/bloc/battle_bloc.dart';
import 'package:fantarise/src/views/bottom_sheets/select_loadout_bs/bloc/select_loadout_bloc.dart';
import 'package:fantarise/src/views/collection_screen/application/bloc/collection_bloc.dart';
import 'package:fantarise/src/views/crafting_screen/application/bloc/crafting_bloc.dart';
import 'package:fantarise/src/views/game_story_screen/application/bloc/game_story_bloc.dart';
import 'package:fantarise/src/views/home_screen/application/blocs/home_bloc.dart';
import 'package:fantarise/src/views/inventory_screen/application/bloc/inventory_bloc.dart';
import 'package:fantarise/src/views/loadout_screen/application/bloc/loadout_bloc.dart';
import 'package:fantarise/src/views/map_screen/application/bloc/map_bloc.dart';
import 'package:fantarise/src/views/missions_screen/application/bloc/mission_detail_bloc.dart';
import 'package:fantarise/src/views/missions_screen/application/bloc/mission_result_bloc.dart';
import 'package:fantarise/src/views/missions_screen/application/bloc/missions_bloc.dart';
import 'package:fantarise/src/views/open_chest_screen/application/bloc/open_chest_bloc.dart';
import 'package:fantarise/src/views/open_egg_screen/application/bloc/open_egg_bloc.dart';
import 'package:fantarise/src/views/profile_screen/bloc/profile_bloc.dart';
import 'package:fantarise/src/views/auth_screens/blocs/auth_bloc.dart';
import 'package:fantarise/src/views/main_screen/blocs/main_bloc.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:fantarise/src/views/progressive_battle_screen/application/bloc/proggresive_battle_bloc.dart';
import 'package:fantarise/src/views/pursache_coins_screen/application/bloc/pursache_coins_bloc.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/bloc/trait_extraction_bloc.dart';
import 'package:fantarise/src/views/user_auth_wrapper/application/bloc/user_auth_bloc.dart';
import 'package:fantarise/src/views/user_required_info/bloc/required_user_info_bloc.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future configureGetIt() async {
  getIt.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  getIt.registerSingleton<FirebaseFirestore>(FirebaseFirestore.instance);
  getIt.registerSingleton<FirebaseMessaging>(FirebaseMessaging.instance);
  getIt.registerSingleton<FirebaseStorage>(FirebaseStorage.instance);
  getIt.registerLazySingleton<FirebaseAnalytics>(
      () => FirebaseAnalytics.instance);
  getIt
      .registerLazySingleton<AnalyticsService>(() => AnalyticsService(getIt()));

  getIt.registerLazySingleton<GameConfigRepository>(
      () => GameConfigRepository());
  getIt.registerLazySingleton<GameConfigBloc>(
      () => GameConfigBloc(getIt<GameConfigRepository>()));

  getIt
      .registerFactory<UserAuthBloc>(() => UserAuthBloc(getIt<FirebaseAuth>()));

  getIt.registerFactory<AuthBloc>(() => AuthBloc());
  getIt.registerLazySingleton<RemoteNotificationsBloc>(
      () => RemoteNotificationsBloc());
  getIt.registerLazySingleton<NavigationService>(() => NavigationService());
  // getIt.registerLazySingleton<DeeplinkResolver>(() => DeeplinkResolver());
  getIt.registerLazySingleton<SnackbarBloc>(() => SnackbarBloc());
  getIt.registerLazySingleton<DialogsBloc>(() => DialogsBloc());
  getIt.registerLazySingleton<GameDialogsBloc>(() => GameDialogsBloc());
  getIt.registerLazySingleton<RequiredUserInfoBloc>(
      () => RequiredUserInfoBloc());

  getIt.registerLazySingleton<MainBloc>(() => MainBloc());
  getIt.registerLazySingleton<UserBloc>(() => UserBloc());
  getIt.registerLazySingleton<HomeBloc>(() => HomeBloc());
  getIt.registerLazySingleton<OpenChestBloc>(() => OpenChestBloc());
  getIt.registerLazySingleton<OpenEggBloc>(() => OpenEggBloc());
  getIt.registerLazySingleton<InventoryBloc>(() => InventoryBloc());
  getIt.registerLazySingleton<ProfileBloc>(() => ProfileBloc());
  getIt.registerLazySingleton<CollectionBloc>(() => CollectionBloc());
  getIt.registerLazySingleton<LoadoutBloc>(() => LoadoutBloc());
  getIt.registerLazySingleton<MissionsBloc>(() => MissionsBloc());
  getIt.registerLazySingleton<MissionDetailBloc>(() => MissionDetailBloc());
  getIt.registerLazySingleton<MissionResultBloc>(() => MissionResultBloc());
  getIt.registerLazySingleton<SelectLoadoutBloc>(() => SelectLoadoutBloc());
  getIt.registerLazySingleton<BattleBloc>(() => BattleBloc());
  getIt.registerLazySingleton<BattleResultBloc>(() => BattleResultBloc());
  getIt.registerLazySingleton<CraftingBloc>(() => CraftingBloc());
  getIt.registerLazySingleton<MapBloc>(() => MapBloc());
  getIt.registerLazySingleton<TraitExtractionBloc>(() => TraitExtractionBloc());
  getIt.registerLazySingleton<GameStoryBloc>(() => GameStoryBloc());
  getIt.registerLazySingleton<ProggresiveBattleBloc>(
      () => ProggresiveBattleBloc());
  getIt.registerLazySingleton<PursacheCoinsBloc>(() => PursacheCoinsBloc());

  //Repositories
  getIt.registerLazySingleton<UserAuthRepository>(() => UserAuthRepository());
  getIt.registerLazySingleton<UserRepository>(() => UserRepository());
  getIt.registerLazySingleton<ItemsRepository>(() => ItemsRepository());
  getIt.registerLazySingleton<EggsRepository>(() => EggsRepository());
  getIt.registerLazySingleton<CreaturesRepository>(() => CreaturesRepository());
  getIt.registerLazySingleton<LoadoutRepository>(() => LoadoutRepository());
  getIt.registerLazySingleton<BattleRepository>(() => BattleRepository());
  getIt.registerLazySingleton<QuestsRepository>(() => QuestsRepository());
  getIt.registerLazySingleton<MissionsRepository>(() => MissionsRepository());
  getIt.registerLazySingleton<BlueprintRepository>(() => BlueprintRepository());
  getIt.registerLazySingleton<FirebaseStorageRepository>(
      () => FirebaseStorageRepository());

  final clock = FAClock();
  await clock.init();
  getIt.registerSingleton<FAClock>(clock);
}
