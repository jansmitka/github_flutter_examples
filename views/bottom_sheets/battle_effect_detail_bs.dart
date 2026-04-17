import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class BattleEffectDetailBS extends StatelessWidget {
  final BattleEffect effect;
  const BattleEffectDetailBS({super.key, required this.effect});

  @override
  Widget build(BuildContext context) {
    return FAPadding.normalHorizontal(
      child: Column(
        children: [
          FAPadding.normalVertical(
            child: FaImage(effect.image, width: 100, height: 100),
          ),
          Text(
            effect.name,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          Text(
            effect.category.name,
            style: Theme.of(context).textTheme.labelLarge!.copyWith(
                  fontStyle: FontStyle.italic,
                  color: effect.category == BattleEffectCategory.buff
                      ? FAColors.successColor
                      : FAColors.alertColor,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          FAPadding.smallVertical(
            child: Column(
              children: [
                Text(
                  'Value',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                ),
                Text(
                  effect.value.toStringAsFixed(0),
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: FAColors.primaryColor,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              NeumorphicContainer(
                borderRadius: 16,
                child: FAPadding.small(
                  child: Column(
                    children: [
                      Text(
                        'Type',
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                      ),
                      Text(effect.type.name),
                    ],
                  ),
                ),
              ),
              NeumorphicContainer(
                borderRadius: 16,
                child: FAPadding.small(
                  child: Column(
                    children: [
                      Text(
                        'Timing',
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                      ),
                      Text(effect.timing.name),
                    ],
                  ),
                ),
              ),
              NeumorphicContainer(
                borderRadius: 16,
                child: FAPadding.small(
                  child: Column(
                    children: [
                      Text(
                        'Target',
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                      ),
                      Text(effect.target.name),
                    ],
                  ),
                ),
              ),
            ],
          ),
          FAPadding.normalVertical(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                NeumorphicContainer(
                  borderRadius: 16,
                  child: FAPadding.small(
                    child: Column(
                      children: [
                        Text(
                          'Scope',
                          style:
                              Theme.of(context).textTheme.labelMedium!.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                        ),
                        Text(effect.scope.name),
                      ],
                    ),
                  ),
                ),
                NeumorphicContainer(
                  borderRadius: 16,
                  child: FAPadding.small(
                    child: Column(
                      children: [
                        Text(
                          'Effect Origin',
                          style:
                              Theme.of(context).textTheme.labelMedium!.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                        ),
                        Text(effect.effectOrigin.name),
                      ],
                    ),
                  ),
                ),
                NeumorphicContainer(
                  borderRadius: 16,
                  child: FAPadding.small(
                    child: Column(
                      children: [
                        Text(
                          'Multiplier Type',
                          style:
                              Theme.of(context).textTheme.labelMedium!.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                        ),
                        Text(effect.multiplierType.name),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              NeumorphicContainer(
                borderRadius: 16,
                child: FAPadding.small(
                  child: Column(
                    children: [
                      Text(
                        'Stacks',
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                      ),
                      Text(effect.stacks.toString()),
                    ],
                  ),
                ),
              ),
              NeumorphicContainer(
                borderRadius: 16,
                child: FAPadding.small(
                  child: Column(
                    children: [
                      Text(
                        'Remaining Turns',
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                      ),
                      Text(effect.remainingTurns.toString()),
                    ],
                  ),
                ),
              ),
              NeumorphicContainer(
                borderRadius: 16,
                child: FAPadding.small(
                  child: Column(
                    children: [
                      Text(
                        'Remaining Battles',
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                      ),
                      Text(effect.remainingBattles.toString()),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
