import 'package:fantarise/src/domain/models/fa_mission_objective.dart';
import 'package:fantarise/src/domain/models/fa_quest_objective.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/animations/number_text_animated.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class MissionObjectiveContainer extends StatelessWidget {
  final FaMissionObjective objective;
  const MissionObjectiveContainer({super.key, required this.objective});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: FAColors.greyPrimary)),
      child: FAPadding.xSmall(
        child: FAPadding.smallHorizontal(
          child: Row(
            children: [
              Text(
                objective.name,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(),
              ),
              const SizedBox(
                width: 8,
              ),
              Row(
                children: [
                  Text(
                    Loc.of(context)
                        .missionObjectiveContainerLabelCombatPowerAbbr,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                  FANumberTextAnimated(
                    objective.combatPower,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: FAColors.primaryColor,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
