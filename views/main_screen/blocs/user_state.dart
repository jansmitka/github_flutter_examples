part of 'user_bloc.dart';

@freezed
class UserState with _$UserState {
  const factory UserState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default(false) bool missingUserInfo,
    @Default(false) bool userInitialLoaded,
    @Default(false) bool itemsInitialLoaded,
    @Default(false) bool creaturesInitialLoaded,
    @Default(false) bool loadoutInitialLoaded,
    FAUser? user,
    @Default(null) FaGameConfig? gameConfig,
    @Default(<FaItem>[]) List<FaItem> rawItems,
    @Default(<FaCreature>[]) List<FaCreature> rawCreatures,
    @Default(<FaBlueprint>[]) List<FaBlueprint> rawBlueprints,
    @Default(null) FaLoadout? activeLoadout,
    @Default(<CreatureTrait>[]) List<CreatureTrait> activeAwTraits,
  }) = _UserState;

  const UserState._();

  bool get allInitialLoaded =>
      userInitialLoaded &&
      itemsInitialLoaded &&
      creaturesInitialLoaded &&
      loadoutInitialLoaded;
}
