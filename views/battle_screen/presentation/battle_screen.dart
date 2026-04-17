import 'package:fantarise/src/domain/models/fa_battle.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/game_engine/battle/test/battle_engine_test_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/active_creatures_container.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/battle_logs_container.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/battle_middle_active_container.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/battle_power_container.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/battle_screen_expansion_controller.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/player_actions_container.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/battle_loadout_container.dart';
import 'package:fantarise/src/widgetbook/buttons/back_button.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BattleScreen extends StatefulWidget {
  final List<FaCreature> playerCreatures;
  final FaBattle battleConfig;
  final List<BattleEffect>? enviromentEffects;

  const BattleScreen({
    super.key,
    required this.playerCreatures,
    required this.battleConfig,
    this.enviromentEffects,
  });

  @override
  State<BattleScreen> createState() => _BattleScreenState();
}

class _BattleScreenState extends State<BattleScreen> {
  late final BattleScreenExpansionController _expansionController;

  @override
  void initState() {
    super.initState();
    _expansionController = BattleScreenExpansionController();
  }

  @override
  void dispose() {
    _expansionController.dispose();
    super.dispose();
  }

  void _collapseExpandedPanels() {
    _expansionController.dismissAll();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BattleEngineTestBloc()
        ..add(
          BattleEngineTestEvent.started(
            widget.playerCreatures,
            widget.battleConfig,
            widget.enviromentEffects,
          ),
        ),
      child: Scaffold(
        floatingActionButton: const FABackButton(
          isLight: false,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
        body: SafeArea(
          child: BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
            builder: (context, state) {
              final isPreBattle =
                  state.battleState?.tick == 0 && !state.battleEnded;

              return AnimatedBuilder(
                animation: _expansionController,
                builder: (context, _) {
                  final enemyLoadoutExpanded = isPreBattle ||
                      _expansionController
                          .isExpanded(BattleScreenPanelIds.enemyLoadout);
                  final battleLogsExpanded = _expansionController
                      .isExpanded(BattleScreenPanelIds.battleLogs);
                  final playerLoadoutExpanded = isPreBattle ||
                      _expansionController
                          .isExpanded(BattleScreenPanelIds.playerLoadout);

                  //ENEMY LOADOUT
                  final enemyLoadout = Positioned(
                    key: const ValueKey(BattleScreenPanelIds.enemyLoadout),
                    left: 0,
                    right: 0,
                    top: 0,
                    child: BattleLoadoutContainer(
                      side: LoadoutContainerSide.enemy,
                      expansionController: _expansionController,
                    ),
                  );

                  //BATTLE LOGS CONTAINER
                  final battleLogs = Align(
                    key: const ValueKey(BattleScreenPanelIds.battleLogs),
                    alignment: Alignment.centerRight,
                    child: BattleLogsContainer(
                      expansionController: _expansionController,
                    ),
                  );

                  //PLAYER LOADOUT
                  final playerLoadout = Positioned(
                    key: const ValueKey(BattleScreenPanelIds.playerLoadout),
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: BattleLoadoutContainer(
                      side: LoadoutContainerSide.player,
                      expansionController: _expansionController,
                    ),
                  );

                  return FAPadding.smallHorizontal(
                    child: Stack(
                      children: [
                        if (!enemyLoadoutExpanded) enemyLoadout,

                        //ACTIVE CREATURES
                        const Positioned(
                          left: 0,
                          right: 0,
                          top: 45,
                          child: Column(
                            children: [
                              ActiveCreaturesContainer(),
                            ],
                          ),
                        ),
                        // BattleMiddleActiveContainer(),
                        if (!battleLogsExpanded) battleLogs,

                        //BATTLE POWER SIDE
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: BattlePowerContainer(),
                        ),

                        //CENTER START BUTTON AREA
                        if (state.battleState?.tick == 0 && !state.battleEnded)
                          Center(
                            child: PrimaryTextButton(
                              label: Loc.of(context).battleStartBattle,
                              isExpanded: false,
                              onTap: () => context
                                  .read<BattleEngineTestBloc>()
                                  .add(const BattleEngineTestEvent
                                      .startBattle()),
                            ),
                          ),

                        const Positioned(
                          left: 0,
                          right: 0,
                          bottom: 50,
                          child: PlayerActionsContainer(),
                        ),

                        if (!playerLoadoutExpanded) playerLoadout,

                        if (_expansionController.hasExpandedPanels &&
                            !isPreBattle)
                          Positioned.fill(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: _collapseExpandedPanels,
                            ),
                          ),
                        if (enemyLoadoutExpanded) enemyLoadout,
                        if (battleLogsExpanded) battleLogs,
                        if (playerLoadoutExpanded) playerLoadout,
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
