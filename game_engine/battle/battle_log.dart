import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:flutter/material.dart';

class BattleLog {
  final int tick;
  final int turn;
  final String source;
  final String action;
  final String? actionLabel;
  final String description;
  final BattleLogType type;
  final DateTime createdAt;
  final String? creatureImage;
  final String? effectImage;
  final String? actionImage;
  final String? icon;

  final int? value;

  const BattleLog({
    required this.tick,
    required this.turn,
    required this.source,
    required this.action,
    this.actionLabel,
    required this.description,
    required this.type,
    required this.createdAt,
    this.creatureImage,
    this.effectImage,
    this.actionImage,
    this.icon,
    this.value,
  });

  @override
  String toString() {
    return '[t$turn|k$tick] $source/$action: $description';
  }
}

enum BattleLogType {
  system,
  attack,
  skill,
  creatureSwap,
  effect,
}

class BattleLogDefinition {
  final String action;
  final BattleLogType type;

  const BattleLogDefinition({
    required this.action,
    required this.type,
  });
}

class BattleLogDefinitions {
  const BattleLogDefinitions._();

  static const ignoredTick = BattleLogDefinition(
    action: 'ignored_tick',
    type: BattleLogType.system,
  );
  static const queueCommand = BattleLogDefinition(
    action: 'queue_command',
    type: BattleLogType.system,
  );
  static const turnStart = BattleLogDefinition(
    action: 'turn_start',
    type: BattleLogType.system,
  );
  static const awaitInput = BattleLogDefinition(
    action: 'await_input',
    type: BattleLogType.system,
  );
  static const skipAction = BattleLogDefinition(
    action: 'skip_action',
    type: BattleLogType.system,
  );
  static const turnEnd = BattleLogDefinition(
    action: 'turn_end',
    type: BattleLogType.system,
  );
  static const unsupportedCommand = BattleLogDefinition(
    action: 'unsupported_command',
    type: BattleLogType.system,
  );
  static const insufficientPower = BattleLogDefinition(
    action: 'insufficient_power',
    type: BattleLogType.system,
  );
  static const powerChanged = BattleLogDefinition(
    action: 'power_changed',
    type: BattleLogType.system,
  );
  static const skipAttack = BattleLogDefinition(
    action: 'skip_attack',
    type: BattleLogType.system,
  );
  static const pruneDefeated = BattleLogDefinition(
    action: 'prune_defeated',
    type: BattleLogType.system,
  );
  static const faint = BattleLogDefinition(
    action: 'faint',
    type: BattleLogType.system,
  );
  static const battleEnd = BattleLogDefinition(
    action: 'battle_end',
    type: BattleLogType.system,
  );
  static const setActive = BattleLogDefinition(
    action: 'set_active',
    type: BattleLogType.system,
  );

  static const stunned = BattleLogDefinition(
    action: 'stunned',
    type: BattleLogType.effect,
  );
  static const useItem = BattleLogDefinition(
    action: 'use_item',
    type: BattleLogType.effect,
  );
  static const applyEffect = BattleLogDefinition(
    action: 'apply_effect',
    type: BattleLogType.effect,
  );
  static const effectTrigger = BattleLogDefinition(
    action: 'effect_trigger',
    type: BattleLogType.effect,
  );
  static const effectDamage = BattleLogDefinition(
    action: 'damage',
    type: BattleLogType.effect,
  );
  static const effectHeal = BattleLogDefinition(
    action: 'heal',
    type: BattleLogType.effect,
  );
  static const effectExpire = BattleLogDefinition(
    action: 'expire',
    type: BattleLogType.effect,
  );

  static const attackMiss = BattleLogDefinition(
    action: 'miss',
    type: BattleLogType.attack,
  );
  static const attackDamage = BattleLogDefinition(
    action: 'damage',
    type: BattleLogType.attack,
  );
  static const skillMiss = BattleLogDefinition(
    action: 'miss',
    type: BattleLogType.skill,
  );
  static const skillDamage = BattleLogDefinition(
    action: 'damage',
    type: BattleLogType.skill,
  );
  static const skillHeal = BattleLogDefinition(
    action: 'heal',
    type: BattleLogType.skill,
  );

  static const swap = BattleLogDefinition(
    action: 'swap',
    type: BattleLogType.creatureSwap,
  );
  static const swapFailed = BattleLogDefinition(
    action: 'swap_failed',
    type: BattleLogType.creatureSwap,
  );
  static const autoSwap = BattleLogDefinition(
    action: 'auto_swap',
    type: BattleLogType.creatureSwap,
  );

  static BattleLogDefinition action(String action, BattleLogType type) {
    return BattleLogDefinition(action: action, type: type);
  }
}

extension BattleLogTypeExt on BattleLogType {
  String getIcon() {
    switch (this) {
      case BattleLogType.system:
        return FAIcons.itemType;
      case BattleLogType.attack:
        return FAIcons.itemType;
      case BattleLogType.skill:
        return FAIcons.itemRarity;
      case BattleLogType.creatureSwap:
        return FAIcons.itemRarity;
      case BattleLogType.effect:
        return FAIcons.itemRarity;
    }
  }

  Color getColor() {
    switch (this) {
      case BattleLogType.system:
        return FAColors.infoColor;
      case BattleLogType.attack:
        return FAColors.attack;
      case BattleLogType.skill:
        return FAColors.exp;
      case BattleLogType.creatureSwap:
        return FAColors.nodeTypeCoastal;
      case BattleLogType.effect:
        return FAColors.primaryColor;
    }
  }
}
