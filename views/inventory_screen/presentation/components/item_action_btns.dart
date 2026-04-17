import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/router/routes.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/choose_egg_bs.dart';
import 'package:fantarise/src/views/bottom_sheets/choose_incubator_bs.dart';
import 'package:fantarise/src/views/bottom_sheets/equipment_to_creature_bs.dart';
import 'package:fantarise/src/views/bottom_sheets/potion_to_creature_bs.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/bloc/trait_extraction_bloc.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/trait_extraction_bs.dart';
import 'package:fantarise/src/views/inventory_screen/application/bloc/inventory_bloc.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/dialogs/modal_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class ItemActionButtons extends StatelessWidget {
  final FaItem item; // FaItem
  final String userId;
  final List<CreatureTrait> activeTraits;
  const ItemActionButtons({
    super.key,
    required this.item,
    required this.userId,
    required this.activeTraits,
  });

  @override
  Widget build(BuildContext context) {
    switch (item.type) {
      case ItemType.chest:
        return ItemActionButtonsChest(
          item: item,
          userId: userId,
          activeTraits: activeTraits,
        );
      case ItemType.potion:
        return ItemActionButtonsPotion(
          item: item,
        );
      case ItemType.equipment:
        return ItemActionButtonsEquipment(
          item: item,
        );
      case ItemType.material:
        return ItemActionButtonsMaterial(
          item: item,
        );
      case ItemType.mission:
        return ItemActionButtonsMission(
          item: item,
        );
      case ItemType.egg:
        return ItemActionButtonsEgg(
          item: item,
        );
      case ItemType.incubator:
        return ItemActionButtonsIncubator(
          item: item,
        );
      case ItemType.blueprint:
        return ItemActionButtonBlueprint(
          item: item,
        );
      case ItemType.teleport:
        return ItemActionButtonTeleport(
          item: item,
        );
      case ItemType.extractor:
        return ItemActionButtonExtract(
          item: item,
        );
    }
  }
}

class ItemActionButtonExtract extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonExtract({super.key, required this.item});

  void extractorUseTap(BuildContext context) async {
    final userState = context.read<UserBloc>().state;
    final inventoryBloc = context.read<InventoryBloc>();
    if (userState.user?.userId != null) {
      final res = await showFABottomSheet<bool>(
        context: context,
        title: (item.effect?.isEmpty ?? true)
            ? Loc.of(context).bsTraitExtraction
            : Loc.of(context).bsTraitIntegration,
        builder: (context) => TraitExtractionBS(
          rawCreatures: userState.rawCreatures,
          userId: userState.user?.userId ?? '',
          extractor: item,
          state: (item.effect?.isEmpty ?? true)
              ? TraitExtractuionScreenState.traitExtractionSelection
              : TraitExtractuionScreenState.traitIntegrationSelection,
        ),
      );
      if (res == true) {
        inventoryBloc.add(const InventoryEvent.selectItem(null));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PrimaryTextButton(
          label: Loc.of(context).use,
          isExpanded: false,
          onTap: () => extractorUseTap(context),
        ),
      ],
    );
  }
}

class ItemActionButtonTeleport extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonTeleport({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final userState = context.read<UserBloc>().state;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PrimaryTextButton(
          label: Loc.of(context).itemActionBtnLabelMap,
          isExpanded: false,
          onTap: () => {
            context
                .read<InventoryBloc>()
                .add(const InventoryEvent.selectItem(null)),
            getIt<NavigationService>().navigateTo(
              Routes.mapScreen,
              arguments: {
                'user': userState.user!,
                'loadout': userState.activeLoadout!,
                'inventory': userState.rawItems,
              },
            ),
          },
        ),
      ],
    );
  }
}

class ItemActionButtonsChest extends StatelessWidget {
  final FaItem item; // FaItem
  final String userId;
  final List<CreatureTrait> activeTraits;
  const ItemActionButtonsChest(
      {super.key,
      required this.item,
      required this.userId,
      required this.activeTraits});

  @override
  Widget build(BuildContext context) {
    final navigator = getIt<NavigationService>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PrimaryTextButton(
          label: Loc.of(context).inventoryScreenItemActionBtnOpen,
          onTap: () => navigator.navigateTo(
            Routes.openChestScreem,
            arguments: {
              'userId': userId,
              'chest': item,
              'activeTraits': activeTraits,
            },
          ),
        ),
      ],
    );
  }
}

class ItemActionButtonsPotion extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonsPotion({super.key, required this.item});

  void potionUseTapped(BuildContext context, FaItem potion) async {
    final userBloc = context.read<UserBloc>();
    final inventoryBloc = context.read<InventoryBloc>();
    final loadout = userBloc.state.activeLoadout!;
    final creatures = loadout.creatures;

    final result = await showFABottomSheet<FaCreature?>(
      context: context,
      title: Loc.of(context).bsAddPotionToCreatureTitle,
      builder: (context) => PotionToCreatureBS(
        potion: potion,
        creatures: creatures,
        isLoadoutPresent: loadout.isPresent,
      ),
    );

    if (result != null) {
      inventoryBloc
          .add(InventoryEvent.addPotionToCreature(potion, loadout, result));
      if (potion.amount! < 2) {
        inventoryBloc.add(const InventoryEvent.selectItem(null));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PrimaryTextButton(
          label: Loc.of(context).use,
          onTap: () => potionUseTapped(
            context,
            item,
          ),
        ),
      ],
    );
  }
}

class ItemActionButtonsEquipment extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonsEquipment({super.key, required this.item});

  void equipmentUseTapped(BuildContext context, FaItem equipment) async {
    final userBloc = context.read<UserBloc>();
    final inventoryBloc = context.read<InventoryBloc>();
    final loadout = userBloc.state.activeLoadout!;
    final creatures = loadout.creatures;

    final result = await showFABottomSheet<FaCreature?>(
      context: context,
      title: Loc.of(context).bsAddPotionToCreatureTitle,
      builder: (context) => EquipmentToCreatureBS(
        equipment: equipment,
        creatures: creatures,
        isLoadoutPresent: loadout.isPresent,
      ),
    );

    if (result != null) {
      inventoryBloc.add(
          InventoryEvent.addEquipmentToCreature(equipment, loadout, result));
      if (equipment.amount! < 2) {
        inventoryBloc.add(const InventoryEvent.selectItem(null));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PrimaryTextButton(
          label: Loc.of(context).use,
          onTap: () => equipmentUseTapped(
            context,
            item,
          ),
        ),
      ],
    );
  }
}

class ItemActionButtonBlueprint extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonBlueprint({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final blueprints = context.read<UserBloc>().state.rawBlueprints;

    final canLearn =
        !blueprints.any((blueprint) => blueprint.blueprintId == item.itemId);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (canLearn)
          PrimaryTextButton(
              label: 'Learn',
              onTap: () => context
                  .read<InventoryBloc>()
                  .add(InventoryEvent.learnBlueprint(item))),
        if (!canLearn)
          Text(
            Loc.of(context).itemActionBtnsDescriptionAlreadyLearnedBlueprint,
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: FAColors.alertColor,
                  fontStyle: FontStyle.italic,
                ),
          ),
      ],
    );
  }
}

class ItemActionButtonsMaterial extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonsMaterial({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class ItemActionButtonsMission extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonsMission({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final currentMissions = context.read<InventoryBloc>().state.currentMissions;
    final missionsLimit = context.read<UserBloc>().state.user!.missionsLimit;
    final canDiscover = currentMissions < missionsLimit;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (canDiscover)
          PrimaryTextButton(
              label: 'Discover',
              onTap: () => context.read<InventoryBloc>().add(
                  InventoryEvent.discoverMission(
                      context, item, missionsLimit))),
        if (!canDiscover)
          Text(
            'Discovered $currentMissions/$missionsLimit missions',
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: FAColors.alertColor,
                  fontStyle: FontStyle.italic,
                ),
          ),
      ],
    );
  }
}

class ItemActionButtonsEgg extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonsEgg({super.key, required this.item});

  void eggHatchingTapped(BuildContext context, FaItem egg, int hatchingLimit,
      bool hasIncubator) async {
    final bloc = context.read<InventoryBloc>();

    if (hasIncubator) {
      final incubators =
          bloc.state.items.where((i) => i.type == ItemType.incubator).toList();
      final result = await showFABottomSheet<IncubatorReturn>(
        context: context,
        title: Loc.of(context).bsChooseIncubatorTitle,
        builder: (context) => ChooseIncubatorBS(
          incubators: incubators,
          egg: egg,
          hatchingLimit: hatchingLimit,
        ),
      );
      if (result == null) {
        return;
      }
      if (result.flag ?? false) {
        bloc.add(
          InventoryEvent.hatchEgg(
            egg,
            hatchingLimit,
            null,
          ),
        );
      }
      if (result.item != null) {
        bloc.add(
          InventoryEvent.hatchEgg(
            egg,
            hatchingLimit,
            result.item,
          ),
        );
      }
    } else {
      bloc.add(
        InventoryEvent.hatchEgg(
          egg,
          hatchingLimit,
          null,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentlyHatching =
        context.read<InventoryBloc>().state.currentlyHatching;
    final hatchingLimit =
        context.read<UserBloc>().state.user!.eggsHatchingLimit;
    final canHatch = currentlyHatching < hatchingLimit;
    final hasIncubator = context.read<InventoryBloc>().state.hasIncubators;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (canHatch)
          PrimaryTextButton(
            label: 'Hatch',
            onTap: () => eggHatchingTapped(
              context,
              item,
              hatchingLimit,
              hasIncubator,
            ),
          ),
        if (!canHatch)
          Text(
            'Hatching $currentlyHatching/$hatchingLimit eggs',
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: FAColors.alertColor,
                  fontStyle: FontStyle.italic,
                ),
          ),
      ],
    );
  }
}

class ItemActionButtonsIncubator extends StatelessWidget {
  final FaItem item;
  const ItemActionButtonsIncubator({super.key, required this.item});

  void incubatorUseTapped(
    BuildContext context,
    FaItem incubator,
    int hatchingLimit,
  ) async {
    final bloc = context.read<InventoryBloc>();

    final eggs = bloc.state.items.where((i) => i.type == ItemType.egg).toList();
    final result = await showFABottomSheet<IncubatorReturn>(
      context: context,
      title: Loc.of(context).bsChooseIncubatorTitle,
      builder: (context) => ChooseEggBS(
        eggs: eggs,
        incubator: incubator,
      ),
    );
    if (result == null) {
      return;
    }
    if (result.item != null) {
      bloc.add(
        InventoryEvent.hatchEgg(
          result.item!,
          hatchingLimit,
          incubator,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentlyHatching =
        context.read<InventoryBloc>().state.currentlyHatching;
    final hatchingLimit =
        context.read<UserBloc>().state.user!.eggsHatchingLimit;
    final canHatch = currentlyHatching < hatchingLimit;
    final hasEggs = context.read<InventoryBloc>().state.hasEggs;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!hasEggs)
          Text(
            Loc.of(context).itemActionBtnsDescriptionNoAvailableEggs,
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: FAColors.alertColor,
                  fontStyle: FontStyle.italic,
                ),
          ),
        if (hasEggs && canHatch)
          PrimaryTextButton(
            label: Loc.of(context).use,
            onTap: () => incubatorUseTapped(
              context,
              item,
              hatchingLimit,
            ),
          ),
        if (hasEggs && !canHatch)
          Text(
            'Hatching $currentlyHatching/$hatchingLimit eggs',
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: FAColors.alertColor,
                  fontStyle: FontStyle.italic,
                ),
          ),
      ],
    );
  }
}
