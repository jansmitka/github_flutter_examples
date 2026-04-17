import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/game_engine/battle/battle_log.dart';

enum Side { player, enemy }

extension SideX on Side {
  Side get opponent => this == Side.player ? Side.enemy : Side.player;
  String get label => this == Side.player ? 'Player' : 'Enemy';
}

class BattleState {
  final int tick;
  final int turnNumber;
  final bool started;

  final LoadoutState player;
  final LoadoutState enemy;

  final int playerPower;
  final int enemyPower;

  final List<BattleEffect> environmentEffects;
  final List<BattleEffect> playerSideEffects;
  final List<BattleEffect> enemySideEffects;

  final Side? awaitingInputFrom;
  final bool ended;
  final Side? winner;
  final List<BattleLog> logs;

  const BattleState({
    required this.tick,
    required this.turnNumber,
    required this.started,
    required this.player,
    required this.enemy,
    required this.playerPower,
    required this.enemyPower,
    required this.environmentEffects,
    required this.playerSideEffects,
    required this.enemySideEffects,
    required this.awaitingInputFrom,
    required this.ended,
    required this.winner,
    required this.logs,
  });

  factory BattleState.initial({
    required List<FaCreature> playerCreatures,
    required List<FaCreature> enemyCreatures,
    List<BattleEffect> environmentEffects = const [],
    List<BattleEffect> playerSideEffects = const [],
    List<BattleEffect> enemySideEffects = const [],
    bool isBossEncounter = false,
  }) {
    if (playerCreatures.isEmpty || enemyCreatures.isEmpty) {
      throw ArgumentError('Both player and enemy loadouts must be non-empty.');
    }

    return BattleState(
      tick: 0,
      turnNumber: 0,
      started: false,
      player: LoadoutState(
        loadout: List<FaCreature>.from(playerCreatures),
        active: null,
        isBossEncounter: isBossEncounter,
      ),
      enemy: LoadoutState(
        loadout: List<FaCreature>.from(enemyCreatures),
        active: null,
        isBossEncounter: isBossEncounter,
      ),
      playerPower: 0,
      enemyPower: 0,
      environmentEffects: List<BattleEffect>.from(environmentEffects),
      playerSideEffects: List<BattleEffect>.from(playerSideEffects),
      enemySideEffects: List<BattleEffect>.from(enemySideEffects),
      awaitingInputFrom: null,
      ended: false,
      winner: null,
      logs: const [],
    );
  }

  LoadoutState loadoutFor(Side side) => side == Side.player ? player : enemy;

  int powerFor(Side side) => side == Side.player ? playerPower : enemyPower;

  List<BattleEffect> sideEffectsFor(Side side) =>
      side == Side.player ? playerSideEffects : enemySideEffects;

  BattleState copyWith({
    int? tick,
    int? turnNumber,
    bool? started,
    LoadoutState? player,
    LoadoutState? enemy,
    int? playerPower,
    int? enemyPower,
    List<BattleEffect>? environmentEffects,
    List<BattleEffect>? playerSideEffects,
    List<BattleEffect>? enemySideEffects,
    Side? awaitingInputFrom,
    bool clearAwaitingInput = false,
    bool? ended,
    Side? winner,
    bool clearWinner = false,
    List<BattleLog>? logs,
  }) {
    return BattleState(
      tick: tick ?? this.tick,
      turnNumber: turnNumber ?? this.turnNumber,
      started: started ?? this.started,
      player: player ?? this.player,
      enemy: enemy ?? this.enemy,
      playerPower: playerPower ?? this.playerPower,
      enemyPower: enemyPower ?? this.enemyPower,
      environmentEffects: environmentEffects ?? this.environmentEffects,
      playerSideEffects: playerSideEffects ?? this.playerSideEffects,
      enemySideEffects: enemySideEffects ?? this.enemySideEffects,
      awaitingInputFrom: clearAwaitingInput
          ? null
          : (awaitingInputFrom ?? this.awaitingInputFrom),
      ended: ended ?? this.ended,
      winner: clearWinner ? null : (winner ?? this.winner),
      logs: logs ?? this.logs,
    );
  }

  BattleState withLoadout(Side side, LoadoutState loadout) {
    if (side == Side.player) {
      return copyWith(player: loadout);
    }
    return copyWith(enemy: loadout);
  }

  BattleState withPower(Side side, int power) {
    if (side == Side.player) {
      return copyWith(playerPower: power);
    }
    return copyWith(enemyPower: power);
  }

  BattleState withSideEffects(Side side, List<BattleEffect> effects) {
    if (side == Side.player) {
      return copyWith(playerSideEffects: effects);
    }
    return copyWith(enemySideEffects: effects);
  }
}

class LoadoutState {
  final List<FaCreature> loadout;
  final FaCreature? active;
  final bool isBossEncounter;

  const LoadoutState({
    required this.loadout,
    required this.active,
    required this.isBossEncounter,
  });

  bool get hasAvailableCreature =>
      ((active?.currentStamina ?? 0) > 0) ||
      loadout.any((c) => c.currentStamina > 0);

  bool get isDefeated => !hasAvailableCreature;

  List<FaCreature> get livingCreatures => [
        if ((active?.currentStamina ?? 0) > 0) active!,
        ...loadout.where((c) => c.currentStamina > 0),
      ];

  LoadoutState copyWith({
    List<FaCreature>? loadout,
    FaCreature? active,
    bool clearActive = false,
    bool? isBossEncounter,
  }) {
    return LoadoutState(
      loadout: loadout ?? this.loadout,
      active: clearActive ? null : (active ?? this.active),
      isBossEncounter: isBossEncounter ?? this.isBossEncounter,
    );
  }

  LoadoutState updateCreatureAt(int index, FaCreature creature) {
    final next = List<FaCreature>.from(loadout);
    next[index] = creature;
    return copyWith(loadout: next);
  }

  LoadoutState updateActive(FaCreature creature) {
    return copyWith(active: creature);
  }

  int? nextAvailableIndex() {
    for (var i = 0; i < loadout.length; i++) {
      if (loadout[i].currentStamina > 0) {
        return i;
      }
    }
    return null;
  }
}
