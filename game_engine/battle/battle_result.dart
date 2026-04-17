import 'package:fantarise/src/game_engine/battle/battle_events/battle_events.dart';
import 'package:fantarise/src/game_engine/battle/battle_log.dart';
import 'package:fantarise/src/game_engine/battle/battle_state.dart';

enum BattleFrameType {
  setup,
  awaitingInput,
  turnStart,
  environment,
  battleEffect,
  action,
  swap,
  turnEnd,
  battleEnd,
}

class BattleFrame {
  final BattleFrameType type;
  final BattleState state;
  final List<BattleStateEvent> events;
  final List<BattleLog> logs;

  const BattleFrame({
    required this.type,
    required this.state,
    required this.events,
    required this.logs,
  });
}

class EngineResult {
  final BattleState state;
  final List<BattleFrame> frames;
  final Side? awaitingInputFrom;
  final BattleCommand? preparedEnemyCommand;

  const EngineResult({
    required this.state,
    required this.frames,
    required this.awaitingInputFrom,
    required this.preparedEnemyCommand,
  });
}
