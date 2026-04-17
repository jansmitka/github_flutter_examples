import 'package:fantarise/src/domain/database/items_collections.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/widgetbook/chips/trait_chip.dart';
import 'package:fantarise/src/widgetbook/containers/item_effects_describer.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class ItemDetailBs extends StatelessWidget {
  final FaItem item;
  const ItemDetailBs({
    super.key,
    required this.item,
  });

  CreatureTrait? _resolveExtractedTrait(Map<String, dynamic>? effect) {
    if (effect == null || effect.isEmpty) return null;
    final rawTraitName = effect[FAItemsEffect.extractedTrait];
    if (rawTraitName is! String || rawTraitName.isEmpty) return null;
    final trait = CreatureTraitRegistry.find(rawTraitName);
    if (trait == null || trait.isUnknown) return null;
    return trait;
  }

  @override
  Widget build(BuildContext context) {
    final extractedTrait = _resolveExtractedTrait(item.effect);
    return Column(
      children: [
        FAPadding.normalVertical(
          child: FaImage(item.image, width: 150, height: 150),
        ),
        Text(
          item.name,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
        Text(
          item.type.toString().split('.').last,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontStyle: FontStyle.italic,
              ),
        ),
        const SizedBox(
          height: 4,
        ),
        Text(
          (item.rarity.toString().split('.').last),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: item.rarity.getColor(),
                fontWeight: FontWeight.bold,
              ),
        ),
        if (item.type == ItemType.extractor && extractedTrait != null)
          FAPadding.smallVertical(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text(
                      Loc.of(context).contains,
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                    ),
                    CreatureTraitChip(trait: extractedTrait),
                  ],
                ),
              ],
            ),
          ),
        if (item.type == ItemType.equipment || item.type == ItemType.potion)
          FAPadding.normalVertical(
            child: ItemEffectsDescriber(item: item),
          ),
      ],
    );
  }
}
