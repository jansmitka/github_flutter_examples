import 'dart:math';

import 'package:fantarise/src/domain/models/inner_db/fa_ability.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creature_traits.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_eggs.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/game_engine/creature_trait_rolling.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/settings/probabilities/creature_rarity_credits.dart';

class HatchingCalculator {
  final FaGameConfig _config;
  final Random _rng;

  HatchingCalculator({
    required FaGameConfig config,
    Random? rng,
  })  : _config = config,
        _rng = rng ?? Random.secure();

  FaCreature? hatchCreature({
    required FaEgg egg,
    List<CreatureTrait> activeTraits = const [],
  }) {
    final rolledRarity = _rollCreatureRarity(
      egg: egg,
      activeTraits: activeTraits,
    );
    if (rolledRarity == null) return null;

    final baseCreature = _rollBaseCreature(rolledRarity);
    if (baseCreature == null) return null;

    final rolledTraits = _rollCreatureTraits(baseCreature.rarity);
    final rolledAbilities = _rollCreatureAbilities(baseCreature);
    final rolledStats = _rollCreatureStats(rolledAbilities.remainingCredits);

    return _buildHatchedCreature(
      baseCreature: baseCreature,
      traits: rolledTraits,
      abilities: rolledAbilities.abilities,
      stats: rolledStats,
    );
  }

  Rarity? _rollCreatureRarity({
    required FaEgg egg,
    required List<CreatureTrait> activeTraits,
  }) {
    if (egg.possibleCreatures.isEmpty) return null;

    final boostedWeights = _applyEggTraitWeightBoosts(
      egg.possibleCreatures,
      activeTraits,
    );
    final rolledRarityName = _pickWeightedValue(boostedWeights);
    if (rolledRarityName == null) return null;

    return Rarity.values.firstWhere(
      (rarity) => rarity.name == rolledRarityName.toLowerCase(),
      orElse: () => Rarity.common,
    );
  }

  FaCreature? _rollBaseCreature(Rarity rarity) {
    final candidates = _config.creaturesByRarity(rarity);
    if (candidates.isEmpty) return null;
    return candidates[_rng.nextInt(candidates.length)];
  }

  List<CreatureTrait> _rollCreatureTraits(Rarity creatureRarity) {
    return TraitRoller.rollTraits(forCreatureRarity: creatureRarity);
  }

  _RolledAbilities _rollCreatureAbilities(FaCreature baseCreature) {
    final totalCredits = _creditsForCreatureRarity(baseCreature.rarity);
    final abilityCount = _rollAbilityCount(baseCreature.rarity);
    final abilityRarities =
        _rollAbilityRarities(baseCreature.rarity, abilityCount);

    final selectedAbilities = <FaAbility>[];
    var remainingCredits = totalCredits;

    for (final abilityRarity in abilityRarities) {
      final ability = _rollAbilityForSlot(
        creatureType: baseCreature.type,
        abilityRarity: abilityRarity,
        remainingCredits: remainingCredits,
        alreadySelected: selectedAbilities,
      );
      if (ability == null) continue;

      selectedAbilities.add(ability);
      remainingCredits -= ability.creditCost;
    }

    return _RolledAbilities(
      abilities: selectedAbilities,
      remainingCredits: remainingCredits,
    );
  }

  int _creditsForCreatureRarity(Rarity rarity) {
    return creatureRarityCredits[rarity] ?? 0;
  }

  int _rollAbilityCount(Rarity creatureRarity) {
    final weights = _abilityCountWeightsForRarity(creatureRarity);
    return _pickWeightedValue(weights) ?? 0;
  }

  Map<int, double> _abilityCountWeightsForRarity(Rarity creatureRarity) {
    final bounds = creatureRarityNumberOfAbilities[creatureRarity];
    final rawWeights =
        creatureRarityAbilitiesWeights[creatureRarity] ?? const <int, double>{};

    if (bounds == null) {
      return rawWeights;
    }

    final min = bounds['min'] ?? 0;
    final max = bounds['max'] ?? min;

    final filteredWeights = <int, double>{};
    for (final entry in rawWeights.entries) {
      if (entry.key >= min && entry.key <= max) {
        filteredWeights[entry.key] = entry.value;
      }
    }

    if (filteredWeights.isNotEmpty) {
      return filteredWeights;
    }

    for (var count = min; count <= max; count++) {
      filteredWeights[count] = 1.0;
    }
    return filteredWeights;
  }

  List<Rarity> _rollAbilityRarities(Rarity creatureRarity, int abilityCount) {
    final abilityRarityWeights =
        creatureRarityAbilitiesRarityWeight[creatureRarity] ??
            const <Rarity, double>{Rarity.common: 1.0};

    return List<Rarity>.generate(
      abilityCount,
      (_) => _pickWeightedValue(abilityRarityWeights) ?? Rarity.common,
      growable: false,
    );
  }

  FaAbility? _rollAbilityForSlot({
    required Type creatureType,
    required Rarity abilityRarity,
    required int remainingCredits,
    required List<FaAbility> alreadySelected,
  }) {
    final allCandidates = _eligibleAbilities(
      creatureType: creatureType,
      abilityRarity: abilityRarity,
      remainingCredits: remainingCredits,
    );
    if (allCandidates.isEmpty) return null;

    final uniqueCandidates = allCandidates
        .where((ability) => !alreadySelected
            .any((selected) => selected.abilityId == ability.abilityId))
        .toList(growable: false);

    final pool = uniqueCandidates.isNotEmpty ? uniqueCandidates : allCandidates;
    return pool[_rng.nextInt(pool.length)];
  }

  List<FaAbility> _eligibleAbilities({
    required Type creatureType,
    required Rarity abilityRarity,
    required int remainingCredits,
  }) {
    return _config.abilities.where((ability) {
      final matchesCreatureType =
          ability.type == creatureType || ability.type == Type.neutral;

      return ability.isObtainableByPlayerCreature &&
          ability.rarity == abilityRarity &&
          matchesCreatureType &&
          ability.creditCost <= remainingCredits;
    }).toList(growable: false);
  }

  _RolledStats _rollCreatureStats(int remainingCredits) {
    final stamina = _rollStaminaCredits(remainingCredits);
    var leftoverCredits = remainingCredits - stamina;

    final attack = _rollSequentialStatCredits(leftoverCredits);
    leftoverCredits -= attack;

    final defense = _rollSequentialStatCredits(leftoverCredits);
    leftoverCredits -= defense;

    final speed = leftoverCredits;

    return _RolledStats(
      attack: attack.toDouble(),
      defense: defense.toDouble(),
      speed: speed.toDouble(),
      stamina: stamina.toDouble(),
    );
  }

  int _rollStaminaCredits(int remainingCredits) {
    if (remainingCredits <= 0) return 0;

    final targetStaminaCredits = remainingCredits / 2;
    final minCredits = max(1, (targetStaminaCredits * 0.9).floor());
    final maxCredits = min(
      remainingCredits,
      (targetStaminaCredits * 1.1).ceil(),
    );

    if (maxCredits <= minCredits) {
      return minCredits.clamp(1, remainingCredits);
    }

    return minCredits + _rng.nextInt(maxCredits - minCredits + 1);
  }

  int _rollSequentialStatCredits(int remainingCredits) {
    if (remainingCredits <= 0) return 0;
    return 1 + _rng.nextInt(remainingCredits);
  }

  FaCreature _buildHatchedCreature({
    required FaCreature baseCreature,
    required List<CreatureTrait> traits,
    required List<FaAbility> abilities,
    required _RolledStats stats,
  }) {
    return baseCreature.copyWith(
      attack: stats.attack,
      defense: stats.defense,
      speed: stats.speed,
      stamina: stats.stamina,
      currentStamina: stats.stamina,
      block: 0,
      abilities: abilities,
      traits: traits,
    );
  }

  Map<String, int> _applyEggTraitWeightBoosts(
    Map<String, int> rarityWeights,
    List<CreatureTrait> traits,
  ) {
    final boostModifiers = traits
        .map((trait) => trait.mods)
        .expand((mods) => mods)
        .where((modifier) => modifier.stat == TraitStat.chestEggBoost)
        .toList(growable: false);

    if (boostModifiers.isEmpty) {
      return rarityWeights;
    }

    final totalBoost = boostModifiers.fold<double>(
      0.0,
      (sum, modifier) => sum + modifier.value,
    );

    return _applyRarityBoostForEgg(rarityWeights, totalBoost);
  }

  Map<String, int> _applyRarityBoostForEgg(
    Map<String, int> rarityWeights,
    double totalBoost,
  ) {
    if (totalBoost <= 0 || rarityWeights.isEmpty) {
      return rarityWeights;
    }

    final weightedRarities = rarityWeights.entries
        .where((entry) => entry.value > 0)
        .map(
          (entry) => _WeightedRarity(
            rarityName: entry.key,
            weight: entry.value,
            rarityIndex: _rarityIndexForName(entry.key),
          ),
        )
        .toList(growable: false);

    if (weightedRarities.isEmpty) {
      return rarityWeights;
    }

    final maxRarityIndex = weightedRarities
        .map((entry) => entry.rarityIndex)
        .reduce((current, next) => current > next ? current : next);

    final highestRarities = weightedRarities
        .where((entry) => entry.rarityIndex == maxRarityIndex)
        .toList(growable: false);
    final lowerRarities = weightedRarities
        .where((entry) => entry.rarityIndex != maxRarityIndex)
        .toList(growable: false);

    if (lowerRarities.isEmpty) {
      return rarityWeights;
    }

    final totalWeight = weightedRarities.fold<int>(
      0,
      (sum, entry) => sum + entry.weight,
    );
    if (totalWeight <= 0) {
      return rarityWeights;
    }

    double probabilityOf(_WeightedRarity rarity) => rarity.weight / totalWeight;

    final highestProbability = highestRarities.fold<double>(
      0.0,
      (sum, rarity) => sum + probabilityOf(rarity),
    );
    final lowerProbability = 1.0 - highestProbability;
    if (lowerProbability <= 0) {
      return rarityWeights;
    }

    final boost = totalBoost.clamp(0.0, lowerProbability);
    final loweredProbabilityAfterBoost = lowerProbability - boost;
    final perHighestBoost = boost / highestRarities.length;

    final rebalancedProbabilities = <String, double>{};

    for (final rarity in highestRarities) {
      rebalancedProbabilities[rarity.rarityName] =
          probabilityOf(rarity) + perHighestBoost;
    }

    final lowerScale = loweredProbabilityAfterBoost / lowerProbability;
    for (final rarity in lowerRarities) {
      rebalancedProbabilities[rarity.rarityName] =
          probabilityOf(rarity) * lowerScale;
    }

    return {
      for (final rarity in weightedRarities)
        rarity.rarityName: max(
          1,
          ((rebalancedProbabilities[rarity.rarityName] ??
                      probabilityOf(rarity)) *
                  totalWeight)
              .round(),
        ),
    };
  }

  int _rarityIndexForName(String rarityName) {
    final rarity = Rarity.values.firstWhere(
      (value) => value.name == rarityName.toLowerCase(),
      orElse: () => Rarity.common,
    );
    return rarity.index;
  }

  T? _pickWeightedValue<T>(Map<T, num> weights) {
    final positiveWeights = weights.entries
        .where((entry) => entry.value.toDouble() > 0)
        .toList(growable: false);
    if (positiveWeights.isEmpty) return null;

    final totalWeight = positiveWeights.fold<double>(
      0.0,
      (sum, entry) => sum + entry.value.toDouble(),
    );

    var rolledWeight = _rng.nextDouble() * totalWeight;
    for (final entry in positiveWeights) {
      rolledWeight -= entry.value.toDouble();
      if (rolledWeight < 0) {
        return entry.key;
      }
    }

    return positiveWeights.last.key;
  }
}

class _RolledAbilities {
  final List<FaAbility> abilities;
  final int remainingCredits;

  const _RolledAbilities({
    required this.abilities,
    required this.remainingCredits,
  });
}

class _RolledStats {
  final double attack;
  final double defense;
  final double speed;
  final double stamina;

  const _RolledStats({
    required this.attack,
    required this.defense,
    required this.speed,
    required this.stamina,
  });
}

class _WeightedRarity {
  final String rarityName;
  final int weight;
  final int rarityIndex;

  const _WeightedRarity({
    required this.rarityName,
    required this.weight,
    required this.rarityIndex,
  });
}
