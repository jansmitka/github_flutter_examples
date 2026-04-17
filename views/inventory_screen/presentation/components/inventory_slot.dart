import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/widgets/inventory_widgets.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class InventorySlot extends StatelessWidget {
  final FaItem? item; // FaItem?
  final VoidCallback? onTap;
  const InventorySlot({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasItem = item != null;
    final baseColor = hasItem ? item!.rarity.getColor() : FAColors.generalBg;

    final borderColor = hasItem ? baseColor : FAColors.generalBg;
    final bgColor =
        hasItem ? baseColor.withValues(alpha: 0.08) : FAColors.generalBg;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(
            color: borderColor,
            width: hasItem ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: hasItem
              ? [
                  // subtle “glow” based on rarity
                  BoxShadow(
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: const Offset(0, 4),
                    color: baseColor.withValues(alpha: 0.35),
                  ),
                ]
              : [
                  const BoxShadow(
                    blurRadius: 6,
                    spreadRadius: 0,
                    offset: Offset(0, 2),
                    color: Color(0x11000000),
                  ),
                ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: hasItem ? ItemImage(imagePath: item!.image) : Container(),
            ),
            if (hasItem)
              FAPadding.xSmall(
                child: Text(
                  item!.amount! > 1 ? item!.amount.toString() : "",
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        color: FAColors.textSecondary,
                      ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
