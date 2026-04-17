import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/widgets/inventory_widgets.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/widgets/loadout_slot.dart';
import 'package:flutter/material.dart';

class LoadoutCollectionSlot extends StatelessWidget {
  final FaCreature? creature; // FaItem?
  final VoidCallback? onTap;
  const LoadoutCollectionSlot({super.key, required this.creature, this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasCreature = creature != null;
    final baseColor =
        hasCreature ? creature!.rarity.getColor() : FAColors.generalBg;

    final borderColor = hasCreature ? baseColor : FAColors.generalBg;
    final bgColor =
        hasCreature ? baseColor.withValues(alpha: 0.08) : FAColors.generalBg;

    return Draggable<DragPayload>(
      data: DragPayload(creature: creature!),
      feedback: SizedBox(
        width: 60,
        height: 60,
        child: Opacity(
          // shown under the finger while dragging
          opacity: 0.9,
          child: LoadoutCollectionSlotChip(
            baseColor: baseColor,
            borderColor: borderColor,
            bgColor: bgColor,
            creature: creature,
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.4,
        child: LoadoutCollectionSlotChip(
          baseColor: baseColor,
          borderColor: borderColor,
          bgColor: bgColor,
          creature: creature,
        ),
      ),
      dragAnchorStrategy: childDragAnchorStrategy,
      maxSimultaneousDrags: 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: LoadoutCollectionSlotChip(
          baseColor: baseColor,
          borderColor: borderColor,
          bgColor: bgColor,
          creature: creature,
        ),
      ),
    );
  }
}

class LoadoutCollectionSlotChip extends StatelessWidget {
  final Color bgColor;
  final Color borderColor;
  final Color baseColor;
  final FaCreature? creature; // FaItem?
  const LoadoutCollectionSlotChip({
    super.key,
    this.creature,
    required this.bgColor,
    required this.borderColor,
    required this.baseColor,
  });

  @override
  Widget build(BuildContext context) {
    final hasCreature = creature != null;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(
          color: borderColor,
          width: hasCreature ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: hasCreature
            ? [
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
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child:
            hasCreature ? ItemImage(imagePath: creature!.image) : Container(),
      ),
    );
  }
}
