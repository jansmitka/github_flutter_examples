import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';

double battleEffectModifierValue(BattleEffect effect) {
  switch (effect.multiplierType) {
    case EffectMultiplierType.addition:
      return effect.value;
    case EffectMultiplierType.percentage:
      return effect.value / 100.0;
    case EffectMultiplierType.multiply:
      return effect.value - 1.0;
    case EffectMultiplierType.none:
      return 0.0;
  }
}

double extractBattleEffectBonus(
  List<BattleEffect>? effects, {
  required BattleEffectType type,
  EffectScope? scope,
  EffectOrigin? origin,
}) {
  if (effects == null || effects.isEmpty) return 0.0;

  return effects.fold<double>(0.0, (acc, effect) {
    if (effect.type != type) return acc;
    if (scope != null && effect.scope != scope) return acc;
    if (origin != null && effect.effectOrigin != origin) return acc;
    return acc + battleEffectModifierValue(effect);
  });
}
