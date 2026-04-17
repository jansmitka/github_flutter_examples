import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class CreatureStylesBS extends StatelessWidget {
  const CreatureStylesBS({super.key});

  @override
  Widget build(BuildContext context) {
    return FAPadding.normalAll(
      child: Column(
        children: [
          Text(Loc.of(context).bsCreatureStylesDesc),
          FAPadding.smallVertical(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  Loc.of(context).bsCreatureStylesBoost,
                  textAlign: TextAlign.center,
                ),
                Text(
                  Loc.of(context).creatureStylesBsLabelBoostPercent,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: FAColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
          const FaImage(
            FAImages.stylesCombat,
            fit: BoxFit.fill,
          ),
        ],
      ),
    );
  }
}
