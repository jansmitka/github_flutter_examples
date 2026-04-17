import 'dart:math';

import 'package:fantarise/src/domain/models/inner_db/fa_ability.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/game_engine/battle/battle_state.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';

class BattleConfig {
  static const double creatureTypeAttackMultiplier =
      0.05; // multiplier for attacks based of creature type
  static const int powerCostOfItemUse = 50; // cost of item usage in battle
  static const int globalBattleDelayinMs = 1500; // delay between actions etc
}

class BattleDamagePreview {
  final int? value;
  final int modifierDelta;

  const BattleDamagePreview({
    required this.value,
    this.modifierDelta = 0,
  });

  bool get hasModifier => value != null && modifierDelta != 0;
}

double getCreatureAttackDemage(
  FaCreature attCreature,
  FaCreature defCreature, {
  bool includeTypeModifier = true,
}) {
  // (attack * (100 / (100 + defense)) * typeMod) - block
  final typeMod = includeTypeModifier
      ? getCreatureTypeAttackIncrease(attCreature, defCreature)
      : 1.0;

  return ((attCreature.attack * (100 / (100 + defCreature.defense))) *
          typeMod) -
      defCreature.block;
}

double getCreatureAbilityDemage(
  FaCreature attCreature,
  FaCreature defCreature,
  FaAbility ability, {
  bool includeTypeModifier = true,
}) {
  final referenceDamage = _getCreatureAbilityReferenceDemage(
    attCreature,
    defCreature,
    ability,
    includeTypeModifier: includeTypeModifier,
  );
  final abilityValue = ability.value?.toDouble() ?? 0;

  switch (ability.abilityValueType) {
    case AbilityValueType.flat:
      return abilityValue;
    case AbilityValueType.addition:
      return referenceDamage + abilityValue;
    case AbilityValueType.multiplier:
      return referenceDamage * abilityValue;
  }
}

BattleDamagePreview previewBasicAttackDamage({
  required BattleState state,
  required Side side,
}) {
  final attacker = state.loadoutFor(side).active;
  final defender = state.loadoutFor(side.opponent).active;
  if (attacker == null || defender == null || defender.currentStamina <= 0) {
    return const BattleDamagePreview(value: null);
  }

  final resolvedAttacker = _resolveActivePreviewCreature(state, side);
  final resolvedDefender = _resolveActivePreviewCreature(state, side.opponent);
  if (resolvedAttacker == null || resolvedDefender == null) {
    return const BattleDamagePreview(value: null);
  }

  final baseDamage = _normalizePreviewDamage(
    getCreatureAttackDemage(
      attacker,
      defender,
      includeTypeModifier: false,
    ),
  );
  final modifiedDamage = _normalizePreviewDamage(
    getCreatureAttackDemage(
      resolvedAttacker,
      resolvedDefender,
    ),
  );

  return BattleDamagePreview(
    value: modifiedDamage,
    modifierDelta: modifiedDamage - baseDamage,
  );
}

BattleDamagePreview previewAbilityDamage({
  required BattleState state,
  required Side side,
  required FaAbility ability,
}) {
  if (ability.abilityType != AbilityType.demage) {
    return const BattleDamagePreview(value: null);
  }

  final attacker = state.loadoutFor(side).active;
  final targetSide =
      ability.target == AbilityTarget.self ? side : side.opponent;
  final defender = state.loadoutFor(targetSide).active;
  if (attacker == null || defender == null || defender.currentStamina <= 0) {
    return const BattleDamagePreview(value: null);
  }

  final resolvedAttacker = _resolveActivePreviewCreature(state, side);
  final resolvedDefender = _resolveActivePreviewCreature(state, targetSide);
  if (resolvedAttacker == null || resolvedDefender == null) {
    return const BattleDamagePreview(value: null);
  }

  final baseDamage = _normalizePreviewDamage(
    getCreatureAbilityDemage(
      attacker,
      defender,
      ability,
      includeTypeModifier: false,
    ),
  );
  final modifiedDamage = _normalizePreviewDamage(
    getCreatureAbilityDemage(
      resolvedAttacker,
      resolvedDefender,
      ability,
    ),
  );

  return BattleDamagePreview(
    value: modifiedDamage,
    modifierDelta: modifiedDamage - baseDamage,
  );
}

double getIncreasedPower(double attack, double? powerMod) {
  //(100 / (100 + dmg delth))
  return ((100 / (100 + attack))) * (powerMod ?? 1);
}

int _normalizePreviewDamage(double rawDamage) {
  return max(1, rawDamage.round());
}

double _getCreatureAbilityReferenceDemage(
  FaCreature attCreature,
  FaCreature defCreature,
  FaAbility ability, {
  bool includeTypeModifier = true,
}) {
  final typeMod = includeTypeModifier
      ? getCreatureTypeAbilityIncrease(ability, defCreature)
      : 1.0;

  return ((attCreature.attack * (100 / (100 + defCreature.defense))) *
          typeMod) -
      defCreature.block;
}

FaCreature? _resolveActivePreviewCreature(BattleState state, Side side) {
  final active = state.loadoutFor(side).active;
  if (active == null) {
    return null;
  }

  final loadout = state.loadoutFor(side);
  return createResolvedBattleCreature(
    creature: active,
    sideCreatures: [active, ...loadout.loadout],
    extraEffects: _effectsAffectingSide(state, side),
  );
}

List<BattleEffect> _effectsAffectingSide(BattleState state, Side side) {
  final effects = <BattleEffect>[];

  for (final effect in state.playerSideEffects) {
    if (_targetsFor(effect, Side.player).contains(side)) {
      effects.add(effect);
    }
  }
  for (final effect in state.enemySideEffects) {
    if (_targetsFor(effect, Side.enemy).contains(side)) {
      effects.add(effect);
    }
  }
  for (final effect in state.environmentEffects) {
    if (_targetsFor(effect, null).contains(side)) {
      effects.add(effect);
    }
  }

  return effects;
}

List<Side> _targetsFor(BattleEffect effect, Side? owner) {
  switch (effect.target) {
    case EffectTarget.playerActive:
      if (owner == null) {
        return const [Side.player, Side.enemy];
      }
      return [owner];
    case EffectTarget.enemyActive:
      if (owner == null) {
        return const [Side.player, Side.enemy];
      }
      return [owner.opponent];
    case EffectTarget.bothActives:
      return const [Side.player, Side.enemy];
  }
}

double getCreatureTypeAttackIncrease(
  FaCreature attCreature,
  FaCreature defCreature,
) {
  switch (attCreature.type) {
    case Type.fire:
      if (defCreature.type == Type.water) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.grass) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.water:
      if (defCreature.type == Type.electric) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.fire) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.earth:
      if (defCreature.type == Type.wind) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.electric) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.wind:
      if (defCreature.type == Type.grass) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.earth) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.grass:
      if (defCreature.type == Type.fire) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.wind) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.electric:
      if (defCreature.type == Type.earth) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.water) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    default:
      return 1.0;
  }
  return 1.0;
}

double getCreatureTypeAbilityIncrease(
  FaAbility ability,
  FaCreature defCreature,
) {
  switch (ability.type) {
    case Type.fire:
      if (defCreature.type == Type.water) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.grass) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.water:
      if (defCreature.type == Type.electric) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.fire) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.earth:
      if (defCreature.type == Type.wind) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.electric) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.wind:
      if (defCreature.type == Type.grass) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.earth) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.grass:
      if (defCreature.type == Type.fire) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.wind) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    case Type.electric:
      if (defCreature.type == Type.earth) {
        return 1 - BattleConfig.creatureTypeAttackMultiplier;
      }
      if (defCreature.type == Type.water) {
        return 1 + BattleConfig.creatureTypeAttackMultiplier;
      }
      break;
    default:
      return 1.0;
  }
  return 1.0;
}
