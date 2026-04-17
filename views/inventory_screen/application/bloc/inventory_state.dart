part of 'inventory_bloc.dart';

@freezed
class InventoryState with _$InventoryState {
  const factory InventoryState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default('') String userId,
    @Default(null) FaGameConfig? gameConfig,
    @Default(<FaItem>[]) List<FaItem> items,
    @Default(<FaItem>[]) List<FaItem> rawItems,
    @Default(null) FaItem? selectedItem,
    @Default(InventorySort.typeDsc) InventorySort selectedSortType,
    @Default('') String filterText,
    @Default(0) int currentlyHatching,
    @Default(0) int currentMissions,
    @Default(false) bool hasIncubators,
    @Default(false) bool hasEggs,
  }) = _InventoryState;
}
