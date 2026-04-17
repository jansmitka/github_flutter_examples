import 'package:fantarise/src/domain/models/fa_blueprint.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/chips/icon_chip.dart';
import 'package:fantarise/src/widgetbook/containers/item_container.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class BlueprintTile extends StatelessWidget {
  final FaBlueprint blueprint;
  final List<FaItem> inventory;
  final int currentEmberstones;
  final double successRateMod;
  const BlueprintTile({
    super.key,
    required this.blueprint,
    required this.inventory,
    required this.currentEmberstones,
    required this.successRateMod,
  });

  @override
  Widget build(BuildContext context) {
    final col = blueprint.resultItem.rarity.getColor();
    final amountByItemId = <String, int>{};
    for (final item in inventory) {
      final current = amountByItemId[item.itemId] ?? 0;
      amountByItemId[item.itemId] = current + (item.amount ?? 0);
    }
    final canCraft = currentEmberstones >= blueprint.emberstoneCost &&
        blueprint.itemsNeeded.every((reqItem) {
          final requiredAmount = reqItem.amount ?? 0;
          if (requiredAmount == 0) {
            return true;
          }
          return (amountByItemId[reqItem.itemId] ?? 0) >= requiredAmount;
        });

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: FAColors.generalBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: col.withValues(alpha: 0.5), width: 1.5),
        boxShadow: [
          BoxShadow(
            blurRadius: 16,
            spreadRadius: 2,
            color: col.withValues(alpha: 0.25),
          ),
        ],
      ),
      child: Row(
        children: [
          FaImage(blueprint.resultItem.image, width: 75, height: 75),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  blueprint.resultItem.name,
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  (blueprint.resultItem.rarity.toString().split('.').last),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: col,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (canCraft)
                  const FAPadding.smallVertical(
                    child: FAIconChip(
                      text: 'Craftable',
                      icon: Icons.check,
                      color: FAColors.successColor,
                    ),
                  ),
                Row(
                  children: [
                    FAPadding.small(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const FaImage(
                            FAImages.emberstone,
                            width: 20,
                            height: 20,
                          ),
                          Text(
                            blueprint.emberstoneCost.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: FAColors.rarityMythical,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    FAPadding.small(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const FAIcon(
                            icon: FAIcons.successRate,
                            color: FAColors.successRate,
                            size: 20,
                          ),
                          Text(
                            "${((blueprint.successRate + successRateMod) * 100).toStringAsFixed(0)} %",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: FAColors.successRate,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: blueprint.itemsNeeded.map((reqItem) {
                      final ownedAmount = amountByItemId[reqItem.itemId] ?? 0;
                      final hasEnough = ownedAmount >= (reqItem.amount ?? 0);

                      return FAPadding.xSmallHorizontal(
                        child: Column(
                          children: [
                            Text(
                              '$ownedAmount / ${reqItem.amount}',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium!
                                  .copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: hasEnough
                                        ? FAColors.defense
                                        : FAColors.alertColor,
                                    fontStyle: FontStyle.italic,
                                  ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            ItemContainer(
                              item: reqItem,
                              showAmount: false,
                              size: 45,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
