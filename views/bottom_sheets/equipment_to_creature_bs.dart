import 'package:collection/collection.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/components/loadout_collection_slot.dart';
import 'package:fantarise/src/widgetbook/containers/item_detail_container.dart';
import 'package:fantarise/src/widgetbook/dialogs/confirm_dialog.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class EquipmentToCreatureBS extends StatelessWidget {
  final FaItem equipment;
  final List<FaCreature> creatures;
  final bool isLoadoutPresent;
  const EquipmentToCreatureBS({
    super.key,
    required this.equipment,
    required this.creatures,
    required this.isLoadoutPresent,
  });

  void onTap(BuildContext context, FaCreature equipment, bool hasPotion) async {
    final navigator = Navigator.of(context);
    if (hasPotion) {
      final result = await showFAConfirmDialog(
        context,
        message: Loc.of(context).dialogConfirmOverwriteEquipment,
      );
      if (result) {
        navigator.pop(equipment);
      } else {
        navigator.pop(null);
      }
    } else {
      navigator.pop(equipment);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FAPadding.normalHorizontal(
      child: Column(
        children: [
          Text(
            Loc.of(context).bsAddPotionToCreatureNote,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontStyle: FontStyle.italic,
                ),
            textAlign: TextAlign.center,
          ),
          FAPadding.normalVertical(
            child: ItemDetailContainer(item: equipment),
          ),
          if (isLoadoutPresent)
            FAPadding.normalVertical(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: creatures.map((creature) {
                  final equipBuff = creature.battleEffects?.firstWhereOrNull(
                      (effect) =>
                          effect.effectOrigin == EffectOrigin.equipment);
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () =>
                            onTap(context, creature, equipBuff != null),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: equipBuff != null
                                ? FAColors.primaryColor.withAlpha(40)
                                : FAColors.greySecondary,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: equipBuff != null
                                  ? FAColors.primaryColor
                                  : FAColors.greyPrimary,
                            ),
                          ),
                          child: Center(
                            child: equipBuff != null
                                ? FaImage(
                                    equipBuff.image,
                                    width: 30,
                                    height: 30,
                                  )
                                : const Icon(
                                    Icons.add,
                                    color: FAColors.greyPrimary,
                                    size: 16,
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      SizedBox(
                        width: 55,
                        height: 55,
                        child: LoadoutCollectionSlot(
                          creature: creature,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          if (!isLoadoutPresent)
            Text(
              Loc.of(context).bsAddToCreatureLoadoutAway,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontStyle: FontStyle.italic,
                    color: FAColors.alertColor,
                  ),
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }
}
