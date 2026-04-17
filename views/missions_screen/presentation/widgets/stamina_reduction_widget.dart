import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class StaminaReductionWidget extends StatefulWidget {
  final double maxStamina;
  final double currentStamina;
  final double reduction;
  const StaminaReductionWidget(
      {super.key,
      required this.maxStamina,
      required this.currentStamina,
      required this.reduction});

  @override
  State<StaminaReductionWidget> createState() => _StaminaReductionWidgetState();
}

class _StaminaReductionWidgetState extends State<StaminaReductionWidget> {
  double _newStamina = 0.0;

  @override
  void initState() {
    _newStamina = widget.currentStamina - widget.reduction;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      borderRadius: 8,
      width: 135,
      height: 130,
      child: FAPadding.small(
        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FAIcon(
                  icon: FAIcons.stamina,
                  color: FAColors.stamina,
                  size: 25,
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  "- ${widget.reduction.toStringAsFixed(0)}",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: FAColors.stamina,
                      ),
                ),
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            SizedBox(
              width: 90,
              height: 5,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: widget.currentStamina,
                  end: _newStamina.clamp(0, widget.maxStamina),
                ),
                duration: const Duration(milliseconds: 1500),
                builder: (context, value, _) {
                  final progress =
                      widget.maxStamina == 0 ? 0.0 : value / widget.maxStamina;
                  return LinearProgressIndicator(
                    color: FAColors.primaryColor,
                    backgroundColor: FAColors.greyPrimary,
                    value: progress.clamp(0.0, 1.0),
                    borderRadius: BorderRadius.circular(25),
                  );
                },
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(
                begin: widget.currentStamina,
                end: _newStamina,
              ),
              duration: const Duration(milliseconds: 1500),
              builder: (context, value, _) => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    value.toStringAsFixed(0),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: FAColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    " / ${widget.maxStamina.toStringAsFixed(0)}",
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
