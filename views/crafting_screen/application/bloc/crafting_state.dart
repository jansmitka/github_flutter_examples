part of 'crafting_bloc.dart';

@freezed
class CraftingState with _$CraftingState {
  const factory CraftingState({
    @Default(false) bool isLoading,
    @Default(false) bool isCraftingLoading,
    @Default(false) bool isError,
    @Default(null) bool? craftingSucceded,
    @Default(null) FAUser? user,
    @Default(null) FaGameConfig? gameConfig,
    @Default(<FaBlueprint>[]) List<FaBlueprint> blueprints,
    @Default(<CreatureTrait>[]) List<CreatureTrait> activeCraftingTraits,
    @Default(<FaItem>[]) List<FaItem> inventory,
    @Default(0.0) double successRateMod,
  }) = _CraftingState;
}
