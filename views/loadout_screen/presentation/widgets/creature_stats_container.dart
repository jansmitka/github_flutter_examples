import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creature_level.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/game_engine/creature_stat_formatter.dart';
import 'package:fantarise/src/game_engine/creature_traits_activate.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/badges/creature_type_badge.dart';
import 'package:fantarise/src/widgetbook/containers/creature_stamina_container.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class CreatureStatsContainerLoadout extends StatelessWidget {
  final FaCreature creature;
  final Map<String, EffectiveStats> computedStats;
  const CreatureStatsContainerLoadout({
    super.key,
    required this.creature,
    required this.computedStats,
  });

  @override
  Widget build(BuildContext context) {
    final eff = computedStats[creature.id];
    final baseColor = creature.rarity.getColor();

    return Column(
      children: [
        CreatureStaminaContainer(
          creature: creature,
        ),
        const SizedBox(
          height: 6,
        ),
        Container(
          key: ValueKey('info_${creature.id}'),
          decoration: BoxDecoration(
            color: FAColors.generalBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: baseColor,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                blurRadius: 12,
                spreadRadius: 1,
                offset: const Offset(0, 4),
                color: baseColor.withAlpha(35),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Loc.of(context).creatureStatsContainerLabelLevelAbbr,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                  Text(
                    FACreatureLevel.getLevelByExp(creature.experience)
                        .toString(),
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          fontStyle: FontStyle.italic,
                          color: FAColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              FAPadding.xSmallVertical(
                child: SizedBox(
                  width: 15,
                  height: 15,
                  child: CreatureTypeBadge(
                    image: creature.type.getIcon(),
                    color: creature.type.getColor(),
                  ),
                ),
              ),
              StatRow(
                icon: FAIcons.attack,
                color: FAColors.attack,
                value: eff?.attack.toDouble() ?? creature.attack,
                context: context,
              ),
              StatRow(
                icon: FAIcons.defense,
                color: FAColors.defense,
                value: eff?.defense.toDouble() ?? creature.defense,
                context: context,
              ),
              StatRow(
                icon: FAIcons.speed,
                color: FAColors.speed,
                value: eff?.speed.toDouble() ?? creature.speed,
                context: context,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// --- Helper widget for cleaner repeated UI ---
class StatRow extends StatelessWidget {
  final String icon;
  final Color color;
  final num value;
  final BuildContext context;
  const StatRow({
    super.key,
    required this.icon,
    required this.color,
    required this.value,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FAIcon(icon: icon, color: color, size: 12),
        const SizedBox(width: 4),
        AnimatedNumberText(
          value.round(),
          curve: Curves.easeIn,
          duration: const Duration(milliseconds: 500),
          style: Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(fontWeight: FontWeight.w600),
          formatter: formatReadableNumber,
        ),
      ],
    );
  }
}
