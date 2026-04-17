part of 'loadout_bloc.dart';

@freezed
class LoadoutState with _$LoadoutState {
  const factory LoadoutState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default('') String userId,
    @Default(null) FaGameConfig? gameConfig,
    @Default(<FaCreature>[]) List<FaCreature> creatures,
    @Default(<FaCreature>[]) List<FaCreature> rawCreatures,
    @Default(null) FaCreature? selectedCreature,
    @Default(null) FaLoadout? loadout,
    @Default(CreatureSort.typeDsc) CreatureSort selectedSortType,
    @Default('') String filterText,
    @Default({}) Map<String, EffectiveStats> computedStats,
    @Default(0) double combatPower,
  }) = _LoadoutState;
}
