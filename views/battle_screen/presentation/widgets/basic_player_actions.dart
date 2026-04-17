import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/battle_screen/presentation/widgets/battle_action_value_label.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class BasicBattleActionButton extends StatelessWidget {
  final String icon;
  final Color iconColor;
  final String? label;
  final int? value;
  final int valueModifier;
  final VoidCallback? onTap;
  final bool isDisabled;
  final bool isSelected;
  const BasicBattleActionButton({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.onTap,
    this.label,
    this.value,
    this.valueModifier = 0,
    this.isDisabled = false,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled ? null : onTap,
      child: NeumorphicContainer(
        backgroundColor: FAColors.generalBg,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              width: 2,
              color: isSelected ? FAColors.primaryColor : FAColors.generalBg,
            ),
          ),
          child: FAPadding.small(
            child: FAPadding.smallHorizontal(
              child: Row(
                children: [
                  FAIcon(
                    icon: icon,
                    color: isDisabled ? FAColors.greyPrimary : iconColor,
                  ),
                  if (label != null)
                    FAPadding.smallHorizontal(
                      child: Text(
                        label!,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: isDisabled
                                  ? FAColors.greyPrimary
                                  : FAColors.textPrimary,
                            ),
                      ),
                    ),
                  BattleActionValueLabel(
                    value: value,
                    modifierDelta: valueModifier,
                    isDisabled: isDisabled,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
