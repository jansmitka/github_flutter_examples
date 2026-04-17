import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creature_traits.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/game_engine/items_calculator/items_calculator.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';

double getCreatureExpModifier(List<FaCreature> creatures, FaCreature creature) {
  final accountModifier = _sumModifier(
      creatures.expand((c) => c.traits), TraitScope.account, TraitStat.expGain);
  final creatureModifier =
      _sumModifier(creature.traits, TraitScope.creature, TraitStat.expGain);
  final loadoutItemBonus = _sumItemBonusForCreatures(
    creatures,
    BattleEffectType.expModifier,
    EffectScope.loadout,
  );
  final creatureItemBonus = _sumItemBonusForCreature(
    creature,
    BattleEffectType.expModifier,
    EffectScope.creature,
  );
  final itemBonus = loadoutItemBonus + creatureItemBonus;

  return accountModifier + creatureModifier + itemBonus;
}

double getCreaturesEmberstoneModifier(List<FaCreature> creatures) {
  final accountModifier = _sumModifier(creatures.expand((c) => c.traits),
      TraitScope.account, TraitStat.emberstoneDrops);
  return accountModifier;
}

Map<String, double> getItemSuccessRateModifiersByCreature(
    List<FaCreature> creatures) {
  final loadoutBonus = _sumItemBonusForCreatures(
    creatures,
    BattleEffectType.battleSuccessRateModifier,
    EffectScope.loadout,
  );

  final result = <String, double>{};
  for (final creature in creatures) {
    final creatureBonus = _sumItemBonusForCreature(
      creature,
      BattleEffectType.battleSuccessRateModifier,
      EffectScope.creature,
    );
    result[creature.id] = loadoutBonus + creatureBonus;
  }

  return result;
}

List<CreatureTrait> filterCratureTraitsByStats(
    List<CreatureTrait> traits, List<TraitStat> stats) {
  final statSet = stats.toSet();
  final filtered = <CreatureTrait>[];
  for (final trait in traits) {
    for (final mod in trait.mods) {
      if (statSet.contains(mod.stat)) {
        filtered.add(trait);
        break;
      }
    }
  }
  return filtered;
}

List<CreatureTrait> getCreatureActiveTraitsByStat(
    List<FaCreature> cratures, FaCreature creature, TraitStat stat) {
  final seen = <CreatureTrait>{};
  final ordered = <CreatureTrait>[];

  void addTrait(CreatureTrait trait) {
    if (seen.add(trait)) ordered.add(trait);
  }

  // Creature-scoped traits for the specific creature first
  for (final trait in creature.traits) {
    if (_hasStat(trait, TraitScope.creature, stat)) {
      addTrait(trait);
    }
  }

  // Then account-wide traits across all creatures
  for (final c in cratures) {
    for (final trait in c.traits) {
      if (_hasStat(trait, TraitScope.account, stat)) {
        addTrait(trait);
      }
    }
  }

  return ordered;
}

List<CreatureTrait> getCreaturesActiveAWTraitsByStat(
    List<FaCreature> creatures, TraitStat stat) {
  final seen = <CreatureTrait>{};
  final ordered = <CreatureTrait>[];

  void addTrait(CreatureTrait trait) {
    if (seen.add(trait)) ordered.add(trait);
  }

  // Then account-wide traits across all creatures
  for (final c in creatures) {
    for (final trait in c.traits) {
      if (_hasStat(trait, TraitScope.account, stat)) {
        addTrait(trait);
      }
    }
  }

  return ordered;
}

// Helpers
double _sumModifier(
    Iterable<CreatureTrait> traits, TraitScope scope, TraitStat stat) {
  final seen = <CreatureTrait>{};
  var total = 0.0;

  for (final trait in traits) {
    if (!seen.add(trait)) continue;
    if (trait.scope != scope) continue;

    total += trait.mods
        .where((m) => m.stat == stat)
        .fold<double>(0, (acc, mod) => acc + mod.value);
  }

  return total;
}

bool _hasStat(CreatureTrait trait, TraitScope scope, TraitStat stat) {
  if (trait.scope != scope) return false;
  return trait.mods.any((m) => m.stat == stat);
}

double _sumItemBonusForCreature(
  FaCreature creature,
  BattleEffectType type,
  EffectScope scope,
) {
  return extractBattleEffectBonus(
    creature.battleEffects,
    type: type,
    scope: scope,
  );
}

double _sumItemBonusForCreatures(
  Iterable<FaCreature> creatures,
  BattleEffectType type,
  EffectScope scope,
) {
  var total = 0.0;
  for (final creature in creatures) {
    total += _sumItemBonusForCreature(creature, type, scope);
  }
  return total;
}
