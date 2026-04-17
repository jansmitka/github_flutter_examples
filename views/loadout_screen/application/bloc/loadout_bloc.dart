import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/loadout_repository.dart';
import 'package:fantarise/src/services/enums/creature_sort_enum.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/game_engine/creature_traits_activate.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'loadout_event.dart';
part 'loadout_state.dart';
part 'loadout_bloc.freezed.dart';

class LoadoutBloc extends Bloc<LoadoutEvent, LoadoutState> {
  final _loadoutRepository = getIt<LoadoutRepository>();
  final _configRepo = getIt<GameConfigRepository>();
  static const _prefsKeySort = 'loadout_sort';

  LoadoutBloc() : super(const LoadoutState()) {
    on<_Init>(_onInit);
    on<_SelectCreature>(_onSelectCreature);
    on<_ChangeSortType>(_onChangeSortType);
    on<_FilterByText>(_onFilterByText);
    on<_RefetchCollection>(_onRefetchCollection);
    on<_RefetchLoadout>(_onRefetchLoadout);
    on<_SetCreatureToSlotFromInventory>(_onSetCreatureToSlotFromInventory);
    on<_SetCreatureToSlotMove>(_onSetCreatureToSlotMove);
    on<_RemoveCreatureFromSlot>(_onRemoveCreatureFromSlot);
  }

  Future<void> _onInit(_Init event, Emitter<LoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
      userId: event.userId,
      gameConfig: _configRepo.getConfig(),
      selectedCreature: null,
    ));

    // restore saved sort
    final prefs = await SharedPreferences.getInstance();
    final savedSortIndex = prefs.getInt(_prefsKeySort);
    final restoredSort = (savedSortIndex != null &&
            savedSortIndex >= 0 &&
            savedSortIndex < CreatureSort.values.length)
        ? CreatureSort.values[savedSortIndex]
        : state.selectedSortType;

    final rawCreatures = event.rawCreatures;
    final visible = _derive(
      items: rawCreatures,
      sort: restoredSort,
      filter: state.filterText,
    );

    final effectiveStats =
        computeCreaturesEffectiveStats(event.loadout.creatures);
    final totalCP = computeCreaturesCombatPower(
      event.loadout.creatures,
      effectiveStats,
    );

    emit(state.copyWith(
      isLoading: false,
      isError: false,
      rawCreatures: rawCreatures,
      loadout: event.loadout,
      computedStats: effectiveStats,
      combatPower: totalCP,
      creatures: visible,
      selectedSortType: restoredSort,
    ));
  }

  Future<void> _onRefetchCollection(
      _RefetchCollection event, Emitter<LoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    final rawCreatures = event.rawCreatures;
    final visible = _derive(
      items: rawCreatures,
      sort: state.selectedSortType,
      filter: state.filterText,
    );

    emit(state.copyWith(
      isLoading: false,
      isError: false,
      rawCreatures: rawCreatures,
      creatures: visible,
    ));
  }

  Future<void> _onRefetchLoadout(
      _RefetchLoadout event, Emitter<LoadoutState> emit) async {
    final effectiveStats =
        computeCreaturesEffectiveStats(state.loadout!.creatures);
    final totalCP = computeCreaturesCombatPower(
      state.loadout!.creatures,
      effectiveStats,
    );

    emit(state.copyWith(
      loadout: event.loadout,
      computedStats: effectiveStats,
      combatPower: totalCP,
    ));
  }

  Future<void> _onSetCreatureToSlotFromInventory(
      _SetCreatureToSlotFromInventory event, Emitter<LoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    final creature = event.creature.copyWith(slotIndex: event.slotId);

    try {
      final result = await _loadoutRepository.setCreatureToSlot(
        state.userId,
        state.loadout!.id,
        creature,
      );
      if (result.isError) {
        throw StateError(result.errorCode ?? 'Failed to assign creature');
      }

      emit(state.copyWith(
        isLoading: false,
        isError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isError: true,
      ));
    }
  }

  Future<void> _onRemoveCreatureFromSlot(
      _RemoveCreatureFromSlot event, Emitter<LoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    try {
      final result = await _loadoutRepository.removeCreatureFromSlot(
        state.userId,
        state.loadout!.id,
        event.creature,
      );
      if (result.isError) {
        throw StateError(result.errorCode ?? 'Failed to remove creature');
      }

      emit(state.copyWith(
        isLoading: false,
        isError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isError: true,
      ));
    }
  }

  Future<void> _onSetCreatureToSlotMove(
      _SetCreatureToSlotMove event, Emitter<LoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    if (event.fromSlotIndex == event.slotId) {
      emit(state.copyWith(
        isLoading: false,
        isError: false,
      ));
      return;
    }

    final creature1 = event.creature.copyWith(slotIndex: event.slotId);

    FaCreature? creature2 = state.loadout!.creatures
        .firstWhereOrNull((c) => c.slotIndex == event.slotId);

    if (creature2 != null) {
      creature2 = creature2.copyWith(slotIndex: event.fromSlotIndex);
    }

    try {
      if (creature2 != null) {
        // Swap
        final result = await _loadoutRepository.swapCreaturesInSlots(
          state.userId,
          state.loadout!.id,
          creature1,
          creature2,
          event.fromSlotIndex,
          event.slotId,
        );
        if (result.isError) {
          throw StateError(result.errorCode ?? 'Failed to swap creatures');
        }
      } else {
        // Move
        final result = await _loadoutRepository.moveCreatureToSlot(
          state.userId,
          state.loadout!.id,
          creature1,
        );
        if (result.isError) {
          throw StateError(result.errorCode ?? 'Failed to move creature');
        }
      }

      emit(state.copyWith(
        isLoading: false,
        isError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isError: true,
      ));
    }
  }

  void _onSelectCreature(_SelectCreature event, Emitter<LoadoutState> emit) {
    emit(
      state.copyWith(
        selectedCreature:
            state.selectedCreature == event.creature ? null : event.creature,
      ),
    );
  }

  Future<void> _onChangeSortType(
      _ChangeSortType event, Emitter<LoadoutState> emit) async {
    // Save to prefs
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKeySort, event.sortType.index);

    final next = _derive(
      items: state.rawCreatures,
      sort: event.sortType,
      filter: state.filterText,
    );
    emit(state.copyWith(
      selectedSortType: event.sortType,
      creatures: next,
    ));
  }

  void _onFilterByText(_FilterByText event, Emitter<LoadoutState> emit) {
    final next = _derive(
      items: state.rawCreatures,
      sort: state.selectedSortType,
      filter: event.text,
    );
    emit(state.copyWith(
      filterText: event.text,
      creatures: next,
    ));
  }

  List<FaCreature> _derive({
    required List<FaCreature> items,
    required CreatureSort sort,
    required String filter,
  }) {
    // 1) start with a mutable copy
    List<FaCreature> list = List<FaCreature>.from(items);

    list = list
        .where((creature) =>
            creature.presentInLoadout == null ||
            creature.presentInLoadout!.isEmpty)
        .toList();

    // 2) filter
    final q = filter.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list.where((it) {
        final name = it.name.toLowerCase();
        final id = it.creatureId.toLowerCase();
        final type = it.type.toString();
        final rarity = it.rarity.toString();

        // collect all possible text representations of traits
        final traitStrings = it.traits.map((trait) {
          final id = trait.name.toLowerCase();
          final readable = trait.id.replaceAll('_', ' ').toLowerCase();
          return [id, readable];
        }).expand((e) => e); // flatten

        final matchesTrait = traitStrings.any((t) => t.contains(q));

        return name.contains(q) ||
            id.contains(q) ||
            type.contains(q) ||
            rarity.contains(q) ||
            matchesTrait;
      }).toList();
    }

    // 3) sort (on the mutable list)
    list.sort(_comparatorFor(sort));

    // 4) return a fresh list (mutable or wrap with unmodifiable if you want)
    return List<FaCreature>.from(list);
  }

  Comparator<FaCreature> _comparatorFor(CreatureSort sort) {
    int rarityOrder(FaCreature a) => a.rarity.index;
    int typeOrder(FaCreature a) => a.type.index;

    int cmpInt(int a, int b) => a.compareTo(b);

    switch (sort) {
      case CreatureSort.typeAsc:
        return (a, b) => cmpInt(typeOrder(a), typeOrder(b));
      case CreatureSort.typeDsc:
        return (a, b) => cmpInt(typeOrder(b), typeOrder(a));
      case CreatureSort.rarityAsc:
        return (a, b) => cmpInt(rarityOrder(a), rarityOrder(b));
      case CreatureSort.rarityDsc:
        return (a, b) => cmpInt(rarityOrder(b), rarityOrder(a));
    }
  }
}
