import 'package:fantarise/src/game_engine/game_config_bloc/game_config_bloc.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/game_story_screen/application/bloc/game_story_bloc.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/inventory_screen.dart';
import 'package:fantarise/src/views/collection_screen/presentation/collection_screen.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/loadout_screen.dart';
import 'package:fantarise/src/views/market_screen/market_screen.dart';
import 'package:fantarise/src/views/profile_screen/presentation/account_screen.dart';
import 'package:fantarise/src/views/home_screen/presentation/home_screen.dart';
import 'package:fantarise/src/views/main_screen/blocs/main_bloc.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:fantarise/src/views/main_screen/presentation/containers/navigation_bar.dart';
import 'package:fantarise/src/views/user_required_info/presentation/user_required_info.dart';
import 'package:fantarise/src/widgetbook/containers/error_screen.dart';
import 'package:fantarise/src/widgetbook/containers/loading_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreen extends StatefulWidget {
  final User user;
  const MainScreen({
    super.key,
    required this.user,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  Widget getScreen(MainState state) {
    switch (state.screenState) {
      case ScreenState.home:
        return const HomeScreen();
      case ScreenState.loadout:
        return const LoadoutScreen();
      case ScreenState.collection:
        return const CollectionScreen();
      case ScreenState.inventory:
        return const InvetoryScreen();
      case ScreenState.market:
        return const MarketScreen();
      case ScreenState.profile:
        return const AccountScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: getIt<MainBloc>(),
        ),
        BlocProvider.value(
          value: getIt<UserBloc>()..add(UserEvent.getUserData(widget.user)),
        ),
      ],
      child: BlocBuilder<GameConfigBloc, GameConfigState>(
        builder: (context, configState) {
          if (configState.isLoading ||
              configState.screenState == GameConfigScreenState.loading) {
            return FALoadingScreen(
              stateMessage: Loc.of(context).loadingMessageGameConfig,
            );
          }
          if (configState.screenState == GameConfigScreenState.empty ||
              configState.screenState == GameConfigScreenState.error) {
            return FAErrorScreen(
              title: Loc.of(context).errorConfigurationTitle,
              message: Loc.of(context).errorConfigurationMessage,
              buttonLabel: Loc.of(context).errorConfigurationBtnLabel,
              onTap: () => context
                  .read<GameConfigBloc>()
                  .add(const GameConfigEvent.load()),
            );
          }

          return BlocBuilder<UserBloc, UserState>(
            builder: (context, state) {
              if (state.isLoading) {
                return FALoadingScreen(
                  stateMessage: Loc.of(context).loadingMessageMainUser,
                );
              }
              if (state.isError || state.user == null) {
                return FAErrorScreen(
                  title: Loc.of(context).errorMainUserTitle,
                  message: Loc.of(context).errorMainUserMessage,
                  buttonLabel: Loc.of(context).errorMainUserBtnLabel,
                  onTap: () => getIt<FirebaseAuth>().signOut(),
                );
              }
              if (state.missingUserInfo) {
                return UserRequiredInfoScreen(
                  user: state.user,
                );
              }
              if (!state.isLoading &&
                  state.user != null &&
                  !state.missingUserInfo) {
                // HERE ARE THE NEW PLAYER DIALOGS AND STORY
                context.read<GameStoryBloc>().add(
                      const GameStoryEvent.playStoryDialog('game_intro'),
                    );
              }

              if (!state.isLoading &&
                  state.user != null &&
                  !state.missingUserInfo) {
                return BlocBuilder<MainBloc, MainState>(
                    builder: (context, state) {
                  return Stack(
                    children: [
                      if (state.screenBgImage != null)
                        Positioned.fill(
                          child: Image.asset(
                            state.screenBgImage!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      Scaffold(
                        backgroundColor: state.screenBgImage != null
                            ? Colors.transparent
                            : FAColors.generalBg,
                        body: getScreen(state),
                        bottomNavigationBar: NavBar(
                          state: state,
                        ),
                      ),
                    ],
                  );
                });
              }

              return Container();
            },
          );
        },
      ),
    );
  }
}
