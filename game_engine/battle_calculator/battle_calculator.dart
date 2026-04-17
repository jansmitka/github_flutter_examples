import 'dart:math';
import 'dart:math' as math;

import 'package:fantarise/src/domain/models/fa_battle.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/game_engine/creature_traits_activate.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/game_engine/creature_trait_rolling.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class BattleCalculator {
  final FaGameConfig _config;
  final Random _rng;

  BattleCalculator({required FaGameConfig config, Random? rng})
    : _config = config,
      _rng = rng ?? Random.secure();

  static const basePower = 5.0; // how hard level 1 is
  static const double linearGrowth = 5; // ~+5 CP per level baseline
  static const double curvature = 0.05; // small extra curve, tweak this
  static const rarityCP = {
    Rarity.common: 0,
    Rarity.rare: 35,
    Rarity.epic: 55,
    Rarity.legendary: 90,
    Rarity.mythical: 150,
  };
  static const Map<ItemRarity, int> raritiesCost = {
    ItemRarity.common: 1,
    ItemRarity.rare: 5,
    ItemRarity.epic: 15,
    ItemRarity.legendary: 30,
    ItemRarity.mythical: 60,
    ItemRarity.secret: 100,
  };

  FaBattle createNewBattle(int level) {
    List<FaCreature> enemies = [];
    final battlePower = _targetBattlePower(level);
    final enemyCount = _enemyCountForLevel(level);

    //Creating enemies
    final targetPowerPerEnemy = battlePower / enemyCount;

    final rarities = pickEnemyRarities(
      targetPowerPerEnemy: targetPowerPerEnemy,
      enemyCount: enemyCount,
    );

    for (var r in rarities) {
      final pool = _config.creatures.where((c) => c.rarity == r).toList();
      final template = pool[_rng.nextInt(pool.length)];

      FaCreature enemy = _scaleCreatureToPower(
        template,
        targetPowerPerEnemy,
        level,
      );
      enemy = enemy.copyWith(
        traits: TraitRoller.rollTraits(forCreatureRarity: enemy.rarity),
        id: const Uuid().v4(),
      );
      enemies.add(enemy);
    }
    debugPrint("=============== Enemies =================");
    debugPrint("battlePower: $battlePower enemyCount: $enemyCount");
    debugPrint("rarities: $rarities");
    debugPrint("enemies: $enemies");

    // calculation cost of a level
    final roundCost = battleTryCost(level);
    debugPrint("=============== Emberstone cost =================");
    debugPrint("roundCost: $roundCost");

    // calculation of exp reward
    final expReward = battleExpReward(level);
    debugPrint("=============== Exp =================");
    debugPrint("expReward: $expReward");

    // calculation reward items
    List<FaItem> rewardItems = [];
    final rewardChest = rollChestRewardForLevel(level: level);
    final rollBudget = _rollBudgetForLevel(level);
    rewardItems = pickRewardItemsForBattle(
      level: level,
      basePowerLevel: battlePower,
    );
    if (rewardChest != null) rewardItems.add(rewardChest);

    debugPrint("=============== Rewards =================");
    debugPrint("rollBudget: $rollBudget");
    debugPrint(
      "rewardChest: ${rewardChest!.name} amount: ${rewardChest.amount}",
    );
    debugPrint("items: : ${rewardItems.length}");
    debugPrint("rewardItems: ${rewardItems.map((item) => item.name)}");

    final rewardCreature = rollRewardCreature(level);
    List<FaCreature> rewardCreatures = [];
    if (rewardCreature != null) {
      rewardCreatures.add(rewardCreature);
    }
    debugPrint("=============== Reward Creature =================");
    debugPrint("rewardCreature: ${rewardCreature ?? "NONE"}");

    return FaBattle(
      battleId: "progressive_battle_$level",
      level: level,
      experience: expReward,
      staminaRequire: 10,
      emberstoneCost: roundCost,
      tries: 1,
      isDefeated: false,
      rewardItems: rewardItems,
      rewardCreatures: rewardCreatures,
      enemyCreatures: enemies,
      isBossFight: false,
    );
  }

  double getCreatureBattleSuccessRate(
    FaCreature playerCreature,
    FaCreature enemyCreature,
    List<CreatureTrait> playerCombatTraits,
    List<CreatureTrait> enemyCombatTraits, {
    Map<String, EffectiveStats>? playerComputedStats,
    Map<String, EffectiveStats>? enemyComputedStats,
    Map<String, double>? playerItemSuccessBonuses,
    Map<String, double>? enemyItemSuccessBonuses,
  }) {
    final playerCreatureCp = getCreatureCombatPowerWithStyle(
      playerCreature,
      enemyCreature,
      playerCombatTraits,
      computedStats: playerComputedStats,
    );
    final enemyCreatureCp = getCreatureCombatPowerWithStyle(
      enemyCreature,
      playerCreature,
      enemyCombatTraits,
      computedStats: enemyComputedStats,
    );

    // Calculate raw chance from CP difference. Equal CP => 50%.
    // If difference >= 100 => guaranteed win for higher CP (100% / 0%).
    const double maxDiff = 100.0;
    final diff = playerCreatureCp - enemyCreatureCp;

    double rawChance;
    if (diff >= maxDiff) {
      rawChance = 1.0;
    } else if (diff <= -maxDiff) {
      rawChance = 0.0;
    } else {
      // map diff from [-maxDiff, maxDiff] -> [0.0, 1.0], center 0 -> 0.5
      rawChance = 0.5 + (diff / (2 * maxDiff));
    }

    // If raw chance is absolute, traits don't change it
    if (rawChance <= 0.0 || rawChance >= 1.0) {
      return rawChance.clamp(0.0, 1.0);
    }

    // TraitStat.fightSuccess adjustments: additive difference between player and enemy
    final playerTraitBoost = getCombinedEffectValueOfTraits(
      playerCombatTraits,
      type: TraitStat.fightSuccess,
    );
    final enemyTraitBoost = getCombinedEffectValueOfTraits(
      enemyCombatTraits,
      type: TraitStat.fightSuccess,
    );

    // Example: player 3% vs enemy 2% => net +1% -> increase rawChance by 0.01
    final netTrait = (playerTraitBoost - enemyTraitBoost);
    final playerItemBonus = playerItemSuccessBonuses?[playerCreature.id] ?? 0.0;
    final enemyItemBonus = enemyItemSuccessBonuses?[enemyCreature.id] ?? 0.0;
    final netItems = playerItemBonus - enemyItemBonus;

    final adjusted = (rawChance + netTrait + netItems).clamp(0.0, 1.0);

    return adjusted;
  }

  double getCreatureCombatPowerWithStyle(
    FaCreature playerCreature,
    FaCreature enemyCreature,
    List<CreatureTrait> playerCombatTraits, {
    Map<String, EffectiveStats>? computedStats,
  }) {
    final playerCreatureEffectiveStats = computedStats != null
        ? computedStats[playerCreature.id]
        : computeCreatureEffectiveStats(playerCreature, playerCombatTraits);

    final playerCreatureCpRaw = computeCreatureCombatPower(
      playerCreature,
      playerCreatureEffectiveStats,
    );

    return computeCreatureCombatPowerByStyle(
      playerCreature,
      enemyCreature,
      playerCreatureCpRaw,
    );
  }

  List<Rarity> pickEnemyRarities({
    required double targetPowerPerEnemy,
    required int enemyCount,
  }) {
    // Use a level-based weighting to determine enemy rarities. This keeps
    // progression predictable: low levels -> common, mid -> rare/epic,
    // high levels -> legendary/mythical as requested.
    final level = (targetPowerPerEnemy / basePower).round();
    final weights = _enemyRarityWeightsForLevel(level);

    final rarities = <Rarity>[];
    for (var i = 0; i < enemyCount; i++) {
      rarities.add(_rollCreatureRarity(weights));
    }

    return rarities;
  }

  FaItem? rollChestRewardForLevel({required int level}) {
    final rarity = _rollChestRarity(level);

    // Find chest items of this rarity in config
    final allItems = _config.items.toList();
    final chestCandidates = allItems.where((i) {
      // adapt this condition to your actual item model
      return i.type == ItemType.chest && i.rarity == rarity;
    }).toList();

    // Fallback: if no chest of that rarity, fall back to any chest
    List<FaItem> pool = chestCandidates;
    if (pool.isEmpty) {
      pool = allItems.where((i) => i.type == ItemType.chest).toList();
    }
    if (pool.isEmpty) {
      // absolutely no chest defined → return a dummy common chest
      return null;
    }

    final picked = pool[_rng.nextInt(pool.length)];
    final amount = _rollChestAmount(level: level, rarity: picked.rarity);

    // Return FaItem with amount set (and everything else from config)
    return picked.copyWith(amount: amount);
  }

  /// Computes the overall probability that the player wins the battle given
  /// ordered queues of player and enemy creatures. Uses a dynamic programming
  /// recurrence over (playerIndex, enemyIndex) and returns a value in [0, 1].
  /// If inputs are invalid, returns 0.
  double computeBattleWinProbability({
    required List<FaCreature> playerCreatures,
    required List<FaCreature> enemyCreatures,
    required List<CreatureTrait> playerCombatTraits,
    required List<CreatureTrait> enemyCombatTraits,
    Map<String, EffectiveStats>? playerComputedStats,
    Map<String, EffectiveStats>? enemyComputedStats,
    Map<String, double>? playerItemSuccessBonuses,
    Map<String, double>? enemyItemSuccessBonuses,
  }) {
    if (playerCreatures.isEmpty || enemyCreatures.isEmpty) {
      return 0.0;
    }

    final m = playerCreatures.length;
    final n = enemyCreatures.length;
    final dp = List.generate(m + 1, (_) => List<double>.filled(n + 1, 0.0));

    // Base: no enemies -> player wins; no players -> player loses.
    for (var i = 0; i <= m; i++) {
      dp[i][n] = 1.0;
    }
    for (var j = 0; j <= n; j++) {
      dp[m][j] = 0.0;
    }

    for (var i = m - 1; i >= 0; i--) {
      for (var j = n - 1; j >= 0; j--) {
        final player = playerCreatures[i];
        final enemy = enemyCreatures[j];
        final p = getCreatureBattleSuccessRate(
          player,
          enemy,
          playerCombatTraits,
          enemyCombatTraits,
          playerComputedStats: playerComputedStats,
          enemyComputedStats: enemyComputedStats,
          playerItemSuccessBonuses: playerItemSuccessBonuses,
          enemyItemSuccessBonuses: enemyItemSuccessBonuses,
        );
        dp[i][j] = (p * dp[i][j + 1]) + ((1 - p) * dp[i + 1][j]);
      }
    }

    return dp[0][0];
  }

  List<FaItem> pickRewardItemsForBattle({
    required int level,
    required int basePowerLevel,
  }) {
    final budget = _rollBudgetForLevel(basePowerLevel);
    var remaining = budget;

    final itemsConfig = _config.items.toList();

    final rewards = <FaItem>[];

    // Determine distinct items roughly scaling with level, but with low variance.
    // Use a continuous desired value with small fractional part so results are
    // consistent for the same level (small jitter), e.g.:
    //  - level 40 -> desired = 1 + 40/30 = 2.33 -> yields 2 or 3 most of the time
    final allowedDistinctByLevel = math.min(5, 1 + level ~/ 10);
    final maxDistinct = math.min(allowedDistinctByLevel, budget);

    final desired = 1 + level / 30.0;
    int baseDistinct = desired.floor();
    final frac = desired - baseDistinct;
    int targetDistinct = baseDistinct + (_rng.nextDouble() < frac ? 1 : 0);

    final upper = math.max(1, maxDistinct);
    if (targetDistinct < 1) targetDistinct = 1;
    if (targetDistinct > upper) targetDistinct = upper;

    // To avoid infinite loops
    const maxAttempts = 30;
    var attempts = 0;

    // Pick up to `targetDistinct` different items, each with max quantity 1-2
    while (rewards.length < targetDistinct &&
        remaining >= raritiesCost[ItemRarity.common]! &&
        attempts < maxAttempts) {
      attempts++;

      final weights = _rarityWeightsForLevel(level);
      final rarity = _rollRarity(weights);

      // Filter candidate items of this rarity that are allowed as battle rewards
      var candidates = itemsConfig
          .where((i) => i.rarity == rarity && i.obtainableFromBattles)
          .toList();

      if (candidates.isEmpty) {
        // fallback: try lower rarities that are obtainable from battles
        final lowerCandidates = itemsConfig
            .where(
              (i) => i.rarity.index <= rarity.index && i.obtainableFromBattles,
            )
            .toList();
        if (lowerCandidates.isEmpty) {
          // fallback: any obtainable item
          final any = itemsConfig
              .where((i) => i.obtainableFromBattles)
              .toList();
          if (any.isEmpty) break;
          candidates = any;
        } else {
          candidates = lowerCandidates;
        }
      }

      final item = candidates[_rng.nextInt(candidates.length)];
      final rarityCost = raritiesCost[item.rarity]!;

      if (rarityCost > remaining) {
        // not affordable, try next attempt
        continue;
      }

      // Limit per-item quantity to max 2 (prefer 1)
      final maxAffordable = (remaining ~/ rarityCost).clamp(1, 2);
      var amount = _rollItemAmount(
        level: level,
        rarity: item.rarity,
        remainingBudget: remaining,
        maxPerRoll: 2,
      );
      amount = amount.clamp(1, math.min(2, maxAffordable));

      final cost = amount * rarityCost;
      remaining -= cost;

      // Merge with existing entry if same item
      final existingIndex = rewards.indexWhere((r) => r.itemId == item.itemId);
      if (existingIndex >= 0) {
        final existing = rewards[existingIndex];
        rewards[existingIndex] = existing.copyWith(
          amount: (existing.amount ?? 0) + amount,
        );
      } else {
        rewards.add(item.copyWith(amount: amount));
      }
    }

    // Ensure at least one reward if budget allowed but loop produced none
    if (rewards.isEmpty && budget > 0) {
      final any = itemsConfig.where((i) => i.obtainableFromBattles).toList();
      if (any.isNotEmpty) {
        final pick = any[_rng.nextInt(any.length)];
        rewards.add(pick.copyWith(amount: 1));
      }
    }

    return rewards;
  }

  FaCreature? rollRewardCreature(int level) {
    const baseChance = 1 / 8; // 1/8 base odds

    if (_rng.nextDouble() >= baseChance) {
      return null; // no creature reward
    }

    final rarity = _rollRewardCreatureRarity(level);
    final pool = _creaturePoolForRarity(rarity);

    if (pool.isEmpty) {
      // Fallback: try lower rarities
      final fallbackPool = _creaturePoolAtOrBelowRarity(rarity);
      if (fallbackPool.isEmpty) return null;
      final picked = fallbackPool[_rng.nextInt(fallbackPool.length)];
      return _copyRewardCreature(picked);
    }

    final picked = pool[_rng.nextInt(pool.length)];
    return _copyRewardCreature(picked);
  }

  int battleTryCost(int level) {
    if (level <= 15) return 0;

    final t = (level - 15).toDouble(); // levels above free threshold

    const linear = 2.0; // baseline cost per level
    const curve = 0.05; // slight progressive increase
    const base = 3.0; // starting cost at level 16

    final cost = base + t * linear + curve * t * t;

    return cost.round();
  }

  int battleExpReward(int level) {
    if (level < 1) level = 1;

    const baseReward = 400.0; // EXP at level 1
    const growthPerLevel = 0.9; // tuned so level 32 ≈ 30% of XP-to-next

    final t = (level - 1).toDouble();
    final reward = baseReward * (1 + growthPerLevel * t);

    return reward.round();
  }

  Map<Rarity, double> _enemyRarityWeightsForLevel(int level) {
    // Anchors for desired rarity index (0=common .. 4=mythical)
    final anchors = [
      const MapEntry(1, 0.0), // level 1 -> common
      const MapEntry(35, 1.0), // level 35 -> rare
      const MapEntry(70, 2.0), // level 70 -> epic
      const MapEntry(130, 3.0), // level 130 -> legendary
      const MapEntry(180, 3.5), // level 180 -> mix legendary/mythical
      const MapEntry(220, 4.0), // level 220+ -> mythical
    ];

    // find segment
    double desired = 0.0;
    if (level <= anchors.first.key) {
      desired = anchors.first.value;
    } else if (level >= anchors.last.key) {
      desired = anchors.last.value;
    } else {
      for (var i = 0; i < anchors.length - 1; i++) {
        final a = anchors[i];
        final b = anchors[i + 1];
        if (level >= a.key && level <= b.key) {
          final t = (level - a.key) / (b.key - a.key);
          desired = a.value + t * (b.value - a.value);
          break;
        }
      }
    }

    // Convert desired index to smooth weights using a Gaussian-like kernel
    const sigma = 0.8; // smaller -> tighter distribution
    final rarities = [
      Rarity.common,
      Rarity.rare,
      Rarity.epic,
      Rarity.legendary,
      Rarity.mythical,
    ];

    final weights = <Rarity, double>{};
    double sum = 0.0;
    for (var i = 0; i < rarities.length; i++) {
      final dist = (i - desired).abs();
      final w = math.exp(-0.5 * (dist / sigma) * (dist / sigma));
      weights[rarities[i]] = w;
      sum += w;
    }

    if (sum <= 0) {
      return {
        Rarity.common: 1.0,
        Rarity.rare: 0.0,
        Rarity.epic: 0.0,
        Rarity.legendary: 0.0,
        Rarity.mythical: 0.0,
      };
    }

    // normalize
    return weights.map((k, v) => MapEntry(k, v / sum));
  }

  Rarity _rollCreatureRarity(Map<Rarity, double> weights) {
    final entries = weights.entries.where((e) => e.value > 0).toList();
    if (entries.isEmpty) return Rarity.common;

    final total = entries.fold<double>(0, (sum, e) => sum + e.value);
    final roll = _rng.nextDouble() * total;

    double accu = 0;
    for (final e in entries) {
      accu += e.value;
      if (roll <= accu) return e.key;
    }
    return entries.last.key;
  }

  FaCreature _scaleCreatureToPower(
    FaCreature base,
    double desiredPower,
    int level,
  ) {
    final basePower = _creaturePower(base);

    if (basePower <= 0) return base.copyWith(level: max(base.level, 1));

    final scale = (desiredPower / basePower).clamp(0.5, 4.0);

    final levelBoost = (log(scale) / log(1.15)).round();
    final newLevel = max(1, base.level + levelBoost + level ~/ 5);

    return base.copyWith(
      level: newLevel,
      attack: max(1, (base.attack * scale).round().toDouble()),
      defense: max(1, (base.defense * scale).round().toDouble()),
      speed: max(1, (base.speed * scale).round().toDouble()),
    );
  }

  int _targetBattlePower(int level) {
    final t = (level - 1).toDouble(); // 0 for lvl1, 1 for lvl2, ...

    final value =
        basePower +
        linearGrowth * t + // linear component
        curvature * t * t; // gentle progressive scaling

    return value.round();
    // return (basePower * pow(growthConstant, level - 1)).round();
    // return (basePower + (growth * pow(growthConstant, level - 1))).round();
  }

  double _creaturePower(FaCreature c) {
    return c.attack + c.defense + c.speed;
  }

  int _enemyCountForLevel(int level) {
    int minEnemies = (1 + level ~/ 15);
    if (minEnemies > 10) minEnemies = 10;

    return minEnemies;
  }

  int _rollBudgetForLevel(int basePowerLevel) {
    const double factor = 0.12; // tweak: more/less loot
    final budget = (basePowerLevel * factor).round();
    return budget.clamp(3, 999999); // at least 3, just in case
  }

  Map<ItemRarity, double> _rarityWeightsForLevel(int level) {
    // At which battle level can this rarity start appearing
    const unlockLevel = {
      ItemRarity.common: 1,
      ItemRarity.rare: 5,
      ItemRarity.epic: 15,
      ItemRarity.legendary: 30,
      ItemRarity.mythical: 60,
      ItemRarity.secret: 0,
    };

    // Base weight once unlocked (relatively speaking)
    const baseWeight = {
      ItemRarity.common: 10.0,
      ItemRarity.rare: 4.0,
      ItemRarity.epic: 1.5,
      ItemRarity.legendary: 0.5,
      ItemRarity.mythical: 0.15,
      ItemRarity.secret: 0,
    };

    final weights = <ItemRarity, double>{};

    for (final rarity in ItemRarity.values) {
      final unlock = unlockLevel[rarity]!;
      if (level < unlock) {
        weights[rarity] = 0.0;
        continue;
      }

      final base = baseWeight[rarity]!;

      // small growth based on how far past unlock we are
      final t = (level - unlock).toDouble();

      // growth factor, higher rarity grows slightly faster
      final rarityTier = {
        ItemRarity.common: 0,
        ItemRarity.rare: 1,
        ItemRarity.epic: 2,
        ItemRarity.legendary: 3,
        ItemRarity.mythical: 4,
        ItemRarity.secret: 0,
      }[rarity]!;

      final growthFactor =
          1.0 + 0.03 * rarityTier * math.log(1 + t) / math.ln10;

      weights[rarity] = base * growthFactor;
    }

    return weights;
  }

  ItemRarity _rollRarity(Map<ItemRarity, double> weights) {
    final entries = weights.entries.where((e) => e.value > 0).toList();
    if (entries.isEmpty) return ItemRarity.common;

    final total = entries.fold<double>(0, (sum, e) => sum + e.value);
    final roll = _rng.nextDouble() * total;

    double accu = 0;
    for (final e in entries) {
      accu += e.value;
      if (roll <= accu) {
        return e.key;
      }
    }
    return entries.last.key;
  }

  int _rollItemAmount({
    required int level,
    required ItemRarity rarity,
    required int remainingBudget,
    int maxPerRoll = 99,
  }) {
    final rarityCost = raritiesCost[rarity]!;
    final maxAffordable = (remainingBudget ~/ rarityCost).clamp(1, maxPerRoll);

    if (maxAffordable <= 1) return 1;

    // level-based “scale” factor – higher levels → allow bigger chunks
    final levelScale = 1.0 + level / 40.0; // tweak

    // base mean amount per rarity
    final rarityBaseAmount = {
      ItemRarity.common: 3.0,
      ItemRarity.rare: 2.0,
      ItemRarity.epic: 1.5,
      ItemRarity.legendary: 1.2,
      ItemRarity.mythical: 1.0,
    }[rarity]!;

    final desired = (rarityBaseAmount * levelScale).clamp(
      1.0,
      maxAffordable.toDouble(),
    );

    // symmetric random around desired: from 1 up to ~2*desired
    final maxRandom = math.min(maxAffordable.toDouble(), desired * 2);
    final amount =
        1 + (math.Random().nextInt(maxRandom.round().clamp(1, maxAffordable)));

    return amount.clamp(1, maxAffordable);
  }

  int _rollChestAmount({required int level, required ItemRarity rarity}) {
    // base min/max per rarity
    int baseMin;
    int baseMax;

    switch (rarity) {
      case ItemRarity.common:
        baseMin = 1;
        baseMax = 3; // commons can be multi-chest
        break;
      case ItemRarity.rare:
        baseMin = 1;
        baseMax = 2;
        break;
      case ItemRarity.epic:
        baseMin = 1;
        baseMax = 1;
        break;
      case ItemRarity.legendary:
        baseMin = 1;
        baseMax = 1;
        break;
      case ItemRarity.mythical:
        baseMin = 1;
        baseMax = 1;
        break;
      case ItemRarity.secret:
        baseMin = 0;
        baseMax = 0;
        break;
    }

    // Desired amount should scale slightly with level but be consistent for the same level.
    // Compute a desired float amount and then use the fractional part to choose
    // deterministic-ish value (floor + small jitter). Cap at 4.
    final desired = (baseMin.toDouble() + level / 60.0).clamp(
      baseMin.toDouble(),
      4.0,
    );
    final base = desired.floor();
    final frac = desired - base;

    int amount = base + (_rng.nextDouble() < frac ? 1 : 0);
    amount = amount.clamp(baseMin, math.min(4, math.max(baseMax, baseMin)));

    return amount;
  }

  ItemRarity _rollChestRarity(int level) {
    final weights = _chestRarityWeightsForLevel(level);
    final entries = weights.entries.where((e) => e.value > 0).toList();
    if (entries.isEmpty) return ItemRarity.common;

    // Reduce randomness by computing the weighted expectation (index-wise)
    // and then selecting floor(expectation) + maybe +1 based on fractional part.
    // This makes the chosen rarity more consistent per level while still
    // increasing odds for better rarities with level.
    // Build normalized weights over the full set to compute expectation
    final total = weights.values.fold<double>(0, (s, e) => s + e);
    if (total <= 0) return ItemRarity.common;

    double expectation = 0.0;
    for (int i = 0; i < ItemRarity.values.length; i++) {
      final r = ItemRarity.values[i];
      final w = weights[r] ?? 0.0;
      expectation += i * (w / total);
    }

    final base = expectation.floor();
    final frac = expectation - base;
    int index = base + (_rng.nextDouble() < frac ? 1 : 0);
    index = index.clamp(0, ItemRarity.values.length - 1);

    return ItemRarity.values[index];
  }

  Map<ItemRarity, double> _chestRarityWeightsForLevel(int level) {
    final t = level.toDouble();

    // COMMON: full weight until lvl 10, then linearly down to 0 by lvl 50
    double wCommon;
    if (t <= 10) {
      wCommon = 1.0;
    } else {
      wCommon = (1.0 - (t - 10) / 40.0).clamp(0.0, 1.0); // lvl 50 => 0
    }

    // start to matter around lvl ~5
    double wRareBase = t <= 3 ? 0.0 : (t - 3) * 0.015;

    wRareBase = wRareBase.clamp(0.0, 1.5);

    double wRare;
    if (t <= 90) {
      wRare = wRareBase;
    } else if (t >= 130) {
      wRare = 0.0;
    } else {
      // fade from 1 → 0 between 90 and 130, squared for sharper drop
      final x = (t - 90.0) / 40.0; // 90 -> 0, 130 -> 1
      final fade = (1.0 - x);
      wRare = wRareBase * fade * fade;
    }

    // start to matter around lvl ~15
    double wEpic = t <= 15 ? 0.0 : (t - 15) * 0.008;

    // start to matter around lvl ~30
    double wLegendary = t <= 30 ? 0.0 : (t - 30) * 0.004;

    // mythical: very late, very rare
    double wMythical = t <= 60 ? 0.0 : (t - 60) * 0.002;

    final map = {
      ItemRarity.common: wCommon,
      ItemRarity.rare: wRare,
      ItemRarity.epic: wEpic,
      ItemRarity.legendary: wLegendary,
      ItemRarity.mythical: wMythical,
    };

    final sum = map.values.fold<double>(0, (s, v) => s + v);
    if (sum <= 0) {
      return {
        ItemRarity.common: 1.0,
        ItemRarity.rare: 0.0,
        ItemRarity.epic: 0.0,
        ItemRarity.legendary: 0.0,
        ItemRarity.mythical: 0.0,
      };
    }

    return map.map((k, v) => MapEntry(k, v / sum));
  }

  List<FaCreature> _creaturePoolForRarity(Rarity rarity) {
    return _config.creatures.where((c) => c.rarity == rarity).toList();
  }

  List<FaCreature> _creaturePoolAtOrBelowRarity(Rarity rarity) {
    return _config.creatures
        .where((c) => c.rarity.index <= rarity.index)
        .toList();
  }

  /// Make sure the reward creature comes as a "fresh" instance,
  /// usually level 1 and 0 exp (adjust to your FaCreature fields).
  FaCreature _copyRewardCreature(FaCreature template) {
    //roll traits
    template = template.copyWith(
      traits: TraitRoller.rollTraits(forCreatureRarity: template.rarity),
    );
    return template.copyWith(level: 1, experience: 0);
  }

  Rarity _rollRewardCreatureRarity(int level) {
    final weights = _rewardCreatureRarityWeightsForLevel(level);
    final entries = weights.entries.where((e) => e.value > 0).toList();

    if (entries.isEmpty) return Rarity.common;

    final total = entries.fold<double>(0, (s, e) => s + e.value);
    final roll = _rng.nextDouble() * total;

    double acc = 0;
    for (final e in entries) {
      acc += e.value;
      if (roll <= acc) {
        return e.key;
      }
    }
    return entries.last.key;
  }

  /// Level-based weights for reward creature rarity.
  /// Tweak the constants to taste.
  Map<Rarity, double> _rewardCreatureRarityWeightsForLevel(int level) {
    final t = level.toDouble();

    // COMMON:
    // - strong early
    // - fades out between level 40–90
    double wCommon;
    if (t <= 10) {
      wCommon = 1.0;
    } else if (t >= 90) {
      wCommon = 0.0;
    } else {
      final x = (t - 10) / 80.0; // 10 -> 0, 90 -> 1
      wCommon = (1.0 - x); // linear fade to 0
    }

    // RARE:
    // - grows from low/mid levels
    // - peaks mid game
    // - starts fading after ~110, nearly gone by ~150
    double wRareBase = t <= 5 ? 0.0 : (t - 5) * 0.02;
    wRareBase = wRareBase.clamp(0.0, 2.0);

    double wRare;
    if (t <= 110) {
      wRare = wRareBase;
    } else if (t >= 150) {
      wRare = 0.0;
    } else {
      final x = (t - 110.0) / 40.0; // 110 -> 0, 150 -> 1
      final fade = (1.0 - x);
      wRare = wRareBase * fade * fade; // sharp fade-out
    }

    // EPIC:
    // - starts around lvl 20
    // - keeps growing
    double wEpic = t <= 20 ? 0.0 : (t - 20) * 0.01;

    // LEGENDARY:
    // - starts around lvl 40
    double wLegendary = t <= 40 ? 0.0 : (t - 40) * 0.005;

    // MYTHICAL:
    // - very late, very rare
    double wMythical = t <= 80 ? 0.0 : (t - 80) * 0.002;
    double wSecret = t <= 20 ? 0.0 : (t - 20) * 0.0005;

    final map = {
      Rarity.common: wCommon,
      Rarity.rare: wRare,
      Rarity.epic: wEpic,
      Rarity.legendary: wLegendary,
      Rarity.mythical: wMythical,
      Rarity.secret: wSecret,
    };

    final sum = map.values.fold<double>(0, (s, v) => s + v);
    if (sum <= 0) {
      return {
        Rarity.common: 1.0,
        Rarity.rare: 0.0,
        Rarity.epic: 0.0,
        Rarity.legendary: 0.0,
        Rarity.mythical: 0.0,
        Rarity.secret: 0.0,
      };
    }

    // normalize
    return map.map((k, v) => MapEntry(k, v / sum));
  }
}
