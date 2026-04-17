import 'dart:math' as math;

import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/game_engine/battle/test/battle_engine_test_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/battle_screen_expansion_controller.dart';
import 'package:fantarise/src/widgetbook/containers/creature_container.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum LoadoutContainerSide {
  player,
  enemy;

  bool get isPlayer => this == LoadoutContainerSide.player;

  Alignment get animationAlignment =>
      isPlayer ? Alignment.bottomCenter : Alignment.topCenter;

  double get axisAlignment => isPlayer ? 1 : -1;

  Color get accentColor =>
      isPlayer ? FAColors.primaryColor : FAColors.secondaryColor;

  String get panelId => isPlayer
      ? BattleScreenPanelIds.playerLoadout
      : BattleScreenPanelIds.enemyLoadout;
}

class BattleLoadoutContainer extends StatefulWidget {
  final LoadoutContainerSide side;
  final BattleScreenExpansionController expansionController;

  const BattleLoadoutContainer({
    super.key,
    required this.side,
    required this.expansionController,
  });

  @override
  State<BattleLoadoutContainer> createState() => _BattleLoadoutContainerState();
}

class _BattleLoadoutContainerState extends State<BattleLoadoutContainer> {
  bool _isExpanded = false;

  String get _panelId => widget.side.panelId;

  bool _isPreBattle(BattleEngineTestState state) {
    return state.battleState?.tick == 0 && !state.battleEnded;
  }

  @override
  void initState() {
    super.initState();
    widget.expansionController.registerPanel(
      id: _panelId,
      collapse: _collapseFromOutside,
    );
  }

  @override
  void didUpdateWidget(covariant BattleLoadoutContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.expansionController == widget.expansionController &&
        oldWidget.side == widget.side) {
      return;
    }

    oldWidget.expansionController.unregisterPanel(oldWidget.side.panelId);
    widget.expansionController.registerPanel(
      id: _panelId,
      collapse: _collapseFromOutside,
    );
    widget.expansionController.setExpanded(_panelId, _isExpanded);
  }

  @override
  void dispose() {
    widget.expansionController.unregisterPanel(_panelId);
    super.dispose();
  }

  void _setExpanded(bool value) {
    if (_isExpanded == value) {
      return;
    }
    setState(() {
      _isExpanded = value;
    });
    widget.expansionController.setExpanded(_panelId, value);
  }

  void _cancelSwapSelectionIfNeeded() {
    if (!widget.side.isPlayer) {
      return;
    }
    final bloc = context.read<BattleEngineTestBloc>();
    if (bloc.state.isSelectingSwapTarget) {
      bloc.add(const BattleEngineTestEvent.swapSelectionCancelled());
    }
  }

  void _collapseFromOutside() {
    _cancelSwapSelectionIfNeeded();
    _setExpanded(false);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BattleEngineTestBloc, BattleEngineTestState>(
      listenWhen: (previous, current) =>
          widget.side.isPlayer &&
          previous.isSelectingSwapTarget != current.isSelectingSwapTarget,
      listener: (context, state) {
        if (state.isSelectingSwapTarget) {
          _setExpanded(true);
        } else {
          _setExpanded(false);
        }
      },
      child: BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
        builder: (context, state) {
          if (!state.initialized || state.battleState == null) {
            return const SizedBox.shrink();
          }

          final battleState = state.battleState!;
          final creatures = widget.side.isPlayer
              ? battleState.player.loadout
              : battleState.enemy.loadout;
          final activeCreatureId = widget.side.isPlayer
              ? battleState.player.active?.id
              : battleState.enemy.active?.id;
          final canChooseSwap =
              widget.side.isPlayer && state.isSelectingSwapTarget;
          final isExpanded = _isExpanded || _isPreBattle(state);

          if (creatures.isEmpty) {
            return const SizedBox.shrink();
          }

          return AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeInOutCubic,
            alignment: widget.side.animationAlignment,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              layoutBuilder: (currentChild, previousChildren) {
                return Stack(
                  alignment: widget.side.animationAlignment,
                  children: [
                    ...previousChildren,
                    if (currentChild != null) currentChild,
                  ],
                );
              },
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SizeTransition(
                    sizeFactor: animation,
                    axisAlignment: widget.side.axisAlignment,
                    child: child,
                  ),
                );
              },
              child: isExpanded
                  ? ExpandedLoadoutContainer(
                      key: ValueKey('expanded-${widget.side.name}'),
                      creatures: creatures,
                      side: widget.side,
                      activeCreatureId: activeCreatureId,
                      canChooseSwap: canChooseSwap,
                      onCreatureTap: widget.side.isPlayer
                          ? (index) {
                              final creature = creatures[index];
                              final canTapCreature =
                                  canChooseSwap && creature.currentStamina > 0;
                              if (!canTapCreature) {
                                return;
                              }
                              context
                                  .read<BattleEngineTestBloc>()
                                  .add(BattleEngineTestEvent.playerSwap(index));
                            }
                          : null,
                    )
                  : GestureDetector(
                      key: ValueKey('collapsed-${widget.side.name}'),
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _setExpanded(true),
                      child: CollapsedLoadoutContainer(
                        creatures: creatures,
                        accentColor: widget.side.accentColor,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}

class PlayerLoadoutContainer extends StatelessWidget {
  final BattleScreenExpansionController expansionController;

  const PlayerLoadoutContainer({
    super.key,
    required this.expansionController,
  });

  @override
  Widget build(BuildContext context) {
    return BattleLoadoutContainer(
      side: LoadoutContainerSide.player,
      expansionController: expansionController,
    );
  }
}

class CollapsedLoadoutContainer extends StatelessWidget {
  final List<FaCreature> creatures;
  final Color accentColor;

  const CollapsedLoadoutContainer({
    super.key,
    required this.creatures,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: accentColor.withValues(alpha: 0.16),
          border: Border.all(
            color: accentColor.withValues(alpha: 0.35),
          ),
          boxShadow: [
            BoxShadow(
              color: accentColor.withValues(alpha: 0.12),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: creatures.map((creature) {
            return FAPadding.xxSmallHorizontal(
              child: CreatureContainer(
                creature: creature,
                size: 18,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class ExpandedLoadoutContainer extends StatelessWidget {
  final List<FaCreature> creatures;
  final LoadoutContainerSide side;
  final String? activeCreatureId;
  final bool canChooseSwap;
  final ValueChanged<int>? onCreatureTap;

  const ExpandedLoadoutContainer({
    super.key,
    required this.creatures,
    required this.side,
    required this.activeCreatureId,
    required this.canChooseSwap,
    this.onCreatureTap,
  });

  @override
  Widget build(BuildContext context) {
    final maxWidth = math.min(MediaQuery.sizeOf(context).width * 0.9, 420.0);
    final accentColor = side.accentColor;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: canChooseSwap
                  ? accentColor
                  : accentColor.withValues(alpha: 0.45),
              width: canChooseSwap ? 2 : 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: accentColor.withValues(alpha: 0.18),
                blurRadius: 28,
                spreadRadius: 1,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            children: [
              if (canChooseSwap)
                Column(
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      Loc.of(context).battleSwapTitle,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontStyle: FontStyle.italic,
                            color: FAColors.primaryColor,
                          ),
                    ),
                  ],
                ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List<Widget>.generate(
                    creatures.length,
                    (index) {
                      return FAPadding.xSmallHorizontal(
                        child: CreatureContainer(
                          creature: creatures[index],
                          size: 55,
                          onTap: onCreatureTap == null
                              ? null
                              : () => onCreatureTap!(index),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
