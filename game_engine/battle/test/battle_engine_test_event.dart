part of 'battle_engine_test_bloc.dart';

@freezed
class BattleEngineTestEvent with _$BattleEngineTestEvent {
  const factory BattleEngineTestEvent.started(List<FaCreature> playerCreatures,
      FaBattle battleConfig, List<BattleEffect>? enviromentEffects) = _Started;
  const factory BattleEngineTestEvent.startBattle() = _StartBattle;
  const factory BattleEngineTestEvent.playerBasicAttack() = _PlayerBasicAttack;
  const factory BattleEngineTestEvent.playerUseAbility(String abilityId) =
      _PlayerUseAbility;
  const factory BattleEngineTestEvent.playerUsePotion() = _PlayerUsePotion;
  const factory BattleEngineTestEvent.swapSelectionRequested() =
      _SwapSelectionRequested;
  const factory BattleEngineTestEvent.swapSelectionCancelled() =
      _SwapSelectionCancelled;
  const factory BattleEngineTestEvent.playerSwap(int index) = _PlayerSwap;
}
