import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/collection_screen/presentation/widgets/creature_exp_bar.dart';
import 'package:fantarise/src/views/collection_screen/presentation/widgets/creature_stats.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/widgets/inventory_widgets.dart';
import 'package:fantarise/src/views/loadout_screen/application/bloc/loadout_bloc.dart';
import 'package:fantarise/src/widgetbook/chips/trait_chip.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class LoadoutCollectionDetailPanel extends StatefulWidget {
  final String userId;
  final VoidCallback onClose;
  final double maxWidth;

  const LoadoutCollectionDetailPanel({
    super.key,
    required this.userId,
    required this.onClose,
    required this.maxWidth,
  });

  @override
  State<LoadoutCollectionDetailPanel> createState() =>
      _LoadoutCollectionDetailPanelState();
}

class _LoadoutCollectionDetailPanelState
    extends State<LoadoutCollectionDetailPanel> {
  @override
  Widget build(BuildContext context) {
    // limit panel width a bit for big screens
    final contentWidth = widget.maxWidth.clamp(0, 720.0);

    return BlocBuilder<LoadoutBloc, LoadoutState>(
      builder: (context, state) {
        if (state.selectedCreature == null) {
          return const SizedBox.shrink();
        }
        final col = state.selectedCreature!.rarity.getColor();
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              width: contentWidth.toDouble(),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border:
                    Border.all(color: col.withValues(alpha: 0.5), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 16,
                    spreadRadius: 2,
                    color: col.withValues(alpha: 0.25),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Item art
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: col.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ItemImage(
                      imagePath: state.selectedCreature!.image,
                      expand: true,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // name/rarity (fallbacks if fields not present)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text(
                                  state.selectedCreature!.name,
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                const SizedBox(
                                  width: 12,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      Loc.of(context).loadoutCollectionDetailPanelLabelLevelAbbr,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(
                                            fontStyle: FontStyle.italic,
                                          ),
                                    ),
                                    Text(
                                      '${state.selectedCreature!.level}',
                                      textAlign: TextAlign.center,
                                      textHeightBehavior:
                                          const TextHeightBehavior(
                                        applyHeightToFirstAscent: false,
                                        applyHeightToLastDescent: false,
                                      ),
                                      strutStyle: const StrutStyle(
                                        forceStrutHeight: true,
                                        height: 1.0,
                                        leading: 0,
                                      ),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge!
                                          .copyWith(
                                            color: FAColors.primaryColor,
                                            fontSize: 22,
                                            fontStyle: FontStyle.italic,
                                            height: 1.0, // keep tight
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            state.selectedCreature!.type.getBadge(),
                          ],
                        ),
                        Text(
                          (state.selectedCreature!.rarity
                              .toString()
                              .split('.')
                              .last),
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: col),
                        ),
                        FAPadding.smallVertical(
                          child: SizedBox(
                            height: 24, // match your FATextBadge height
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              padding: const EdgeInsets.only(right: 8),
                              itemCount: state.selectedCreature!.traits.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 4),
                              itemBuilder: (_, i) {
                                final trait = state.selectedCreature!.traits[i];
                                return CreatureTraitChip(trait: trait);
                              },
                            ),
                          ),
                        ),
                        FAPadding.smallVertical(
                          child: CreatureExpBarContainer(
                            creature: state.selectedCreature!,
                          ),
                        ),
                        CreatureStatsContainer(
                          creature: state.selectedCreature!,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
