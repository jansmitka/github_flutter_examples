part of 'loadout_bloc.dart';

@freezed
class LoadoutEvent with _$LoadoutEvent {
  const factory LoadoutEvent.init(
    String userId,
    List<FaCreature> rawCreatures,
    FaLoadout loadout,
  ) = _Init;
  const factory LoadoutEvent.selectCreature(FaCreature? creature) =
      _SelectCreature;
  const factory LoadoutEvent.changeSortType(CreatureSort sortType) =
      _ChangeSortType;
  const factory LoadoutEvent.filterByText(String text) = _FilterByText;
  const factory LoadoutEvent.refetchCollection(List<FaCreature> rawCreatures) =
      _RefetchCollection;
  const factory LoadoutEvent.refetchLoadout(FaLoadout loadout) =
      _RefetchLoadout;
  const factory LoadoutEvent.setCreatureToSlotFromInventory(
      FaCreature creature, int slotId) = _SetCreatureToSlotFromInventory;
  const factory LoadoutEvent.setCreatureToSlotMove(
          FaCreature creature, int slotId, int fromSlotIndex) =
      _SetCreatureToSlotMove;
  const factory LoadoutEvent.removeCreatureFromSlot(
      FaCreature creature, int slotId) = _RemoveCreatureFromSlot;
}
