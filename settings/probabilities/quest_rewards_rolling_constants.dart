import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';

final objCpByRarity = {
  ItemRarity.common: 10,
  ItemRarity.rare: 40,
  ItemRarity.epic: 85,
  ItemRarity.legendary: 120,
  ItemRarity.mythical: 185,
  ItemRarity.secret: 140,
};

// common: 30-50
// rare: 50-80
// epic: 80-120
// legendary: 120-160
// mythical: 150-200
// secret: 100-150
final emberstoneQuestRewards = <ItemRarity, List<int>>{
  ItemRarity.common: [30, 50],
  ItemRarity.rare: [50, 80],
  ItemRarity.epic: [80, 120],
  ItemRarity.legendary: [120, 160],
  ItemRarity.mythical: [150, 200],
  ItemRarity.secret: [100, 150],
};

// common: 1-2
// rare: 1-3
// epic: 2-3
// legendary: 2-4
// mythical: 3-4
// secret: 2-3
final rewardItemsCountRange = <ItemRarity, List<int>>{
  ItemRarity.common: [1, 2],
  ItemRarity.rare: [1, 3],
  ItemRarity.epic: [2, 3],
  ItemRarity.legendary: [2, 4],
  ItemRarity.mythical: [3, 4],
  ItemRarity.secret: [2, 3],
};

// common: 90% common 10% rare
// rare: 40% common 50% rare 10% epic
// epic: 10% common 40% rare 40% epic 10% legendary
// legendary: 15% rare 35% epic 40% legendary 10% mythical
// mythical: 20% epic 40% legendary 40% mythical
// secret: 15% rare 35% epic 50% legendary
final rewardItemsWeights = <ItemRarity, Map<ItemRarity, double>>{
  ItemRarity.common: {
    ItemRarity.common: 0.9,
    ItemRarity.rare: 0.1,
  },
  ItemRarity.rare: {
    ItemRarity.common: 0.4,
    ItemRarity.rare: 0.5,
    ItemRarity.epic: 0.1,
  },
  ItemRarity.epic: {
    ItemRarity.common: 0.1,
    ItemRarity.rare: 0.4,
    ItemRarity.epic: 0.4,
    ItemRarity.legendary: 0.1,
  },
  ItemRarity.legendary: {
    ItemRarity.rare: 0.15,
    ItemRarity.epic: 0.35,
    ItemRarity.legendary: 0.4,
    ItemRarity.mythical: 0.1,
  },
  ItemRarity.mythical: {
    ItemRarity.epic: 0.2,
    ItemRarity.legendary: 0.4,
    ItemRarity.mythical: 0.4,
  },
  ItemRarity.secret: {
    ItemRarity.rare: 0.15,
    ItemRarity.epic: 0.35,
    ItemRarity.legendary: 0.5,
  },
};

// common: 1-5 based off of quest rarity
// rare: 1-4 based off of quest rarity
// epic: 1-3 based off of quest rarity
// legendary: 1-2 based off of quest rarity
// mythical: 1-1 based off of quest rarity
// secret: 1-1 based off of quest rarity
final amountItemsRanges = <ItemRarity, List<int>>{
  ItemRarity.common: [1, 3],
  ItemRarity.rare: [1, 3],
  ItemRarity.epic: [1, 2],
  ItemRarity.legendary: [1, 1],
  ItemRarity.mythical: [1, 1],
  ItemRarity.secret: [1, 1],
};

// common: 10%
// rare: 15%
// epic: 20%
// legendary: 25%
// mythical: 30%
// secret: 100%
final chanceOfCreatureByRarity = <ItemRarity, double>{
  ItemRarity.common: 0.10,
  ItemRarity.rare: 0.15,
  ItemRarity.epic: 0.20,
  ItemRarity.legendary: 0.25,
  ItemRarity.mythical: 0.30,
  ItemRarity.secret: 1.00,
};

// common: 90% common 10% rare
// rare: 40% common 50% rare 10% epic
// epic: 10% common 40% rare 35% epic 5% legendary
// legendary: 20% rare 35% epic 40% legendary 5% mythical
// mythical: 25% epic 35% legendary 35% mythical 5% secret
// secret: 100% secret
final creatureRarityWeights = <ItemRarity, Map<Rarity, double>>{
  ItemRarity.common: {
    Rarity.common: 0.9,
    Rarity.rare: 0.1,
  },
  ItemRarity.rare: {
    Rarity.common: 0.4,
    Rarity.rare: 0.5,
    Rarity.epic: 0.1,
  },
  ItemRarity.epic: {
    Rarity.common: 0.1,
    Rarity.rare: 0.4,
    Rarity.epic: 0.35,
    Rarity.legendary: 0.05,
  },
  ItemRarity.legendary: {
    Rarity.rare: 0.20,
    Rarity.epic: 0.35,
    Rarity.legendary: 0.40,
    Rarity.mythical: 0.05,
  },
  ItemRarity.mythical: {
    Rarity.epic: 0.25,
    Rarity.legendary: 0.35,
    Rarity.mythical: 0.35,
    Rarity.secret: 0.05,
  },
  ItemRarity.secret: {
    Rarity.secret: 1.0,
  },
};
