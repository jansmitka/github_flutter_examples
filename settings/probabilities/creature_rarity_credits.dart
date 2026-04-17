import 'package:fantarise/src/services/enums/creature_enums.dart';

final creatureRarityCredits = <Rarity, int>{
  Rarity.common: 100,
  Rarity.rare: 120,
  Rarity.epic: 140,
  Rarity.legendary: 160,
  Rarity.mythical: 180,
  Rarity.secret: 200,
};

final creatureRarityNumberOfAbilities = <Rarity, Map<String, int>>{
  Rarity.common: {
    'min': 0,
    'max': 1,
  },
  Rarity.rare: {
    'min': 0,
    'max': 1,
  },
  Rarity.epic: {
    'min': 0,
    'max': 1,
  },
  Rarity.legendary: {
    'min': 0,
    'max': 2,
  },
  Rarity.mythical: {
    'min': 1,
    'max': 2,
  },
  Rarity.secret: {
    'min': 2,
    'max': 2,
  },
};

final creatureRarityAbilitiesWeights = <Rarity, Map<int, double>>{
  Rarity.common: {
    0: 0.8,
    1: 0.2,
  },
  Rarity.rare: {
    0: 0.5,
    1: 0.5,
  },
  Rarity.epic: {
    0: 0.2,
    1: 0.8,
  },
  Rarity.legendary: {
    0: 0.1,
    1: 0.8,
    2: 0.1,
  },
  Rarity.mythical: {
    1: 0.6,
    2: 0.4,
  },
  Rarity.secret: {
    2: 1.0,
  },
};

final creatureRarityAbilitiesRarityWeight = <Rarity, Map<Rarity, double>>{
  Rarity.common: {
    Rarity.common: 1.0,
  },
  Rarity.rare: {
    Rarity.common: 0.8,
    Rarity.rare: 0.2,
  },
  Rarity.epic: {
    Rarity.common: 0.2,
    Rarity.rare: 0.8,
  },
  Rarity.legendary: {
    Rarity.common: 0.2,
    Rarity.rare: 0.8,
  },
  Rarity.mythical: {
    Rarity.common: 0.2,
    Rarity.rare: 0.8,
  },
  Rarity.secret: {
    Rarity.common: 0.2,
    Rarity.rare: 0.8,
  },
};
