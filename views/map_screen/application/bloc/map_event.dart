part of 'map_bloc.dart';

@freezed
class MapEvent with _$MapEvent {
  const factory MapEvent.init(
    FAUser user,
    FaLoadout loadout,
    List<FaItem> inventory,
  ) = _Init;
  const factory MapEvent.userChanged(FAUser user) = _UserChanged;
  const factory MapEvent.loadoutChanged(FaLoadout loadout) = _LoadoutChanged;
  const factory MapEvent.inventoryChanged(List<FaItem> inventory) =
      _InventoryChanged;
  const factory MapEvent.setSelectedNode(FaMapNode? selectedNode) =
      _SetSelectedNode;
  const factory MapEvent.setSelectedEdge(FaMapEdge? selectedEdge) =
      _SetSelectedEdge;
  const factory MapEvent.unselect() = _Unselect;
  const factory MapEvent.travelToNode(FaMapNode selectedNode) = _TravelToNode;
  const factory MapEvent.teleportToNode() = _TeleportToNode;
  const factory MapEvent.finishTravel() = _FinishTravel;
}
