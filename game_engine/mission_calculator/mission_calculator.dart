import 'dart:math';

import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_mission_objective.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creature_level.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/game_engine/creature_trait_rolling.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/constants/mission_name_generator.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/probabilities/quest_rewards_rolling_constants.dart';
import 'package:flutter/widgets.dart';

class MissionCalculator {
  final FaGameConfig _config;
  final Random _rng;
  final MissionNameGenerator _missionNameGenerator;
  final clock = getIt<FAClock>();

  MissionCalculator({
    required BuildContext context,
    required FaGameConfig config,
    Random? rng,
  })  : _config = config,
        _rng = rng ?? Random.secure(),
        _missionNameGenerator = MissionNameGenerator(context);

  FaMission createMissionByRarity(ItemRarity rarity) {
    final missionItem = _config.item(rarity.getMissionId());

    final missionName = rollMissionName(rarity);

    final secondsToComplete = getBaseMissionDuration(rarity);

    final staminaRequire = getMissionStamina(rarity);

    final image = missionItem!.image;
    final bgImage = _missionNameGenerator.getMissionBackground(missionName);

    final validUntil = clock.nowUtc().add(const Duration(days: 3));

    final experience = getBaseMissionExperience(rarity);

    final emberstoneReward = getMissionEmberstoneReward(rarity);
    final rewardItems = getMissionRewardsByRarity(rarity);
    final rewardCreatures = getMissionRewardCreaturesByRarity(rarity);
    final objectives = getMissionObjectives(rarity, missionName);

    double totalCp = 0;
    for (var obj in objectives) {
      totalCp += obj.combatPower;
    }

    return FaMission(
      name: missionName,
      loadoutId: null,
      secondsToComplete: secondsToComplete,
      experience: experience,
      staminaRequire: staminaRequire,
      emberstoneReward: emberstoneReward,
      rarity: rarity,
      totalCp: totalCp,
      image: image,
      bgImage: bgImage,
      finishesAt: null,
      validUntil: validUntil,
      rewardItems: rewardItems,
      rewardCreatures: rewardCreatures,
      objectives: objectives,
      isActive: false,
      isVictorious: false,
    );
  }

  String rollMissionName(ItemRarity rarity) {
    return _missionNameGenerator.getRandomMissionName(
      rarity: rarity,
      rng: _rng,
    );
  }

  int getBaseMissionDuration(ItemRarity rarity) {
    switch (rarity) {
      case ItemRarity.common:
        return 300;
      case ItemRarity.rare:
        return 300;
      case ItemRarity.epic:
        return 300;
      case ItemRarity.legendary:
        return 300;
      case ItemRarity.mythical:
        return 300;
      case ItemRarity.secret:
        return 300;
    }
    // switch (rarity) {
    //   case ItemRarity.common:
    //     return 60 * 60;
    //   case ItemRarity.rare:
    //     return 60 * 120;
    //   case ItemRarity.epic:
    //     return 60 * 180;
    //   case ItemRarity.legendary:
    //     return 60 * 240;
    //   case ItemRarity.mythical:
    //     return 60 * 300;
    //   case ItemRarity.secret:
    //     return 60 * 420;
    // }
  }

  int getMissionStamina(ItemRarity rarity) {
    switch (rarity) {
      case ItemRarity.common:
        return 4;
      case ItemRarity.rare:
        return 8;
      case ItemRarity.epic:
        return 12;
      case ItemRarity.legendary:
        return 16;
      case ItemRarity.mythical:
        return 20;
      case ItemRarity.secret:
        return 25;
    }
  }

  int getBaseMissionExperience(ItemRarity rarity) {
    final commonExp = FACreatureLevel.getXpForLevel(5) * 0.44;
    final rareExp = FACreatureLevel.getXpForLevel(13) * 0.4;
    final epicExp = FACreatureLevel.getXpForLevel(20) * 0.35;
    final legendaryExp = FACreatureLevel.getXpForLevel(37) * 0.33;
    final mythicalExp = FACreatureLevel.getXpForLevel(35) * 0.3;
    final secretExp = FACreatureLevel.getXpForLevel(18) * 0.5;

    final baseByRarity = <ItemRarity, double>{
      ItemRarity.common: commonExp,
      ItemRarity.rare: rareExp,
      ItemRarity.epic: epicExp,
      ItemRarity.legendary: legendaryExp,
      ItemRarity.mythical: mythicalExp,
      ItemRarity.secret: secretExp,
    };

    final varianceByRarity = <ItemRarity, double>{
      ItemRarity.common: 0.10,
      ItemRarity.rare: 0.15,
      ItemRarity.epic: 0.15,
      ItemRarity.legendary: 0.18,
      ItemRarity.mythical: 0.20,
      ItemRarity.secret: 0.15,
    };

    final base = baseByRarity[rarity]!;
    final variance = varianceByRarity[rarity]!;
    final min = base * (1 - variance);
    final max = base * (1 + variance);

    final rolled = min + _rng.nextDouble() * (max - min);
    return rolled.round();
  }

  int getMissionEmberstoneReward(ItemRarity rarity) {
    final range = emberstoneQuestRewards[rarity]!;
    final min = range.first;
    final max = range.last;
    if (min >= max) return min;

    return min + _rng.nextInt(max - min + 1);
  }

  List<FaItem> getMissionRewardsByRarity(
    ItemRarity rarity,
  ) {
    final obtainableItems =
        _config.items.where((item) => item.obtainableFromMissions).toList();
    if (obtainableItems.isEmpty) return [];

    final countMinMax = rewardItemsCountRange[rarity]!;
    final rewardsToPick = countMinMax.first +
        _rng.nextInt(countMinMax.last - countMinMax.first + 1);

    ItemRarity rollItemRarity() {
      final weights = rewardItemsWeights[rarity] ?? {};
      final entries = weights.entries.where((e) => e.value > 0).toList();
      if (entries.isEmpty) return ItemRarity.common;

      final total = entries.fold<double>(0, (sum, e) => sum + e.value);
      final roll = _rng.nextDouble() * total;

      double accu = 0;
      for (final e in entries) {
        accu += e.value;
        if (roll <= accu) return e.key;
      }
      return entries.last.key;
    }

    FaItem? pickItemOfRarity(ItemRarity target) {
      var pool =
          obtainableItems.where((item) => item.rarity == target).toList();

      if (pool.isEmpty) {
        for (int offset = 1; offset < ItemRarity.values.length; offset++) {
          final lowerIndex = target.index - offset;
          final higherIndex = target.index + offset;
          if (lowerIndex >= 0) {
            pool = obtainableItems
                .where((item) => item.rarity.index == lowerIndex)
                .toList();
          }
          if (pool.isNotEmpty) break;
          if (higherIndex < ItemRarity.values.length) {
            pool = obtainableItems
                .where((item) => item.rarity.index == higherIndex)
                .toList();
          }
          if (pool.isNotEmpty) break;
        }
      }

      if (pool.isEmpty) return null;
      return pool[_rng.nextInt(pool.length)];
    }

    int rollAmountForItem(ItemRarity itemRarity) {
      final range = amountItemsRanges[itemRarity]!;
      final min = range.first;
      final max = range.last;
      if (min == max) return min;

      final bias = rarity.index /
          (ItemRarity.values.length -
              1); // higher mission rarity -> higher floor
      final biasedMin =
          (min + ((max - min) * bias)).round().clamp(min, max).toInt();

      if (biasedMin >= max) return max;
      return biasedMin + _rng.nextInt(max - biasedMin + 1);
    }

    final rewards = <FaItem>[];
    for (var i = 0; i < rewardsToPick; i++) {
      final targetRarity = rollItemRarity();
      final item = pickItemOfRarity(targetRarity);
      if (item == null) break;

      final amount = rollAmountForItem(item.rarity);

      final existingIndex = rewards.indexWhere((r) => r.itemId == item.itemId);
      if (existingIndex >= 0) {
        final existing = rewards[existingIndex];
        final updatedAmount = (existing.amount ?? 0) + amount;
        rewards[existingIndex] = existing.copyWith(amount: updatedAmount);
      } else {
        rewards.add(item.copyWith(amount: amount));
      }
    }

    return rewards;
  }

  List<FaCreature> getMissionRewardCreaturesByRarity(
    ItemRarity rarity,
  ) {
    final rollChance = chanceOfCreatureByRarity[rarity] ?? 0;
    if (_rng.nextDouble() > rollChance) return [];

    final weights = creatureRarityWeights[rarity] ?? {};
    final entries = weights.entries.where((e) => e.value > 0).toList();
    if (entries.isEmpty) return [];

    final total = entries.fold<double>(0, (sum, e) => sum + e.value);
    final roll = _rng.nextDouble() * total;
    Rarity pickedRarity = entries.last.key;

    double acc = 0;
    for (final e in entries) {
      acc += e.value;
      if (roll <= acc) {
        pickedRarity = e.key;
        break;
      }
    }

    List<FaCreature> pool =
        _config.creatures.where((c) => c.rarity == pickedRarity).toList();

    if (pool.isEmpty) {
      for (int offset = 1; offset < Rarity.values.length; offset++) {
        final lowerIndex = pickedRarity.index - offset;
        final higherIndex = pickedRarity.index + offset;
        if (lowerIndex >= 0) {
          pool = _config.creatures
              .where((c) => c.rarity.index == lowerIndex)
              .toList();
        }
        if (pool.isNotEmpty) break;
        if (higherIndex < Rarity.values.length) {
          pool = _config.creatures
              .where((c) => c.rarity.index == higherIndex)
              .toList();
        }
        if (pool.isNotEmpty) break;
      }
    }

    if (pool.isEmpty) return [];

    final template = pool[_rng.nextInt(pool.length)];
    final withTraits = template.copyWith(
      traits: TraitRoller.rollTraits(forCreatureRarity: template.rarity),
      level: 1,
      experience: 0,
    );

    return [withTraits];
  }

  List<FaMissionObjective> getMissionObjectives(
    ItemRarity rarity,
    String missionName,
  ) {
    final objNames = _missionNameGenerator.getRandomObjectives(
      rarity: rarity,
      missionName: missionName,
      rng: _rng,
    );

    final baseCp = objCpByRarity[rarity]!.toDouble();
    final minCp = baseCp * 0.85;
    final maxCp = baseCp * 1.15;

    return objNames
        .map(
          (name) => FaMissionObjective(
            name: name,
            combatPower: minCp + _rng.nextDouble() * (maxCp - minCp),
          ),
        )
        .toList();
  }

  void printMission(FaMission mission) {
    debugPrint("============Quest Detail============");
    final buffer = StringBuffer()
      ..writeln(
          'Quest "${mission.name}" [${mission.rarity.name}] (${mission.id})')
      ..writeln(
        'duration: ${mission.secondsToComplete}s | xp: ${mission.experience} | stamina: ${mission.staminaRequire} | emberstones: ${mission.emberstoneReward}',
      )
      ..writeln(
        'active: ${mission.isActive} | victorious: ${mission.isVictorious} | validUntil: ${mission.validUntil} | finishesAt: ${mission.finishesAt}',
      )
      ..writeln('image: ${mission.image} | bgImage: ${mission.bgImage}');

    buffer.writeln('Objectives (${mission.objectives.length}):');
    for (final obj in mission.objectives) {
      buffer.writeln(
        ' - ${obj.name} (cp ${obj.combatPower.toStringAsFixed(1)})',
      );
    }

    buffer.writeln('Reward items (${mission.rewardItems.length}):');
    for (final item in mission.rewardItems) {
      final amount = item.amount;
      final amountPart = amount == null ? '' : ' x$amount';
      buffer.writeln(
        ' - [${item.rarity.name}] ${item.name} (${item.itemId})$amountPart',
      );
    }

    buffer.writeln('Reward creatures (${mission.rewardCreatures.length}):');
    for (final creature in mission.rewardCreatures) {
      final traits = creature.traits.map((t) => t.name).join(', ');
      final traitsPart = traits.isEmpty ? '' : ' | traits: $traits';
      buffer.writeln(
        ' - [${creature.rarity.name}] ${creature.name} lvl ${creature.level} (${creature.creatureId})$traitsPart',
      );
    }

    debugPrint(buffer.toString());
    debugPrint("====================================");
  }
}
