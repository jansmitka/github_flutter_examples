import 'package:fantarise/src/domain/models/fa_battle.dart';
import 'package:fantarise/src/domain/models/fa_blueprint.dart';
import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/views/auth_screens/presentation/auth_screens_wrapper.dart';
import 'package:fantarise/src/views/battle_result_screen/presentation/battle_result_screen.dart';

import 'package:fantarise/src/views/battle_screen/presentation/battle_screen.dart';
import 'package:fantarise/src/views/collection_screen/presentation/album_screen.dart';
import 'package:fantarise/src/views/crafting_screen/presentation/crafting_detail_screen.dart';
import 'package:fantarise/src/views/crafting_screen/presentation/crafting_screen.dart';
import 'package:fantarise/src/views/game_story_screen/presentation/game_story_screen.dart';
import 'package:fantarise/src/views/main_screen/presentation/main_screen.dart';
import 'package:fantarise/src/views/map_screen/presentation/map_sceen.dart';
import 'package:fantarise/src/views/open_chest_screen/presentation/open_chest_screen.dart';
import 'package:fantarise/src/views/open_egg_screen/presentation/open_egg_screen.dart';
import 'package:fantarise/src/views/progressive_battle_screen/presentation/progressive_battle_screen.dart';
import 'package:fantarise/src/views/pursache_coins_screen/presentation/pursache_coins_screen.dart';
import 'package:fantarise/src/views/missions_screen/presentation/mission_detail_screen.dart';
import 'package:fantarise/src/views/missions_screen/presentation/mission_result_screen.dart';
import 'package:fantarise/src/views/missions_screen/presentation/missions_screen.dart';
import 'package:fantarise/src/views/user_auth_wrapper/presentation/user_auth_wrapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'routes.dart';

Route<Widget> generateRoutes(RouteSettings settings) {
  debugPrint('RouteGenerated -> ${settings.name}');
  final args = settings.arguments as Map<dynamic, dynamic>;
  Widget view;
  switch (settings.name) {
    case Routes.mainScreen:
      view = MainScreen(
        user: args['user'] as User,
      );
      break;
    case Routes.userAuthWrapper:
      view = UserAuthWrapper();
      break;
    case Routes.gameStoryScreen:
      view = const GameStoryScreen();
      break;
    case Routes.authScreensWrapper:
      view = const AuthScreensWrapper();
      break;
    case Routes.pursacheCoinsScreen:
      view = PursacheCoinsScreen(
        userId: args['userId'] as String,
      );
      break;
    case Routes.progressiveBattleScreen:
      view = ProgressiveBattleScreen(
        userId: args['userId'] as String,
        loadout: args['loadout'] as FaLoadout,
      );
      break;
    case Routes.mapScreen:
      view = MapScreen(
        user: args['user'] as FAUser,
        loadout: args['loadout'] as FaLoadout,
        inventory: args['inventory'] as List<FaItem>,
      );
      break;
    case Routes.craftingScreen:
      view = CraftingScreen(
        userId: args['userId'] as String,
        activeTraits: args['activeTraits'] as List<CreatureTrait>,
      );
    case Routes.craftingDetailScreen:
      view = CraftingDetailScreen(
        blueprint: args['blueprint'] as FaBlueprint,
      );
    case Routes.battleScreen:
      view = BattleScreen(
        playerCreatures: args['playerCreatures'] as List<FaCreature>,
        battleConfig: args['battleConfig'] as FaBattle,
        enviromentEffects: args['enviromentEffects'] as List<BattleEffect>?,
      );
      break;
    case Routes.battleResultScreen:
      view = BattleResultScreen(
        returnToRoute: args['returnToRoute'] as String,
        user: args['user'] as FAUser,
        isVictorious: args['isVictorious'] as bool,
        playerCreatures: args['playerCreatures'] as List<FaCreature>,
        rewardItems: args['rewardItems'] as List<FaItem>,
        rewardCreatures: args['rewardCreatures'] as List<FaCreature>,
        rewardBaseExp: args['rewardBaseExp'] as int,
        stamina: args['stamina'] as double?,
        rewardEmberstone: args['rewardEmberstone'] as int?,
      );
      break;
    case Routes.missionsScreen:
      view = MissionsScreen(
        user: args['user'] as FAUser,
      );
      break;
    case Routes.missionDetailScreen:
      view = MissionDetailScreen(
        user: args['user'] as FAUser,
        mission: args['mission'] as FaMission,
      );
      break;
    case Routes.missionResultScreen:
      view = MissionResultScreen(
        user: args['user'] as FAUser,
        mission: args['mission'] as FaMission,
      );
      break;
    case Routes.openChestScreem:
      view = OpenChestScreen(
        userId: args['userId'] as String,
        chest: args['chest'] as FaItem,
        activeTraits: args['activeTraits'] as List<CreatureTrait>,
      );
      break;
    case Routes.openEggScreen:
      view = OpenEggScreen(
        userId: args['userId'] as String,
        egg: args['egg'] as FaItem,
        activeTraits: args['activeTraits'] as List<CreatureTrait>,
        eggId: args['eggId'] as String,
      );
      break;
    case Routes.albumScreen:
      view = CreatureAlbumScreen(
        playerCreatures: args['playerCreatures'] as List<FaCreature>,
        gameConfig: args['gameConfig'] as FaGameConfig,
      );
      break;

    default:
      view = Scaffold(
        body: Center(
          child: Text('No path for ${settings.name}'),
        ),
      );
  }

  return MaterialPageRoute(
    settings: settings,
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(),
      child: view,
    ),
  );
}
