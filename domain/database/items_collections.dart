import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';

class FAItemsID {
  // Chests
  static const String commonChest = "common_chest";
  static const String rareChest = "rare_chest";
  static const String epicChest = "epic_chest";
  static const String legendaryChest = "legendary_chest";
  static const String mythicalChest = "mythical_chest";

  // Currencies
  static const String emberstone = "emberstone";

  // Potions
  static const String healthPotion = "health_potion";
  static const String speedPotion = "speed_potion";
  static const String attackPotion = "attack_potion";
  static const String defensePotion = "defense_potion";
  static const String expPotion = "exp_potion";

  // Eggs
  static const String commonEgg = "common_egg";
  static const String rareEgg = "rare_egg";
  static const String epicEgg = "epic_egg";
  static const String legendaryEgg = "legendary_egg";

  // Incubators
  static const String commonIncubator = "common_incubator";
  static const String rareIncubator = "rare_incubator";
  static const String epicIncubator = "epic_incubator";
  static const String legendaryIncubator = "legendary_incubator";
}

class FAItemsEffect {
  // Battle Effects
  static const String battleEffectsId = "battle_effects_id";
  // Chests
  static const String hatchTimeReduction = "hatch_time_reduction_percentage";
  // Status Effects
  static const String attackBonus = "attack_bonus";
  static const String defenseBonus = "defense_bonus";
  static const String speedBonus = "speed_bonus";
  static const String attackMultiplier = "attack_multiplier";
  static const String defenseMultiplier = "defense_multiplier";
  static const String speedMultiplier = "speed_multiplier";

  //other mods
  static const String expBonusPercentage = "exp_bonus_percentage";
  static const String emberstoneBonusPercentage = "emberstone_bonus_percentage";
  static const String battleSuccessRateBonusPercentage =
      "battle_success_rate_bonus_percantage";
  static const String statsBonus = "stats_bonus";
  static const String statsBonusPercentage = "stats_bonus_percentage";
  static const String durationFights = "duration_fights";

  // crafting
  static const String createsItem = "creates_item";
  static const String itemsNeeded = "items_needed";

  //Extractors
  static const String extractedTrait = "extracted_trait";
}

TraitStat? getItemModStat(String modKey) {
  switch (modKey) {
    case FAItemsEffect.attackBonus:
      return TraitStat.attack;
    case FAItemsEffect.defenseBonus:
      return TraitStat.defense;
    case FAItemsEffect.speedBonus:
      return TraitStat.speed;
    case FAItemsEffect.attackMultiplier:
      return TraitStat.attack;
    case FAItemsEffect.defenseMultiplier:
      return TraitStat.defense;
    case FAItemsEffect.speedMultiplier:
      return TraitStat.speed;
    //exp
    case FAItemsEffect.expBonusPercentage:
      return TraitStat.expGain;
  }
  return null;
}

ModifierOp? getItemModOp(String modKey) {
  switch (modKey) {
    case FAItemsEffect.attackBonus:
      return ModifierOp.add;
    case FAItemsEffect.defenseBonus:
      return ModifierOp.add;
    case FAItemsEffect.speedBonus:
      return ModifierOp.add;
    case FAItemsEffect.attackMultiplier:
      return ModifierOp.multiply;
    case FAItemsEffect.defenseMultiplier:
      return ModifierOp.multiply;
    case FAItemsEffect.speedMultiplier:
      return ModifierOp.multiply;
    //exp
    case FAItemsEffect.expBonusPercentage:
      return ModifierOp.multiply;
  }
  return null;
}
