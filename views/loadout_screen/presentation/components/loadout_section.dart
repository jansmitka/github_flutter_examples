import 'package:collection/collection.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/loadout_screen/application/bloc/loadout_bloc.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/components/loadout_stats_section.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/widgets/creature_accesories_container.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/widgets/creature_stats_container.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/widgets/loadout_slot.dart';
import 'package:fantarise/src/widgetbook/animations/clock_countdown.dart';
import 'package:fantarise/src/widgetbook/loadings/circular_loading_overlay.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoadoutSection extends StatefulWidget {
  const LoadoutSection({super.key});

  @override
  State<LoadoutSection> createState() => _LoadoutSectionState();
}

class _LoadoutSectionState extends State<LoadoutSection>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return FAPadding.normalVertical(
      child: BlocBuilder<LoadoutBloc, LoadoutState>(
        builder: (context, state) {
          if (state.loadout == null) {
            return const CircularLoadingOverlay();
          }

          const spacing = 12.0;
          const crossAxisCount = 5;
          final showStats = state.loadout!.creatures.isNotEmpty;

          return LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              const padding = EdgeInsets.all(spacing);

              final loadoutGridHeight = computeGridHeight(
                itemCount: 5,
                crossAxisCount: crossAxisCount,
                spacing: spacing,
                padding: padding,
                aspectRatio: 1.0,
                width: width,
              );

              final statsGridHeight = computeGridHeight(
                itemCount: 5,
                crossAxisCount: crossAxisCount,
                spacing: spacing,
                padding: padding,
                aspectRatio: 0.48,
                width: width,
              );

              final headerGridHeight = computeGridHeight(
                itemCount: 5,
                crossAxisCount: crossAxisCount,
                spacing: spacing,
                padding: padding,
                aspectRatio: 2, // square-ish little boxes
                width: width,
              );

              final totalHeight =
                  loadoutGridHeight + statsGridHeight + headerGridHeight;

              final clockNow = getIt<FAClock>().nowUtc();

              return Column(
                children: [
                  const LoadoutStatsSection(),
                  Stack(
                    children: [
                      Column(
                        children: [
                          /// -------- HEADER GRID --------
                          AnimatedSize(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            alignment: Alignment
                                .bottomCenter, // grow/shrink from bottom
                            child: showStats
                                ? SizedBox(
                                    height: headerGridHeight,
                                    width: double.infinity,
                                    child: GridView.builder(
                                      padding: padding,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: crossAxisCount,
                                        mainAxisSpacing: spacing,
                                        crossAxisSpacing: spacing,
                                        childAspectRatio: 2,
                                      ),
                                      itemCount: 5,
                                      itemBuilder: (context, index) {
                                        final creature = state
                                            .loadout!.creatures
                                            .firstWhereOrNull(
                                                (c) => c.slotIndex == index);

                                        final equipBuff = creature
                                            ?.battleEffects
                                            ?.firstWhereOrNull(
                                          (effect) =>
                                              effect.effectOrigin ==
                                              EffectOrigin.equipment,
                                        );

                                        final potionBuff = creature
                                            ?.battleEffects
                                            ?.firstWhereOrNull(
                                          (effect) =>
                                              effect.effectOrigin ==
                                              EffectOrigin.potion,
                                        );

                                        return AnimatedSwitcher(
                                          duration:
                                              const Duration(milliseconds: 220),
                                          transitionBuilder: (child, anim) =>
                                              SlideTransition(
                                            position: Tween<Offset>(
                                              // appear from *bottom* (reverse of stats grid)
                                              begin: const Offset(0, 0.25),
                                              end: Offset.zero,
                                            ).animate(CurvedAnimation(
                                              parent: anim,
                                              curve: Curves.easeOut,
                                            )),
                                            child: FadeTransition(
                                              opacity: anim,
                                              child: child,
                                            ),
                                          ),
                                          child: creature == null
                                              ? const SizedBox.shrink(
                                                  key: ValueKey('empty'),
                                                )
                                              : CreatureAccesoriesContainer(
                                                  key: ValueKey(
                                                    'header_$index-${creature.id}',
                                                  ),
                                                  potionImage:
                                                      potionBuff?.image,
                                                  equipmentImage:
                                                      equipBuff?.image,
                                                ),
                                        );
                                      },
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),

                          /// ------------------ LOADOUT GRID ------------------
                          SizedBox(
                            height: loadoutGridHeight,
                            width: double.infinity,
                            child: GridView.builder(
                              padding: padding,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                mainAxisSpacing: spacing,
                                crossAxisSpacing: spacing,
                                childAspectRatio: 1.0,
                              ),
                              itemCount: 5,
                              itemBuilder: (context, index) {
                                final FaCreature? creature = state
                                    .loadout!.creatures
                                    .firstWhereOrNull((creature) =>
                                        creature.slotIndex == index);

                                return LoadoutSlot(
                                  key: ValueKey(
                                      'slot_$index-${creature?.id ?? "empty"}'),
                                  slotIndex: index,
                                  isLoading: state.isLoading,
                                  creature: creature,
                                  onDrop: (targetSlot, creature,
                                      {int? fromSlotIndex}) {
                                    if (fromSlotIndex == null) {
                                      context.read<LoadoutBloc>().add(
                                            LoadoutEvent
                                                .setCreatureToSlotFromInventory(
                                                    creature, targetSlot),
                                          );
                                    } else {
                                      context.read<LoadoutBloc>().add(
                                            LoadoutEvent.setCreatureToSlotMove(
                                                creature,
                                                targetSlot,
                                                fromSlotIndex),
                                          );
                                    }
                                  },
                                  onRemove: (slotIndex, creature) {
                                    context.read<LoadoutBloc>().add(
                                          LoadoutEvent.removeCreatureFromSlot(
                                              creature, slotIndex),
                                        );
                                  },
                                );
                              },
                            ),
                          ),

                          /// ------------------ STATS GRID ------------------
                          AnimatedSize(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            alignment: Alignment.topCenter,
                            child: showStats
                                ? SizedBox(
                                    height: statsGridHeight,
                                    width: double.infinity,
                                    child: GridView.builder(
                                      padding: padding,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: crossAxisCount,
                                        mainAxisSpacing: spacing,
                                        crossAxisSpacing: spacing,
                                        childAspectRatio: 0.48,
                                      ),
                                      itemCount: 5,
                                      itemBuilder: (context, index) {
                                        final creature = state
                                            .loadout!.creatures
                                            .firstWhereOrNull(
                                                (c) => c.slotIndex == index);

                                        return AnimatedSwitcher(
                                          duration:
                                              const Duration(milliseconds: 220),
                                          transitionBuilder: (child, anim) =>
                                              SlideTransition(
                                            position: Tween<Offset>(
                                              begin: const Offset(0, -0.25),
                                              end: Offset.zero,
                                            ).animate(CurvedAnimation(
                                              parent: anim,
                                              curve: Curves.easeOut,
                                            )),
                                            child: FadeTransition(
                                                opacity: anim, child: child),
                                          ),
                                          child: creature == null
                                              ? const SizedBox.shrink(
                                                  key: ValueKey('empty'),
                                                )
                                              : CreatureStatsContainerLoadout(
                                                  creature: creature,
                                                  computedStats:
                                                      state.computedStats[
                                                                  creature
                                                                      .id] !=
                                                              null
                                                          ? state.computedStats
                                                          : {},
                                                ),
                                        );
                                      },
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                      if (!(state.loadout?.isPresent ?? false))
                        Container(
                          width: double.maxFinite,
                          height: totalHeight,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: Colors.grey.withValues(alpha: 0.60),
                              borderRadius: BorderRadius.circular(16)),
                          child: Center(
                            child: Container(
                              decoration: BoxDecoration(
                                color: FAColors.generalBg,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: FAPadding.small(
                                child: FAPadding.smallHorizontal(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (state.loadout!.returnsAt != null &&
                                          (state.loadout!.returnsAt
                                                  ?.isAfter(clockNow) ??
                                              false))
                                        Text(
                                          Loc.of(context).returns,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(
                                                fontStyle: FontStyle.italic,
                                              ),
                                        ),
                                      if (state.loadout!.returnsAt != null &&
                                          (state.loadout!.returnsAt
                                                  ?.isAfter(clockNow) ??
                                              false))
                                        CountdownClockText(
                                          from: clockNow,
                                          to: state.loadout!.returnsAt!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: FAColors.primaryColor,
                                              ),
                                        ),
                                      if (state.loadout!.returnsAt == null ||
                                          (state.loadout!.returnsAt
                                                  ?.isBefore(clockNow) ??
                                              true))
                                        Text(
                                          Loc.of(context).currentlyAway,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(
                                                fontStyle: FontStyle.italic,
                                              ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

// --- Helper to compute grid height dynamically ---
double computeGridHeight({
  required int itemCount,
  required int crossAxisCount,
  required double spacing,
  required EdgeInsets padding,
  required double aspectRatio,
  required double width,
}) {
  final rows = (itemCount / crossAxisCount).ceil();
  final horizontalPadding = padding.left + padding.right;
  final totalGapsW = (crossAxisCount - 1) * spacing;
  final tileW = (width - horizontalPadding - totalGapsW) / crossAxisCount;
  final tileH = tileW / aspectRatio;
  final totalH = padding.bottom + rows * tileH + (rows - 1) * spacing;
  return totalH;
}
