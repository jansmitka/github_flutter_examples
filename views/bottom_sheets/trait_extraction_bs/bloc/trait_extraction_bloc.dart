import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/database/items_collections.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/repositories/creatures_repository.dart';
import 'package:fantarise/src/domain/repositories/items_repository.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trait_extraction_event.dart';
part 'trait_extraction_state.dart';
part 'trait_extraction_bloc.freezed.dart';

class TraitExtractionBloc
    extends Bloc<TraitExtractionEvent, TraitExtractionState> {
  final _creaturesRepository = getIt<CreaturesRepository>();
  final _itemsRepository = getIt<ItemsRepository>();
  TraitExtractionBloc() : super(const TraitExtractionState()) {
    on<_Init>(_onInit);
    on<_SelectCreature>(_onSelectCreature);
    on<_ConfirmCreature>(_onConfirmCreature);
    on<_TapOnCreature>(_onTapOnCreature);
    on<_SelectTrait>(_onSelectTrait);
    on<_GoBack>(_onGoBack);
  }

  void _onInit(_Init event, Emitter<TraitExtractionState> emit) {
    emit(state.copyWith(
      isLoading: true,
      isConfirmLoading: false,
      isError: false,
      isDone: false,
      userId: event.userId,
      screenType: event.state,
      selectedCreature: null,
      selectedTrait: null,
      rawCreatures: [],
      creatures: [],
      availableTraits: [],
      extractor: event.extractor,
      newExtractor: null,
    ));

    final rawCreatures = event.rawCreatures;

    final availableTraitsSet = <CreatureTrait>{};
    for (final creature in rawCreatures) {
      final traits = creature.traits;
      for (var i = 0; i < traits.length; i++) {
        availableTraitsSet.add(traits[i]);
      }
    }
    final availableTraits = availableTraitsSet.toList(growable: false);

    availableTraits.sort((a, b) {
      final ai = a.rarity.index;
      final bi = b.rarity.index;
      if (bi != ai) return bi.compareTo(ai);
      return a.name.compareTo(b.name);
    });

    CreatureTrait? extractedTrait;
    List<FaCreature> filteredCreatures = const [];
    final extractorEffect = event.extractor.effect;
    if (extractorEffect?.isNotEmpty ?? false) {
      final rawTraitName = extractorEffect![FAItemsEffect.extractedTrait];
      if (rawTraitName is String && rawTraitName.isNotEmpty) {
        final candidate = CreatureTraitRegistry.find(rawTraitName);
        if (candidate != null && !candidate.isUnknown) {
          extractedTrait = candidate;
          final filtered = <FaCreature>[];
          for (final creature in rawCreatures) {
            final traits = creature.traits;
            var hasTrait = false;
            for (var i = 0; i < traits.length; i++) {
              if (traits[i] == extractedTrait) {
                hasTrait = true;
                break;
              }
            }
            if (!hasTrait) filtered.add(creature);
          }
          filtered.sort((a, b) => b.rarity.index.compareTo(a.rarity.index));
          filteredCreatures = filtered;
        }
      }
    }

    emit(state.copyWith(
      isLoading: false,
      isError: false,
      rawCreatures: rawCreatures,
      availableTraits: availableTraits,
      selectedTrait: extractedTrait,
      creatures: extractedTrait == null ? const [] : filteredCreatures,
    ));
  }

  Future<void> _onTapOnCreature(
      _TapOnCreature event, Emitter<TraitExtractionState> emit) async {
    final extractor = state.extractor;
    final selectedTrait = state.selectedTrait;
    final newExtractor = (extractor == null || selectedTrait == null)
        ? null
        : extractor.copyWith(
            itemId: '${extractor.itemId}_${selectedTrait.name}',
            amount: 1,
            image: extractor.image.endsWith('.png')
                ? '${extractor.image.substring(0, extractor.image.length - 4)}_filled.png'
                : '${extractor.image}_filled',
            effect: {
                FAItemsEffect.extractedTrait: selectedTrait.name,
              });

    emit(state.copyWith(
      selectedCreature:
          event.creature == state.selectedCreature ? null : event.creature,
      newExtractor: newExtractor,
    ));
  }

  Future<void> _onSelectCreature(
      _SelectCreature event, Emitter<TraitExtractionState> emit) async {
    TraitExtractuionScreenState newScreenState =
        TraitExtractuionScreenState.traitExtractionConfirmation;
    if (state.screenType ==
        TraitExtractuionScreenState.traitExtractionSelection) {
      newScreenState = TraitExtractuionScreenState.traitExtractionConfirmation;
    }

    if (state.screenType ==
        TraitExtractuionScreenState.traitIntegrationSelection) {
      newScreenState = TraitExtractuionScreenState.traitIntegrationConfirmation;
    }

    emit(state.copyWith(
      screenType: newScreenState,
    ));
  }

  Future<void> _onGoBack(
      _GoBack event, Emitter<TraitExtractionState> emit) async {
    TraitExtractuionScreenState newScreenState =
        TraitExtractuionScreenState.traitExtractionSelection;
    if (state.screenType ==
        TraitExtractuionScreenState.traitExtractionConfirmation) {
      newScreenState = TraitExtractuionScreenState.traitExtractionSelection;
    }

    if (state.screenType ==
        TraitExtractuionScreenState.traitIntegrationConfirmation) {
      newScreenState = TraitExtractuionScreenState.traitIntegrationSelection;
    }

    emit(state.copyWith(
      screenType: newScreenState,
    ));
  }

  Future<void> _onConfirmCreature(
      _ConfirmCreature event, Emitter<TraitExtractionState> emit) async {
    if (state.screenType ==
        TraitExtractuionScreenState.traitExtractionConfirmation) {
      emit(state.copyWith(
        isConfirmLoading: true,
        isError: false,
      ));
      if (state.selectedCreature != null &&
          state.selectedTrait != null &&
          state.extractor != null &&
          state.newExtractor != null) {
        final itemRemovalRes = await _itemsRepository.removeItemFromUser(
            state.userId, state.extractor!, 1);
        if (itemRemovalRes.isSuccess) {
          final traitRemovalRes =
              await _creaturesRepository.removeCreatureTrait(
                  state.userId, state.selectedCreature!, state.selectedTrait!);
          if (traitRemovalRes.isSuccess) {
            final res = await _itemsRepository.addItemToUser(
                state.userId, state.newExtractor!);
            if (res.isSuccess) {
              emit(state.copyWith(
                isError: false,
                isConfirmLoading: false,
                isDone: true,
              ));
            } else {
              emit(state.copyWith(
                isError: true,
                isConfirmLoading: false,
              ));
            }
          }
        }
      } else {
        emit(state.copyWith(
          isError: true,
          isConfirmLoading: false,
        ));
      }
    }

    if (state.screenType ==
        TraitExtractuionScreenState.traitIntegrationConfirmation) {
      emit(state.copyWith(
        isConfirmLoading: true,
        isError: false,
      ));
      if (state.selectedCreature != null &&
          state.selectedTrait != null &&
          state.extractor != null) {
        final itemRemovalRes = await _itemsRepository.removeItemFromUser(
            state.userId, state.extractor!, 1);
        if (itemRemovalRes.isSuccess) {
          final res = await _creaturesRepository.addCreatureTrait(
              state.userId, state.selectedCreature!, state.selectedTrait!);
          if (res.isSuccess) {
            emit(state.copyWith(
              isError: false,
              isConfirmLoading: false,
              isDone: true,
            ));
          } else {
            emit(state.copyWith(
              isError: true,
              isConfirmLoading: false,
            ));
          }
        }
      } else {
        emit(state.copyWith(
          isError: true,
          isConfirmLoading: false,
        ));
      }

      emit(state.copyWith(
        isConfirmLoading: false,
      ));
    }
  }

  Future<void> _onSelectTrait(
      _SelectTrait event, Emitter<TraitExtractionState> emit) async {
    final selectedTrait =
        state.selectedTrait == event.trait ? null : event.trait;
    final rawCreatures = state.rawCreatures;
    final List<FaCreature> creatures;
    if (selectedTrait == null) {
      creatures = rawCreatures;
    } else {
      final filtered = <FaCreature>[];
      for (final creature in rawCreatures) {
        final traits = creature.traits;
        for (var i = 0; i < traits.length; i++) {
          if (traits[i] == selectedTrait) {
            filtered.add(creature);
            break;
          }
        }
      }
      creatures = filtered;
    }

    emit(state.copyWith(
      selectedTrait: selectedTrait,
      selectedCreature: null,
      creatures: creatures,
    ));
  }
}
