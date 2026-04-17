part of 'trait_extraction_bloc.dart';

@freezed
class TraitExtractionState with _$TraitExtractionState {
  const factory TraitExtractionState({
    @Default(false) bool isLoading,
    @Default(false) bool isConfirmLoading,
    @Default(false) bool isError,
    @Default(false) bool isDone,
    @Default('') String userId,
    @Default(TraitExtractuionScreenState.traitExtractionSelection)
    TraitExtractuionScreenState screenType,
    @Default(<FaCreature>[]) List<FaCreature> creatures,
    @Default(<FaCreature>[]) List<FaCreature> rawCreatures,
    @Default(<CreatureTrait>[]) List<CreatureTrait> availableTraits,
    @Default(null) FaCreature? selectedCreature,
    @Default(null) CreatureTrait? selectedTrait,
    @Default(null) FaItem? extractor,
    @Default(null) FaItem? newExtractor,
  }) = _TraitExtractionState;
}

enum TraitExtractuionScreenState {
  traitExtractionSelection,
  traitExtractionConfirmation,
  traitIntegrationSelection,
  traitIntegrationConfirmation,
}
