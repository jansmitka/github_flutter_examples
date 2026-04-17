import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/game_engine/battle/battle_state.dart';

sealed class BattleCommand {
  Side get side;
}

class BasicAttack extends BattleCommand {
  @override
  final Side side;

  BasicAttack({required this.side});
}

class UseAbility extends BattleCommand {
  @override
  final Side side;
  final String abilityId;

  UseAbility({
    required this.side,
    required this.abilityId,
  });
}

class SwapActive extends BattleCommand {
  @override
  final Side side;
  final int newIndex;

  SwapActive({
    required this.side,
    required this.newIndex,
  });
}

class UseItem extends BattleCommand {
  @override
  final Side side;
  final String itemId;
  final double healAmount;

  UseItem({
    required this.side,
    required this.itemId,
    this.healAmount = 20,
  });
}

sealed class BattleStateEvent {}

class TurnStarted extends BattleStateEvent {
  final int turnNumber;

  TurnStarted(this.turnNumber);
}

class PlayerInputRequested extends BattleStateEvent {
  final Side side;

  PlayerInputRequested(this.side);
}

class EffectTriggered extends BattleStateEvent {
  final String id;
  final String target;

  EffectTriggered({
    required this.id,
    required this.target,
  });
}

class DamageApplied extends BattleStateEvent {
  final Side targetSide;
  final FaCreature target;
  final int amount;

  DamageApplied({
    required this.targetSide,
    required this.target,
    required this.amount,
  });
}

class Healed extends BattleStateEvent {
  final Side targetSide;
  final FaCreature target;
  final int amount;

  Healed({
    required this.targetSide,
    required this.target,
    required this.amount,
  });
}

class BuffApplied extends BattleStateEvent {
  final Side side;
  final BattleEffect effect;

  BuffApplied({
    required this.side,
    required this.effect,
  });
}

class BuffExpired extends BattleStateEvent {
  final Side side;
  final String id;

  BuffExpired({
    required this.side,
    required this.id,
  });
}

class PowerChanged extends BattleStateEvent {
  final Side side;
  final int totalPower;
  final int delta;

  PowerChanged({
    required this.side,
    required this.totalPower,
    required this.delta,
  });
}

class CreatureFainted extends BattleStateEvent {
  final Side side;
  final FaCreature target;

  CreatureFainted({
    required this.side,
    required this.target,
  });
}

class ActiveSwapped extends BattleStateEvent {
  final Side side;
  final int from;
  final int to;
  final String reason;

  ActiveSwapped({
    required this.side,
    required this.from,
    required this.to,
    required this.reason,
  });
}

class ActionSkipped extends BattleStateEvent {
  final Side side;
  final String reason;

  ActionSkipped({
    required this.side,
    required this.reason,
  });
}

class TurnEnded extends BattleStateEvent {
  final int turnNumber;

  TurnEnded(this.turnNumber);
}

class BattleEnded extends BattleStateEvent {
  final Side winner;

  BattleEnded(this.winner);
}

class TextLog extends BattleStateEvent {
  final String text;

  TextLog(this.text);
}
