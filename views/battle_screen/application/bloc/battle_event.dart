part of 'battle_bloc.dart';

@freezed
class BattleEvent with _$BattleEvent {
  const factory BattleEvent.init({
    required String userId,
    required FaLoadout loadout,
    required FaBattle battle,
  }) = _Init;

  const factory BattleEvent.startBattle() = _StartBattle;
  const factory BattleEvent.userChanged(FAUser user) = _UserChanged;
  const factory BattleEvent.progressToNextStep() = _ProgressToNextStep;
  const factory BattleEvent.playerBasicAttack() = _PlayerBasicAttack;
  const factory BattleEvent.playerUseAbility(String abilityId) = _PlayerUseAbility;
  const factory BattleEvent.playerUseItem({
    @Default('battle_potion') String itemId,
    @Default(20) double healAmount,
  }) = _PlayerUseItem;
  const factory BattleEvent.playerSwap(int index) = _PlayerSwap;
}
