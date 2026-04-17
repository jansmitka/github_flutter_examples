import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/game_engine/creature_trait_rolling.dart';

TraitRollConfig commonCreatureTraitConfig = const TraitRollConfig(
  traitCountWeights: [
    Weighted(0, 70),
    Weighted(1, 30)
  ], // 70% 0 traits, 30% 1 trait
  rarityWeights: [
    Weighted(TraitRarity.common, 90),
    Weighted(TraitRarity.rare, 10)
  ], // if 1 trait rolled, then 90% to get common, 10% to get rare
);
TraitRollConfig rareCreatureTraitConfig = const TraitRollConfig(
  traitCountWeights: [Weighted(0, 50), Weighted(1, 40), Weighted(2, 10)],
  rarityWeights: [
    Weighted(TraitRarity.common, 40),
    Weighted(TraitRarity.rare, 50),
    Weighted(TraitRarity.epic, 10),
  ],
);
TraitRollConfig epicCreatureTraitConfig = const TraitRollConfig(
  traitCountWeights: [Weighted(1, 60), Weighted(2, 35), Weighted(3, 5)],
  rarityWeights: [
    Weighted(TraitRarity.rare, 30),
    Weighted(TraitRarity.epic, 60),
    Weighted(TraitRarity.legendary, 10),
  ],
);
TraitRollConfig legendaryCreatureTraitConfig = const TraitRollConfig(
  traitCountWeights: [Weighted(1, 40), Weighted(2, 45), Weighted(3, 15)],
  rarityWeights: [
    Weighted(TraitRarity.epic, 40),
    Weighted(TraitRarity.legendary, 55),
    Weighted(TraitRarity.mythical, 5),
  ],
);
TraitRollConfig mythicalCreatureTraitConfig = const TraitRollConfig(
  traitCountWeights: [Weighted(2, 60), Weighted(3, 40)],
  rarityWeights: [
    Weighted(TraitRarity.legendary, 20),
    Weighted(TraitRarity.mythical, 80),
  ],
);
