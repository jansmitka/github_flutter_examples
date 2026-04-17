part of 'crafting_bloc.dart';

@freezed
class CraftingEvent with _$CraftingEvent {
  const factory CraftingEvent.init(
      String userId, List<CreatureTrait> activeTraits) = _Init;
  const factory CraftingEvent.blueprintsChanged(List<FaBlueprint> blueprints) =
      _BlueprintsChanged;
  const factory CraftingEvent.inventoryChanged(List<FaItem> items) =
      _InventoryChanged;
  const factory CraftingEvent.userChanged(FAUser user) = _UserChanged;
  const factory CraftingEvent.craftItem(FaBlueprint blueprint) = _CraftItem;
}
