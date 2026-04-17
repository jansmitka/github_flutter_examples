import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/widgetbook/badges/text_badge.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class TraitDescriptionContainer extends StatelessWidget {
  final CreatureTrait trait;
  const TraitDescriptionContainer({super.key, required this.trait});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        UnconstrainedBox(
          child: IntrinsicWidth(
            child: FATextBadge(
              key: ValueKey(trait.name),
              text: trait.name,
              color: trait.rarity.getColor(),
            ),
          ),
        ),
        FAPadding.smallVertical(
          child: Column(
            children: [
              Text(
                Loc.of(context).traitDetailBsLabelAppliesTo,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall!
                    .copyWith(fontStyle: FontStyle.italic),
              ),
              Text(
                trait.scope.name,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        FAPadding.normalHorizontal(
          child: Text(
            trait.localizedDescription(context),
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
