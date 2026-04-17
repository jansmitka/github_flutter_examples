import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/database/items_collections.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/item_detail_bs.dart';
import 'package:fantarise/src/views/inventory_screen/application/bloc/inventory_bloc.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/components/item_action_btns.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/widgets/inventory_widgets.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:fantarise/src/widgetbook/chips/trait_chip.dart';
import 'package:fantarise/src/widgetbook/dialogs/modal_bottom_sheet.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemDetailPanel extends StatelessWidget {
  final String userId;
  final VoidCallback onClose;
  final double maxWidth;

  const ItemDetailPanel({
    super.key,
    required this.userId,
    required this.onClose,
    required this.maxWidth,
  });

  CreatureTrait? _resolveExtractedTrait(Map<String, dynamic>? effect) {
    if (effect == null || effect.isEmpty) return null;
    final rawTraitName = effect[FAItemsEffect.extractedTrait];
    if (rawTraitName is! String || rawTraitName.isEmpty) return null;
    final trait = CreatureTraitRegistry.find(rawTraitName);
    if (trait == null || trait.isUnknown) return null;
    return trait;
  }

  void showItemDetail(BuildContext context, FaItem item) async {
    await showFABottomSheet<void>(
      context: context,
      title: Loc.of(context).itemDetailBsTitle,
      builder: (context) => ItemDetailBs(
        item: item,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // limit panel width a bit for big screens
    final contentWidth = maxWidth.clamp(0, 720.0);
    final activeTraits = context.read<UserBloc>().state.activeAwTraits;

    return BlocBuilder<InventoryBloc, InventoryState>(
      builder: (context, state) {
        if (state.selectedItem == null) {
          return const SizedBox.shrink();
        }
        final col = state.selectedItem!.rarity.getColor();
        final extractedTrait =
            _resolveExtractedTrait(state.selectedItem!.effect);
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              width: contentWidth.toDouble(),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border:
                    Border.all(color: col.withValues(alpha: 0.5), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 16,
                    spreadRadius: 2,
                    color: col.withValues(alpha: 0.25),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Item art
                      GestureDetector(
                        onTap: () => showItemDetail(
                          context,
                          state.selectedItem!,
                        ),
                        child: Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: col.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child:
                              ItemImage(imagePath: state.selectedItem!.image),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // name/rarity (fallbacks if fields not present)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    state.selectedItem!.name,
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge!
                                        .copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                ),
                                Text(
                                  state.selectedItem!.amount! > 1
                                      ? " x${state.selectedItem!.amount}"
                                      : "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge!
                                      .copyWith(
                                        color: FAColors.primaryColor,
                                      ),
                                ),
                              ],
                            ),
                            // const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  (state.selectedItem!.rarity
                                      .toString()
                                      .split('.')
                                      .last),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(color: col),
                                ),
                                Text(
                                  (state.selectedItem!.type
                                      .toString()
                                      .split('.')
                                      .last),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(fontStyle: FontStyle.italic),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),
                            Text(
                              state.selectedItem!.description,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (state.selectedItem!.type == ItemType.extractor &&
                      extractedTrait != null)
                    FAPadding.smallVertical(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Column(
                            children: [
                              Text(
                                Loc.of(context).contains,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(
                                      fontStyle: FontStyle.italic,
                                    ),
                              ),
                              CreatureTraitChip(trait: extractedTrait),
                            ],
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 12),
                  if ((state.selectedItem!.amount ?? 0) > 0)
                    ItemActionButtons(
                      item: state.selectedItem!,
                      userId: userId,
                      activeTraits: activeTraits,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
