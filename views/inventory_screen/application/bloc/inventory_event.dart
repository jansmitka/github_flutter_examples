part of 'inventory_bloc.dart';

@freezed
class InventoryEvent with _$InventoryEvent {
  const factory InventoryEvent.init(String userId, List<FaItem> rawItems) =
      _Init;
  const factory InventoryEvent.selectItem(FaItem? item) = _SelectItem;
  const factory InventoryEvent.changeSortType(InventorySort sortType) =
      _ChangeSortType;
  const factory InventoryEvent.filterByText(String text) = _FilterByText;
  const factory InventoryEvent.refetchInventory(List<FaItem> rawItems) =
      _RefetchInventory;
  const factory InventoryEvent.hatchEgg(
      FaItem egg, int userLimit, FaItem? incubator) = _HatchEgg;
  const factory InventoryEvent.learnBlueprint(FaItem blueprint) =
      _LearnBlueprint;
  const factory InventoryEvent.discoverMission(
      BuildContext context, FaItem mission, int userLimit) = _DiscoverMission;

  const factory InventoryEvent.addPotionToCreature(
          FaItem potion, FaLoadout loadout, FaCreature creature) =
      _AddPotionToCreature;
  const factory InventoryEvent.addEquipmentToCreature(
          FaItem equipment, FaLoadout loadout, FaCreature creature) =
      _AddEquipmentToCreature;
}
