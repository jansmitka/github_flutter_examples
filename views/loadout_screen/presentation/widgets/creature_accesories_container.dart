import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:flutter/material.dart';

class CreatureAccesoriesContainer extends StatelessWidget {
  final String? potionImage;
  final String? equipmentImage;
  final MainAxisAlignment alignment;

  const CreatureAccesoriesContainer({
    super.key,
    this.potionImage,
    this.equipmentImage,
    this.alignment = MainAxisAlignment.spaceAround,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: alignment,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: FAColors.generalBg,
            border: Border.all(
                color: potionImage != null
                    ? FAColors.primaryColor
                    : FAColors.greyPrimary),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: FaImage(
              potionImage ?? FAImages.attackPotion,
              width: 10,
              height: 10,
              overlayColor: potionImage != null ? null : FAColors.greyPrimary,
            ),
          ),
        ),
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: FAColors.generalBg,
            border: Border.all(
                color: equipmentImage != null
                    ? FAColors.primaryColor
                    : FAColors.greyPrimary),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: FaImage(
              equipmentImage ?? FAImages.rubyNecklace,
              width: 10,
              height: 10,
              overlayColor:
                  equipmentImage != null ? null : FAColors.greyPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
