import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class CreatureHeader extends StatelessWidget {
  final FaCreature creature;
  const CreatureHeader({super.key, required this.creature});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FAPadding.xSmallVertical(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                creature.name,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(
                width: 4,
              ),
              creature.type.getBadge(),
            ],
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          textBaseline: TextBaseline.alphabetic,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              Loc.of(context).loadoutCollectionDetailPanelLabelLevelAbbr,
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
            ),
            Text(
              '${creature.level}',
              textAlign: TextAlign.center,
              textHeightBehavior: const TextHeightBehavior(
                applyHeightToFirstAscent: false,
                applyHeightToLastDescent: false,
              ),
              strutStyle: const StrutStyle(
                forceStrutHeight: true,
                height: 1.0,
                leading: 0,
              ),
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    color: FAColors.primaryColor,
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                    height: 1.0, // keep tight
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
