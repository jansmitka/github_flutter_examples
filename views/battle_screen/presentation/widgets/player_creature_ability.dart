import 'package:fantarise/src/domain/models/inner_db/fa_ability.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/battle_screen/presentation/widgets/battle_action_value_label.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class CreatureAbilityContainer extends StatelessWidget {
  final FaAbility ability;
  final VoidCallback? onTap;
  final bool isDisabled;
  final int? value;
  final int valueModifier;
  const CreatureAbilityContainer({
    super.key,
    required this.ability,
    required this.onTap,
    required this.isDisabled,
    this.value,
    this.valueModifier = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled ? null : onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: NeumorphicContainer(
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: FaImage(
                    ability.image,
                    height: 30,
                    width: 30,
                    // overlayColor:
                    //     isDisabled ? FAColors.greyPrimary.withAlpha(30) : null,
                  ),
                ),
              ),
              Expanded(
                child: FAPadding.normalHorizontal(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          FAIcon(
                            icon: FAIcons.energy,
                            color: isDisabled
                                ? FAColors.greyPrimary
                                : FAColors.energy,
                            size: 17,
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            ability.energyCost.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: isDisabled
                                      ? FAColors.greyPrimary
                                      : FAColors.energy,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      Text(
                        ability.name,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: isDisabled
                                  ? FAColors.greyPrimary
                                  : FAColors.textPrimary,
                              fontWeight: FontWeight.bold,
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
            ],
          ),
        ),
      ),
    );
  }
}
