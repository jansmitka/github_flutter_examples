import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:flutter/material.dart';

class BattleActionValueLabel extends StatelessWidget {
  final int? value;
  final int modifierDelta;
  final bool isDisabled;

  const BattleActionValueLabel({
    super.key,
    required this.value,
    this.modifierDelta = 0,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    if (value == null) {
      return const SizedBox.shrink();
    }

    final baseStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: isDisabled ? FAColors.greyPrimary : FAColors.primaryColor,
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
        );
    final modifierColor =
        modifierDelta >= 0 ? FAColors.successColor : FAColors.alertColor;
    final modifierText =
        modifierDelta > 0 ? '+$modifierDelta' : modifierDelta.toString();

    return RichText(
      text: TextSpan(
        style: baseStyle,
        children: [
          if (modifierDelta != 0)
            TextSpan(
              text: '($modifierText) ',
              style: baseStyle?.copyWith(
                color: isDisabled ? FAColors.greyPrimary : modifierColor,
                fontSize: 10,
              ),
            ),
          TextSpan(text: value.toString()),
        ],
      ),
    );
  }
}
