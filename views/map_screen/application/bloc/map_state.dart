part of 'map_bloc.dart';

@freezed
class MapState with _$MapState {
  const factory MapState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default(false) bool isTraveling,
    @Default(null) FAUser? user,
    @Default(null) FaLoadout? loadout,
    @Default(null) FaGameConfig? gameConfig,
    @Default(null) FaMapGraph? mapGraph,
    @Default(null) FaMapNode? selectedNode,
    @Default(null) FaMapEdge? selectedEdge,
    @Default(null) int? totalTimeToTravelInSeconds,
    @Default(<FaMapEdge>[]) List<FaMapEdge> edgesToTravel,
    @Default(<FaItem>[]) List<FaItem> inventory,
    @Default(<FaItem>[]) List<FaItem> teleports,
    @Default(null) FaMapNode? travelsToNode,
  }) = _MapState;
}
