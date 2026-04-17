import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_blueprint.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/repositories/blueprint_repository.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/items_repository.dart';
import 'package:fantarise/src/domain/repositories/user_reporitory.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/game_engine/traits_calculator/traits_calculator.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'crafting_event.dart';
part 'crafting_state.dart';
part 'crafting_bloc.freezed.dart';

class CraftingBloc extends Bloc<CraftingEvent, CraftingState> {
  final _configRepo = getIt<GameConfigRepository>();
  final _blueprintRepository = getIt<BlueprintRepository>();
  final _userRepository = getIt<UserRepository>();
  final _itemsRepository = getIt<ItemsRepository>();
  final Random _rng = Random();

  StreamSubscription<List<FaBlueprint>>? _blueprintSub;
  StreamSubscription<List<FaItem>>? _invSub;
  StreamSubscription<FAUser>? _userSub;

  CraftingBloc() : super(const CraftingState()) {
    on<_Init>(_onInit);
    on<_BlueprintsChanged>(_onBlueprintsChanged);
    on<_UserChanged>(_onUserChanged);
    on<_InventoryChanged>(_onInventoryChanged);
    on<_CraftItem>(_onCraftItem);
  }

  void resetCraftingResult() {
    if (state.craftingSucceded == null) return;
    emit(state.copyWith(craftingSucceded: null));
  }

  Future<void> _onInit(_Init event, Emitter<CraftingState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
      craftingSucceded: null,
      gameConfig: _configRepo.getConfig(),
      successRateMod: 0.0,
    ));

    final filtered = filterCratureTraitsByStats(
        event.activeTraits, [TraitStat.craftingSuccess]);

    emit(state.copyWith(
      activeCraftingTraits: filtered,
    ));

    var successRateMod = 0.0;
    for (final trait in filtered) {
      final mods = trait.mods;
      for (final mod in mods) {
        if (mod.stat == TraitStat.craftingSuccess) {
          successRateMod += mod.value;
        }
      }
    }
    emit(state.copyWith(successRateMod: successRateMod));

    await _blueprintSub?.cancel();
    await _userSub?.cancel();
    await _invSub?.cancel();

    _blueprintSub = _blueprintRepository
        .getBlueprintsStream(event.userId)
        .listen(
            (blueprints) => add(CraftingEvent.blueprintsChanged(blueprints)));

    _invSub = _itemsRepository
        .getUserItemsByTypeStream(event.userId, ItemType.material)
        .listen((items) => add(CraftingEvent.inventoryChanged(items)));

    _userSub = _userRepository
        .getUserStream(event.userId)
        .listen((user) => add(CraftingEvent.userChanged(user)));

    emit(state.copyWith(
      isLoading: false,
      isError: false,
    ));
  }

  Future<void> _onBlueprintsChanged(
      _BlueprintsChanged event, Emitter<CraftingState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      blueprints: event.blueprints,
    ));
  }

  Future<void> _onInventoryChanged(
      _InventoryChanged event, Emitter<CraftingState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      inventory: event.items,
    ));
  }

  Future<void> _onUserChanged(
      _UserChanged event, Emitter<CraftingState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      user: event.user,
    ));
  }

  Future<void> _onCraftItem(
      _CraftItem event, Emitter<CraftingState> emit) async {
    emit(state.copyWith(
      isCraftingLoading: true,
      isError: false,
      craftingSucceded: null,
    ));

    final userId = state.user?.userId;
    if (userId == null) {
      emit(state.copyWith(
        isCraftingLoading: false,
        isError: true,
      ));
      return;
    }

    final totalSuccessRate = event.blueprint.successRate + state.successRateMod;
    final craftingSucceeded = _rng.nextDouble() < totalSuccessRate;

    final inventoryByItemId = <String, FaItem>{};
    for (final item in state.inventory) {
      inventoryByItemId.putIfAbsent(item.itemId, () => item);
    }

    for (final itemNeeded in event.blueprint.itemsNeeded) {
      final amount = itemNeeded.amount ?? 0;
      if (amount <= 0) continue;
      final inventoryItem = inventoryByItemId[itemNeeded.itemId];
      if (inventoryItem == null) continue;
      await _itemsRepository.removeItemFromUser(userId, inventoryItem, amount);
    }

    final emberstoneCost = event.blueprint.emberstoneCost;
    if (emberstoneCost > 0) {
      await _itemsRepository.removeEmberstone(userId, emberstoneCost);
    }

    if (craftingSucceeded) {
      final resultItem = event.blueprint.resultItem;
      final normalizedResultItem = (resultItem.amount ?? 0) <= 0
          ? resultItem.copyWith(amount: 1)
          : resultItem;
      await _itemsRepository.addItemToUser(
        userId,
        normalizedResultItem,
      );
    }

    emit(state.copyWith(
      isCraftingLoading: false,
      isError: false,
      craftingSucceded: craftingSucceeded,
    ));
  }

  @override
  Future<void> close() async {
    await _blueprintSub?.cancel();
    await _userSub?.cancel();
    await _invSub?.cancel();
    return super.close();
  }
}
