import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/database/items_collections.dart';
import 'package:fantarise/src/domain/models/fa_blueprint.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/blueprint_repository.dart';
import 'package:fantarise/src/domain/repositories/eggs_repository.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/loadout_repository.dart';
import 'package:fantarise/src/domain/repositories/missions_repository.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/game_engine/mission_calculator/mission_calculator.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/repositories/items_repository.dart';
import 'package:fantarise/src/services/enums/inventory_sort_enum.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';

part 'inventory_event.dart';
part 'inventory_state.dart';
part 'inventory_bloc.freezed.dart';

class InventoryBloc extends Bloc<InventoryEvent, InventoryState> {
  final _itemRepository = getIt<ItemsRepository>();
  final _loadoutRepostiory = getIt<LoadoutRepository>();
  final _eggsRepostiory = getIt<EggsRepository>();
  final _missionRepo = getIt<MissionsRepository>();
  final _blueprintRepository = getIt<BlueprintRepository>();
  final _configRepo = getIt<GameConfigRepository>();
  static const _prefsKeySort = 'inventory_sort';
  StreamSubscription<List<FaItem>>? _sub;

  InventoryBloc() : super(const InventoryState()) {
    on<_Init>(_onInit);
    on<_SelectItem>(_onSelectItem);
    on<_ChangeSortType>(_onChangeSortType);
    on<_FilterByText>(_onFilterByText);
    on<_HatchEgg>(_onHatchEgg);
    on<_RefetchInventory>(_onRefetchInventory);
    on<_AddPotionToCreature>(_onAddPotionToCreature);
    on<_AddEquipmentToCreature>(_onAddEquipmentToCreature);
    on<_DiscoverMission>(_onDiscoverMission);
    on<_LearnBlueprint>(_onLearnBlueprint);
  }

  Future<void> _onInit(_Init event, Emitter<InventoryState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
      userId: event.userId,
      gameConfig: _configRepo.getConfig(),
      selectedItem: null,
    ));

    // restore saved sort
    final prefs = await SharedPreferences.getInstance();
    final savedSortIndex = prefs.getInt(_prefsKeySort);
    final restoredSort = (savedSortIndex != null &&
            savedSortIndex >= 0 &&
            savedSortIndex < InventorySort.values.length)
        ? InventorySort.values[savedSortIndex]
        : state.selectedSortType;

    final hatchingCount =
        await _eggsRepostiory.getHatchingEggsCount(event.userId);
    final missionsCount =
        await _missionRepo.getDiscoveredMissionsCount(event.userId);

    final rawItems = event.rawItems;
    final hasIncubator =
        rawItems.any((item) => item.type == ItemType.incubator);
    final hasEggs = rawItems.any((item) => item.type == ItemType.egg);
    final visible = _derive(
      items: rawItems,
      sort: restoredSort,
      filter: state.filterText,
    );

    emit(state.copyWith(
      currentlyHatching: hatchingCount,
      currentMissions: missionsCount,
      isLoading: false,
      isError: false,
      rawItems: rawItems,
      items: visible,
      selectedSortType: restoredSort,
      hasIncubators: hasIncubator,
      hasEggs: hasEggs,
    ));
  }

  Future<void> _onRefetchInventory(
      _RefetchInventory event, Emitter<InventoryState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    final hatchingCount =
        await _eggsRepostiory.getHatchingEggsCount(state.userId);
    final missionsCount =
        await _missionRepo.getDiscoveredMissionsCount(state.userId);

    final rawItems = event.rawItems;
    final hasIncubator =
        rawItems.any((item) => item.type == ItemType.incubator);
    final hasEggs = rawItems.any((item) => item.type == ItemType.egg);
    final visible = _derive(
      items: rawItems,
      sort: state.selectedSortType,
      filter: state.filterText,
    );

    emit(state.copyWith(
      currentlyHatching: hatchingCount,
      currentMissions: missionsCount,
      isLoading: false,
      isError: false,
      rawItems: rawItems,
      items: visible,
      hasIncubators: hasIncubator,
      hasEggs: hasEggs,
    ));
  }

  void _onSelectItem(_SelectItem event, Emitter<InventoryState> emit) {
    emit(
      state.copyWith(
        selectedItem: state.selectedItem == event.item ? null : event.item,
      ),
    );
  }

  Future<void> _onChangeSortType(
      _ChangeSortType event, Emitter<InventoryState> emit) async {
    // Save to prefs
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKeySort, event.sortType.index);

    final next = _derive(
      items: state.rawItems,
      sort: event.sortType,
      filter: state.filterText,
    );
    emit(state.copyWith(
      selectedSortType: event.sortType,
      items: next,
    ));
  }

  void _onFilterByText(_FilterByText event, Emitter<InventoryState> emit) {
    final next = _derive(
      items: state.rawItems,
      sort: state.selectedSortType,
      filter: event.text,
    );
    emit(state.copyWith(
      filterText: event.text,
      items: next,
    ));
  }

  void _onHatchEgg(_HatchEgg event, Emitter<InventoryState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    final egg = state.gameConfig!.egg(event.egg.itemId);
    double timeInSec = egg!.hatchTimeMinutes * 60;

    if (event.incubator != null) {
      final incubatorDB = state.gameConfig!.item(event.incubator!.itemId);
      final percentageReduction = 1 -
          ((incubatorDB!.effect![FAItemsEffect.hatchTimeReduction] as int)
                  .toDouble() /
              100);
      timeInSec = timeInSec * percentageReduction;
    }

    Duration hatchDuration = Duration(seconds: timeInSec.floor());
    final hatchingEggsCount =
        await _eggsRepostiory.getHatchingEggsCount(state.userId);
    final missionsCount =
        await _missionRepo.getDiscoveredMissionsCount(state.userId);

    if (hatchingEggsCount < event.userLimit) {
      final result = await _eggsRepostiory.hatchEgg(
        state.userId,
        event.egg,
        hatchDuration,
        event.incubator,
      );

      if (result.isSuccess) {
        emit(state.copyWith(
          isLoading: false,
          isError: false,
          currentlyHatching: state.currentlyHatching,
          currentMissions: missionsCount,
          selectedItem: null,
        ));
      } else {
        emit(state.copyWith(
          isLoading: false,
          isError: true,
        ));
      }
    }
  }

  Future<void> _onAddPotionToCreature(
      _AddPotionToCreature event, Emitter<InventoryState> emit) async {
    emit(
      state.copyWith(
        isLoading: true,
        isError: false,
      ),
    );

    final potion = state.gameConfig!.item(event.potion.itemId)!;

    if (potion.battleEffects != null) {
      final result = await _loadoutRepostiory.addBattleEffectsToCreature(
        state.userId,
        event.loadout,
        event.creature,
        potion.battleEffects,
      );
      if (result.isError) {
        emit(
          state.copyWith(
            isLoading: false,
            isError: true,
          ),
        );
        return;
      }

      await _itemRepository.removeItemFromUser(
        state.userId,
        event.potion,
        1,
      );

      emit(
        state.copyWith(
          isLoading: false,
          isError: false,
          selectedItem: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          isLoading: false,
          isError: true,
        ),
      );
    }
  }

  Future<void> _onDiscoverMission(
      _DiscoverMission event, Emitter<InventoryState> emit) async {
    try {
      emit(
        state.copyWith(
          isLoading: true,
          isError: false,
        ),
      );
      final calculator = MissionCalculator(
        context: event.context,
        config: state.gameConfig!,
      );

      final mission = calculator.createMissionByRarity(
        event.mission.rarity,
      );

      calculator.printMission(mission);
      final result = await _missionRepo.createMission(state.userId, mission);

      if (result.isSuccess) {
        await _itemRepository.removeItemFromUser(
          state.userId,
          event.mission,
          1,
        );
      }

      emit(
        state.copyWith(
          isLoading: false,
          isError: false,
          selectedItem: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          isError: true,
          selectedItem: null,
        ),
      );
    }
  }

  Future<void> _onAddEquipmentToCreature(
      _AddEquipmentToCreature event, Emitter<InventoryState> emit) async {
    emit(
      state.copyWith(
        isLoading: true,
        isError: false,
      ),
    );

    final equipment = state.gameConfig!.item(event.equipment.itemId)!;

    if (equipment.battleEffects != null) {
      final result = await _loadoutRepostiory.addBattleEffectsToCreature(
        state.userId,
        event.loadout,
        event.creature,
        equipment.battleEffects,
      );
      if (result.isError) {
        emit(
          state.copyWith(
            isLoading: false,
            isError: true,
          ),
        );
        return;
      }

      await _itemRepository.removeItemFromUser(
        state.userId,
        event.equipment,
        1,
      );

      emit(
        state.copyWith(
          isLoading: false,
          isError: false,
          selectedItem: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          isLoading: false,
          isError: true,
        ),
      );
    }
  }

  Future<void> _onLearnBlueprint(
      _LearnBlueprint event, Emitter<InventoryState> emit) async {
    emit(
      state.copyWith(
        isLoading: true,
        isError: false,
      ),
    );

    final blueprint = FaBlueprint.fromItem(
      item: event.blueprint,
      config: state.gameConfig,
    );

    final result = await _blueprintRepository.learnBlueprint(
      state.userId,
      blueprint,
      event.blueprint,
    );

    if (result.isSuccess) {
      emit(
        state.copyWith(
          isLoading: false,
          isError: false,
          selectedItem: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          isLoading: false,
          isError: true,
        ),
      );
    }
  }

  List<FaItem> _derive({
    required List<FaItem> items,
    required InventorySort sort,
    required String filter,
  }) {
    // 1) start with a mutable copy
    List<FaItem> list = List<FaItem>.from(items);

    // 2) filter
    final q = filter.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list.where((it) {
        final name = it.name.toLowerCase();
        final desc = it.description.toLowerCase();
        final id = it.itemId.toLowerCase();
        final type = it.type.toString();
        final rarity = it.rarity.toString();
        return name.contains(q) ||
            desc.contains(q) ||
            id.contains(q) ||
            type.contains(q) ||
            rarity.contains(q);
      }).toList(); // already mutable
    }

    // 3) sort (on the mutable list)
    list.sort(_comparatorFor(sort));

    // 4) return a fresh list (mutable or wrap with unmodifiable if you want)
    return List<FaItem>.from(list);
  }

  Comparator<FaItem> _comparatorFor(InventorySort sort) {
    int rarityOrder(FaItem a) => a.rarity.index;
    int typeOrder(FaItem a) => a.type.index;
    int amount(FaItem a) => a.amount ?? 0;

    int cmpInt(int a, int b) => a.compareTo(b);

    switch (sort) {
      case InventorySort.typeAsc:
        return (a, b) {
          final primary = cmpInt(typeOrder(a), typeOrder(b));
          if (primary != 0) return primary;
          return cmpInt(rarityOrder(a), rarityOrder(b));
        };
      case InventorySort.typeDsc:
        return (a, b) {
          final primary = cmpInt(typeOrder(b), typeOrder(a));
          if (primary != 0) return primary;
          return cmpInt(rarityOrder(b), rarityOrder(a));
        };
      case InventorySort.rarityAsc:
        return (a, b) {
          final primary = cmpInt(rarityOrder(a), rarityOrder(b));
          if (primary != 0) return primary;
          return cmpInt(typeOrder(a), typeOrder(b));
        };
      case InventorySort.rarityDsc:
        return (a, b) {
          final primary = cmpInt(rarityOrder(b), rarityOrder(a));
          if (primary != 0) return primary;
          return cmpInt(typeOrder(b), typeOrder(a));
        };
      case InventorySort.amountAsc:
        return (a, b) {
          final primary = cmpInt(amount(a), amount(b));
          if (primary != 0) return primary;
          return cmpInt(rarityOrder(a), rarityOrder(b));
        };
      case InventorySort.amountDsc:
        return (a, b) {
          final primary = cmpInt(amount(b), amount(a));
          if (primary != 0) return primary;
          return cmpInt(rarityOrder(b), rarityOrder(a));
        };
    }
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
