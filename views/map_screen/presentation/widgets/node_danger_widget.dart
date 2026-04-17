import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:flutter/material.dart';

class NodeDangerWidget extends StatelessWidget {
  final int danger; //between 1-8
  final double iconSize;
  const NodeDangerWidget({
    super.key,
    required this.danger,
    this.iconSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    final clampedDanger = danger.clamp(1, 8);
    Color iconColor = FAColors.successColor;
    String icon = FAIcons.leaf;
    int numOfIcons = 1;
    switch (clampedDanger) {
      case 1:
        iconColor = FAColors.successColor;
        icon = FAIcons.leaf;
        numOfIcons = 1;
        break;
      case 2:
        iconColor = FAColors.infoColor;
        icon = FAIcons.leaf;
        numOfIcons = 1;
        break;
      case 3:
        iconColor = FAColors.alertColor;
        icon = FAIcons.leaf;
        numOfIcons = 1;
        break;
      case 4:
        iconColor = FAColors.alertColor;
        icon = FAIcons.swords;
        numOfIcons = 1;
        break;
      case 5:
        iconColor = FAColors.alertColor;
        icon = FAIcons.swords;
        numOfIcons = 2;
        break;
      case 6:
        iconColor = FAColors.alertColor;
        icon = FAIcons.skull;
        numOfIcons = 1;
        break;
      case 7:
        iconColor = FAColors.alertColor;
        icon = FAIcons.skull;
        numOfIcons = 2;
        break;
      case 8:
        iconColor = FAColors.alertColor;
        icon = FAIcons.skull;
        numOfIcons = 3;
        break;
      default:
    }

    return Row(mainAxisSize: MainAxisSize.min, children: [
      // Icon(
      //   Icons.align_horizontal_center_outlined,
      //   color: FAColors.greyPrimary,
      //   size: 15,
      // ),
      ...List.generate(
        numOfIcons,
        (_) => Padding(
          padding: const EdgeInsets.only(right: 2),
          child: FAIcon(
            icon: icon,
            size: iconSize,
            color: iconColor,
          ),
        ),
      ),
    ]);
  }
}
