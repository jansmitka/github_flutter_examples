part of 'trait_extraction_bloc.dart';

@freezed
class TraitExtractionEvent with _$TraitExtractionEvent {
  const factory TraitExtractionEvent.init(
    String userId,
    List<FaCreature> rawCreatures,
    FaItem extractor,
    TraitExtractuionScreenState state,
  ) = _Init;
  const factory TraitExtractionEvent.selectCreature() = _SelectCreature;
  const factory TraitExtractionEvent.goBack() = _GoBack;
  const factory TraitExtractionEvent.confirmCreature() = _ConfirmCreature;
  const factory TraitExtractionEvent.selectTrait(CreatureTrait? trait) =
      _SelectTrait;
  const factory TraitExtractionEvent.tapOnCreature(FaCreature? creature) =
      _TapOnCreature;
}
