import 'package:fantarise/src/domain/extensions/datetime_extenstion.dart';
import 'package:fantarise/src/domain/extensions/int_time_extension.dart';
import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class MissionInfoContainer extends StatelessWidget {
  final FaMission mission;
  const MissionInfoContainer({super.key, required this.mission});

  @override
  Widget build(BuildContext context) {
    DateTime now = getIt<FAClock>().nowUtc();
    final timeLeft = mission.validUntil!.difference(now);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NeumorphicContainer(
              borderRadius: 8,
              width: 135,
              child: FAPadding.small(
                child: Row(
                  children: [
                    const FAIcon(
                      icon: FAIcons.time,
                      color: FAColors.rarityRare,
                    ),
                    SizedBox(
                      width: 90,
                      child: Column(
                        children: [
                          Text(Loc.of(context)
                              .missionInfoContainerLabelDuration),
                          Text(
                            mission.secondsToComplete.secondsTotime(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: FAColors.rarityRare,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            NeumorphicContainer(
              borderRadius: 8,
              width: 135,
              child: FAPadding.small(
                child: Row(
                  children: [
                    const FAIcon(
                      icon: FAIcons.stamina,
                      color: FAColors.stamina,
                    ),
                    SizedBox(
                      width: 90,
                      child: Column(
                        children: [
                          Text(
                              Loc.of(context).missionInfoContainerLabelStamina),
                          Text(
                            mission.staminaRequire.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: FAColors.stamina,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 16,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NeumorphicContainer(
              borderRadius: 8,
              width: 135,
              child: FAPadding.small(
                child: Row(
                  children: [
                    const FAIcon(
                      icon: FAIcons.time,
                      color: FAColors.alertColor,
                    ),
                    SizedBox(
                      width: 90,
                      child: Column(
                        children: [
                          Text(Loc.of(context)
                              .missionInfoContainerLabelValidFor),
                          Text(
                            timeLeft.formatDuration(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: FAColors.alertColor,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            NeumorphicContainer(
              borderRadius: 8,
              width: 135,
              child: FAPadding.small(
                child: Row(
                  children: [
                    const FAIcon(
                      icon: FAIcons.swords,
                      color: FAColors.rarityMythical,
                    ),
                    SizedBox(
                      width: 90,
                      child: Column(
                        children: [
                          Text(Loc.of(context)
                              .missionInfoContainerLabelCombatPowerAbbr),
                          Text(
                            mission.totalCp.toStringAsFixed(2),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: FAColors.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
