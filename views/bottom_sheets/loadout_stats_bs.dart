import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/components/loadout_collection_slot.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/widgets/creature_accesories_container.dart';
import 'package:fantarise/src/widgetbook/chips/trait_chip.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/traits_list_container.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class LoadoutStatsBS extends StatelessWidget {
  final FaLoadout loadout;
  const LoadoutStatsBS({
    super.key,
    required this.loadout,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveStats = computeCreaturesEffectiveStats(loadout.creatures);
    final totalCP = computeCreaturesCombatPower(
      loadout.creatures,
      effectiveStats,
    );
    List<CreatureTrait> combatAwTraits =
        getAccountWideCombatTraits(loadout.creatures);

    return Column(
      children: [
        if (combatAwTraits.isNotEmpty)
          TraitsRowWithTitleContainer(traits: combatAwTraits),
        const SizedBox(
          height: 16,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: loadout.creatures.map((creature) {
            final combatCwTraits = getCreatureWideCombatTraits(creature);
            final bonusStats = getCreatureStatDifference(loadout, creature);
            final effStats = effectiveStats[creature.id];
            final creatureCp = computeCreatureCombatPower(
                creature, effectiveStats[creature.id]);
            return Column(
              children: [
                Column(
                  children: combatCwTraits.map((trait) {
                    return CreatureTraitChip(trait: trait);
                  }).toList(),
                ),
                FAPadding.smallVertical(
                  child: SizedBox(
                    width: 55,
                    child: CreatureAccesoriesContainer(
                        //TODO battleEffect changes
                        // potionImage: creature.potionImagePath,
                        // equipmentImage: creature.equipmentImagePath,
                        ),
                  ),
                ),
                SizedBox(
                  width: 55,
                  height: 55,
                  child: LoadoutCollectionSlot(
                    creature: creature,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                SizedBox(
                  width: 60,
                  child: FAPadding.smallVertical(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            const FAIcon(
                                icon: FAIcons.attack,
                                color: FAColors.attack,
                                size: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  creature.attack.toInt().toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(
                                        height: 1.0,
                                      ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 2),
                                  child: Text(
                                    '+',
                                  ),
                                ),
                                Text(
                                  bonusStats.attack.toInt().toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: FAColors.successColor,
                                        height: 1.0,
                                      ),
                                ),
                              ],
                            ),
                            Container(
                              height: 1,
                              width: 55,
                              color: FAColors.primaryColor,
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              effStats!.attack.toString(),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall!
                                  .copyWith(
                                    fontWeight: FontWeight.bold,
                                    height: 1.0,
                                    color: FAColors.attack,
                                  ),
                            ),
                          ],
                        ),
                        FAPadding.normalVertical(
                          child: Column(
                            children: [
                              const FAIcon(
                                  icon: FAIcons.defense,
                                  color: FAColors.defense,
                                  size: 15),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    creature.defense.toInt().toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall!
                                        .copyWith(
                                          height: 1.0,
                                        ),
                                  ),
                                  const Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 2),
                                    child: Text(
                                      '+',
                                    ),
                                  ),
                                  Text(
                                    bonusStats.defense.toInt().toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall!
                                        .copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: FAColors.successColor,
                                          height: 1.0,
                                        ),
                                  ),
                                ],
                              ),
                              Container(
                                height: 1,
                                width: 55,
                                color: FAColors.primaryColor,
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              Text(
                                effStats.defense.toString(),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(
                                      fontWeight: FontWeight.bold,
                                      height: 1.0,
                                      color: FAColors.defense,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            const FAIcon(
                                icon: FAIcons.speed,
                                color: FAColors.speed,
                                size: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  creature.speed.toInt().toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(
                                        height: 1.0,
                                      ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 2),
                                  child: Text(
                                    '+',
                                  ),
                                ),
                                Text(
                                  bonusStats.speed.toInt().toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: FAColors.successColor,
                                        height: 1.0,
                                      ),
                                ),
                              ],
                            ),
                            Container(
                              height: 1,
                              width: 55,
                              color: FAColors.primaryColor,
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              effStats.speed.toString(),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall!
                                  .copyWith(
                                    fontWeight: FontWeight.bold,
                                    height: 1.0,
                                    color: FAColors.speed,
                                  ),
                            ),
                          ],
                        ),
                        FAPadding.smallVertical(
                          child: Column(
                            children: [
                              Text(
                                Loc.of(context)
                                    .loadoutStatsBsLabelCombatPowerAbbr,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(
                                      fontStyle: FontStyle.italic,
                                    ),
                              ),
                              AnimatedNumberText(
                                creatureCp,
                                curve: Curves.easeIn,
                                duration: const Duration(milliseconds: 500),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FontStyle.italic,
                                        color: FAColors.primaryColor),
                                formatter: (value) => value.toStringAsFixed(2),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
        const SizedBox(
          height: 16,
        ),
        const FAPadding.largeHorizontal(
          child: Divider(
            height: 1,
            color: FAColors.primaryColor,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              Loc.of(context).loadoutStatsBsLabelCombatPowerAbbr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(
              width: 8,
            ),
            FAPadding.normalVertical(
              child: AnimatedNumberText(
                totalCP,
                curve: Curves.easeIn,
                duration: const Duration(milliseconds: 500),
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                    color: FAColors.primaryColor),
                formatter: (value) => value.toStringAsFixed(2),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
