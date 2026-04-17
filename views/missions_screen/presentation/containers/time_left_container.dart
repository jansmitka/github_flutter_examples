import 'package:fantarise/src/domain/extensions/datetime_extenstion.dart';
import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_quest.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/animations/clock_countdown.dart';
import 'package:fantarise/src/widgetbook/chips/icon_chip.dart';
import 'package:flutter/material.dart';

class TimeLeftContainer extends StatelessWidget {
  final FaMission mission;
  const TimeLeftContainer({
    super.key,
    required this.mission,
  });

  @override
  Widget build(BuildContext context) {
    DateTime now = getIt<FAClock>().nowUtc();
    final timeLeft = mission.validUntil!.difference(now);

    final isActive = mission.isActive;
    final isCompleted =
        (mission.isActive && (mission.finishesAt?.isBefore(now) ?? false));

    if (isCompleted) {
      return const FAIconChip(
        text: 'Done',
        icon: Icons.check,
        color: FAColors.successColor,
      );
    }

    if (isActive) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: FAColors.alertColor,
        ),
        child: Row(
          children: [
            const FAIcon(
              icon: FAIcons.swords,
              color: FAColors.generalBg,
              size: 15,
            ),
            const SizedBox(
              width: 4,
            ),
            CountdownClockText(
              from: now,
              to: mission.finishesAt!,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: FAColors.generalBg,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      );
    }

    final isLessThenDay =
        mission.validUntil!.isAfter(now) && timeLeft < const Duration(days: 1);
    final isLessThenHour =
        mission.validUntil!.isAfter(now) && timeLeft < const Duration(hours: 1);

    Color bgColor = FAColors.greySecondary;
    Color borderColor = FAColors.greySecondary.withValues(alpha: 0.8);
    Color textColor = FAColors.textPrimary;

    if (isLessThenDay) {
      bgColor = FAColors.infoColor;
      borderColor = FAColors.infoColor.withValues(alpha: 0.8);
    }

    if (isLessThenHour) {
      bgColor = FAColors.alertColor;
      borderColor = FAColors.alertColor.withValues(alpha: 0.8);
      textColor = FAColors.generalBg;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: borderColor),
        color: bgColor,
      ),
      child: Row(
        children: [
          FAIcon(
            icon: FAIcons.time,
            color: textColor,
            size: 15,
          ),
          const SizedBox(
            width: 4,
          ),
          if (isLessThenHour)
            CountdownClockText(
              from: now,
              to: mission.validUntil!,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          if (!isLessThenHour)
            Text(
              timeLeft.formatDuration(),
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
        ],
      ),
    );
  }
}
