import 'package:flutter/material.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';

// Payload used during drag operations (carries source info)
class DragPayload {
  final FaCreature creature;
  final int? fromSlotIndex; // null = from inventory
  const DragPayload({required this.creature, this.fromSlotIndex});
}

class LoadoutSlot extends StatelessWidget {
  final int slotIndex;
  final bool isLoading;
  final void Function(int targetSlot, FaCreature creature, {int? fromSlotIndex})
      onDrop;
  final void Function(int slotIndex, FaCreature creature)? onRemove;
  final FaCreature? creature;

  const LoadoutSlot({
    super.key,
    required this.slotIndex,
    required this.onDrop,
    required this.isLoading,
    this.onRemove,
    this.creature,
  });

  static const _size = 60.0;

  @override
  Widget build(BuildContext context) {
    final isEmpty = creature == null;

    Widget baseCell({required bool isHovering}) {
      final borderColor = isEmpty
          ? (isHovering ? FAColors.primaryColor : FAColors.greyPrimary)
          : Colors.transparent;

      return SizedBox(
        width: _size,
        height: _size,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 2, color: borderColor),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (!isEmpty)
                const RepaintBoundary(child: _StableCreatureImage()),

              // 🔹 Hover overlay for BOTH occupied and empty slots
              if (isHovering)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: isEmpty
                        ? FAColors.primaryColor.withAlpha(08)
                        : Colors.black.withAlpha(06),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

              if (isEmpty)
                Icon(Icons.add,
                    size: 20,
                    color: isHovering
                        ? FAColors.primaryColor
                        : FAColors.greyPrimary),
            ],
          ),
        ),
      );
    }

    // 🔹 Drag target (static — no setState, so no flicker)
    final target = DragTarget<DragPayload>(
      onWillAcceptWithDetails: (_) => true, // always accept for swap
      onAcceptWithDetails: (details) {
        final data = details.data;
        if (data.fromSlotIndex == slotIndex) return; // same-slot drop → ignore
        onDrop(slotIndex, data.creature, fromSlotIndex: data.fromSlotIndex);
      },
      builder: (context, candidates, rejects) {
        final isHovering = candidates.isNotEmpty;
        return baseCell(isHovering: isHovering);
      },
    );

    // Empty slot → not draggable
    if (isEmpty || isLoading) return target;

    // Occupied slot → draggable
    return Draggable<DragPayload>(
      data: DragPayload(creature: creature!, fromSlotIndex: slotIndex),
      dragAnchorStrategy: childDragAnchorStrategy,
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: _size,
          height: _size,
          child: _StableCreatureImage(creature: creature!),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: target),
      onDragEnd: (details) {
        if (!details.wasAccepted && onRemove != null) {
          onRemove!(slotIndex, creature!);
        }
      },
      child: target,
    );
  }
}

class _StableCreatureImage extends StatelessWidget {
  final FaCreature? creature;
  const _StableCreatureImage({this.creature});

  @override
  Widget build(BuildContext context) {
    final slot = context.findAncestorWidgetOfExactType<LoadoutSlot>();
    final c = creature ?? slot?.creature;
    if (c == null) return const SizedBox.shrink();

    final baseColor = c.rarity.getColor();
    return Container(
      key: ValueKey(c.id),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: baseColor, width: 1.5),
        color: baseColor.withAlpha(08),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
            color: baseColor.withAlpha(35),
          ),
        ],
      ),
      child: FAPadding.small(child: FaImage(c.image)),
    );
  }
}
