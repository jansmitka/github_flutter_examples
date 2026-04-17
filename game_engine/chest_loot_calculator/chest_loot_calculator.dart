// lib/src/services/helpers/chest_loot_calculator.dart
import 'dart:math';

import 'package:fantarise/src/domain/database/items_collections.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creature_traits.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_chest.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loot_pool_item.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:flutter/material.dart';

class ChestLootCalculator {
  final FaGameConfig _config;
  final Random _rng;

  ChestLootCalculator({
    required FaGameConfig config,
    Random? rng,
  })  : _config = config,
        _rng = rng ?? Random.secure();

  List<FaItem> rollLoot({
    required FaChest chest,
    int times = 1,
    List<CreatureTrait> activeTraits = const [],
  }) {
    final totals = rollLootRaw(
      chest: chest,
      times: times,
      activeTraits: activeTraits,
    );

    return totals.entries
        .map((e) {
          final item = _config.item(e.key);
          if (item == null) return null;
          return item.copyWith(amount: e.value);
        })
        .whereType<FaItem>()
        .toList();
  }

  Map<String, int> rollLootRaw({
    required FaChest chest,
    int times = 1,
    List<CreatureTrait> activeTraits = const [],
  }) {
    final Map<String, int> totals = {};

    // Apply trait multipliers to weights
    final boostedPool = _applyTraitWeightBoosts(
      chest.pool,
      activeTraits,
    );

    times = times * chest.rolls;

    for (var i = 0; i < times; i++) {
      final picked = _pickWeighted(boostedPool);
      final qty = _rollAmount(
        picked,
        activeTraits,
      );
      totals.update(picked.itemId, (v) => v + qty, ifAbsent: () => qty);
    }

    return totals;
  }

  // Applies chestEggBoost traits to modify weights.
  List<FaLootPoolItem> _applyTraitWeightBoosts(
    List<FaLootPoolItem> pool,
    List<CreatureTrait> traits,
  ) {
    // Extract boosts from traits
    final chestBoostMods = traits
        .map((t) => t.mods)
        .whereType<List<StatModifier>>()
        .expand((mods) => mods)
        .where((m) => m.stat == TraitStat.chestEggBoost)
        .toList();

    if (chestBoostMods.isEmpty) return pool;

    // Sum boosts as total multiplier
    // e.g. +0.02 + 0.01 = +0.03
    final double totalBoost =
        chestBoostMods.fold(0.0, (sum, m) => sum + m.value);

    final newPool = _applyRarityBoost(
      pool,
      totalBoost,
    );

    printLootPoolChances(pool);
    printLootPoolChances(newPool);

    return newPool;
  }

  List<FaLootPoolItem> _applyRarityBoost(
    List<FaLootPoolItem> pool,
    double totalBoost, // e.g. 0.02 = +2 percentage points total
  ) {
    if (totalBoost <= 0 || pool.isEmpty) return pool;

    // 1) Attach item + rarityIndex to each pool entry
    //    (assumes enum order is weakest -> strongest)
    final enriched = <_PoolEntry>[];

    for (final p in pool) {
      final item = _config.item(p.itemId);
      if (item == null || p.weight <= 0) continue;

      final rarityIndex = item.rarity.index; // or custom rank if needed

      enriched.add(_PoolEntry(
        poolItem: p,
        rarityIndex: rarityIndex,
      ));
    }

    if (enriched.isEmpty) return pool;

    // 2) Find highest rarity present
    final maxRarityIndex =
        enriched.map((e) => e.rarityIndex).reduce((a, b) => a > b ? a : b);

    final top = enriched.where((e) => e.rarityIndex == maxRarityIndex).toList();
    final lower =
        enriched.where((e) => e.rarityIndex != maxRarityIndex).toList();

    // If no lower items -> nothing to redistribute, so do nothing
    if (lower.isEmpty) return pool;

    // 3) Compute current probabilities
    final totalWeight =
        enriched.fold<int>(0, (sum, e) => sum + e.poolItem.weight);

    if (totalWeight <= 0) return pool;

    double probOf(_PoolEntry e) => e.poolItem.weight / totalWeight;

    final pTopSum = top.fold<double>(0.0, (s, e) => s + probOf(e));
    final pLowerSum = 1.0 - pTopSum;

    if (pLowerSum <= 0) return pool;

    // Clamp boost so we never make lower band negative
    final boost = totalBoost.clamp(0.0, pLowerSum);

    // New total prob mass for each band
    final pLowerSumNew = pLowerSum - boost;

    // 4) Assign new probabilities
    final int topCount = top.length;
    final double perTopBoost = boost / topCount;

    // Top rarity: equal boost for each
    final Map<String, double> newProb = {};

    for (final e in top) {
      final oldP = probOf(e);
      final p = oldP + perTopBoost;
      newProb[e.poolItem.itemId] = p;
    }

    // Lower rarities: scale down proportionally
    final scaleLower = pLowerSumNew / pLowerSum;
    for (final e in lower) {
      final oldP = probOf(e);
      final p = oldP * scaleLower;
      newProb[e.poolItem.itemId] = p;
    }

    // 5) Convert back to integer weights, preserving totalWeight
    final List<FaLootPoolItem> result = [];

    for (final e in enriched) {
      final p = newProb[e.poolItem.itemId] ?? probOf(e);
      int newW = (p * totalWeight).round();
      if (newW < 1) newW = 1; // avoid zero-weight entries
      result.add(e.poolItem.copyWith(weight: newW));
    }

    return result;
  }

  // ---------------------------------------------------------------------------
  // INTERNAL HELPERS
  // ---------------------------------------------------------------------------

  FaLootPoolItem _pickWeighted(List<FaLootPoolItem> pool) {
    final totalWeight = pool.fold<int>(0, (sum, it) => sum + it.weight);
    var r = _rng.nextInt(totalWeight);

    for (final it in pool) {
      if (r < it.weight) return it;
      r -= it.weight;
    }
    return pool.last;
  }

  int _rollAmount(
    FaLootPoolItem p,
    List<CreatureTrait> traits,
  ) {
    final lo = p.minAmount ?? 1;
    final hi = p.maxAmount ?? lo;
    if (hi <= lo) return lo;
    int rolledAmount = lo + _rng.nextInt(hi - lo + 1);

    debugPrint('---item id: ${p.itemId}');
    final item = _config.item(p.itemId)!;

    // enhance byt item type
    if (item.itemId == FAItemsID.emberstone) {
      final activeEmberstoneEnhancers = getActiveTraitType(
        traits,
        type: TraitStat.emberstoneDrops,
        scope: TraitScope.account,
      );
      final combinedEmberstoneBoost = getCombinedEffectValueOfTraits(
        activeEmberstoneEnhancers,
        type: TraitStat.emberstoneDrops,
      );
      final newAmount = (rolledAmount * (1 + combinedEmberstoneBoost)).round();
      printAmountChances(item.itemId, rolledAmount, newAmount);
      rolledAmount = newAmount;
    }

    if (item.type == ItemType.material) {
      final activeMaterialsEnhancers = getActiveTraitType(
        traits,
        type: TraitStat.materialsGain,
        scope: TraitScope.account,
      );
      final combinedMaterialsBoost = getCombinedEffectValueOfTraits(
        activeMaterialsEnhancers,
        type: TraitStat.materialsGain,
      );
      final newAmount = (rolledAmount * (1 + combinedMaterialsBoost)).round();
      printAmountChances(item.itemId, rolledAmount, newAmount);
      rolledAmount = newAmount;
    }

    return rolledAmount;
  }
}

void printAmountChances(String itemId, int basicAmount, int enhancedAmount) {
  debugPrint("=== Amount enhancing: $itemId ===");

  debugPrint("• ${itemId.padRight(20)} "
      "amount: ${basicAmount.toString().padLeft(4)} "
      "→ ${enhancedAmount.toString().padLeft(4)}");

  debugPrint("================================\n");
}

void printLootPoolChances(List<FaLootPoolItem> pool) {
  if (pool.isEmpty) {
    debugPrint("⚠️ Loot pool is empty.");
    return;
  }

  // 1) Calculate total weight
  final totalWeight = pool.fold<int>(0, (sum, it) => sum + it.weight);

  debugPrint("=== Loot Pool Probabilities ===");
  debugPrint("Total weight: $totalWeight\n");

  // 2) Print each item with percentage
  for (final item in pool) {
    final pct = (item.weight / totalWeight) * 100;

    final pctStr = pct.toStringAsFixed(
      pct < 0.1
          ? 3
          : pct < 1
              ? 2
              : 1, // more precision for tiny %
    );

    debugPrint("• ${item.itemId.padRight(20)} "
        "weight: ${item.weight.toString().padLeft(4)} "
        "→ $pctStr%");
  }

  debugPrint("================================\n");
}

// Helper type for internal calculations
class _PoolEntry {
  final FaLootPoolItem poolItem;
  final int rarityIndex;

  _PoolEntry({
    required this.poolItem,
    required this.rarityIndex,
  });
}
