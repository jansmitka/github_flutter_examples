import 'package:fantarise/src/domain/models/inner_db/fa_battle_effects.dart';
import 'package:fantarise/src/game_engine/battle/test/battle_engine_test_bloc.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/battle_info_container.dart';
import 'package:fantarise/src/views/battle_screen/presentation/widgets/creaturre_header.dart';
import 'package:fantarise/src/views/collection_screen/presentation/widgets/creature_stats.dart';
import 'package:fantarise/src/widgetbook/containers/creature_stamina_container.dart';
import 'package:fantarise/src/widgetbook/containers/effects_lists/effects_row_container.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/traits_list_container.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:fantarise/src/widgetbook/painters/container_border_transparent_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActiveCreaturesContainer extends StatefulWidget {
  const ActiveCreaturesContainer({super.key});

  @override
  State<ActiveCreaturesContainer> createState() =>
      _ActiveCreaturesContainerState();
}

class _ActiveCreaturesContainerState extends State<ActiveCreaturesContainer> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
      builder: (context, state) {
        if (!state.initialized) {
          return const SizedBox.shrink();
        }
        final battleState = state.battleState;
        if (battleState == null) {
          return const SizedBox.shrink();
        }
        return const SizedBox(
          width: 250,
          height:
              430, // TODO zmenit na procentuelni pomer screen height, min 430px
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //Enemy creature container
              EnemyCreatureContainer(),

              //attacks/effects etc happening container
              BattleInfoContainer(),

              //Player creature container
              PlayerCreatureContainer(),
            ],
          ),
        );
      },
    );
  }
}

class PlayerCreatureContainer extends StatefulWidget {
  const PlayerCreatureContainer({super.key});

  @override
  State<PlayerCreatureContainer> createState() =>
      _PlayerCreatureContainerState();
}

class _PlayerCreatureContainerState extends State<PlayerCreatureContainer> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
      builder: (context, state) {
        if (!state.initialized || state.battleState == null) {
          return const SizedBox.shrink();
        }
        final activeCreature = state.battleState!.player.active;
        if (activeCreature == null) {
          return const SizedBox.shrink();
        }

        final creatureBuffs = activeCreature.battleEffects
            ?.where((effect) => effect.category == BattleEffectCategory.buff)
            .toList();

        final creatureDebuffs = activeCreature.battleEffects
            ?.where((effect) => effect.category == BattleEffectCategory.debuff)
            .toList();
        final hasBuffs = creatureBuffs != null && creatureBuffs.isNotEmpty;
        final hasDebuffs =
            creatureDebuffs != null && creatureDebuffs.isNotEmpty;

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: CustomPaint(
            foregroundPainter: BottomFadeBorderPainter(
              color: activeCreature.rarity.getColor(),
              strokeWidth: 3,
              borderRadius: 20,
              direction: BorderTransitionDirection.bottomToTop,
            ),
            child: FAPadding.normalAll(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FaImage(
                        activeCreature.image,
                        width: 75,
                        height: 75,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CreatureHeader(
                              creature: activeCreature,
                            ),
                            FAPadding.xSmallVertical(
                              child: CreatureStaminaContainer(
                                creature: activeCreature,
                                fontSize: 13,
                                height: 5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (hasBuffs)
                        Flexible(
                          child: FAPadding.xSmallVertical(
                            child: BattleEffectsRow(
                              effects: creatureBuffs,
                              size: 25,
                              alignment: MainAxisAlignment.start,
                            ),
                          ),
                        ),
                      if (hasBuffs && hasDebuffs) const SizedBox(width: 8),
                      if (hasDebuffs)
                        Flexible(
                          child: FAPadding.xSmallVertical(
                            child: BattleEffectsRow(
                              effects: creatureDebuffs,
                              size: 25,
                              alignment: MainAxisAlignment.start,
                            ),
                          ),
                        ),
                    ],
                  ),
                  FAPadding.smallVertical(
                    child: CreatureStatsContainer(creature: activeCreature),
                  ),
                  FAPadding.xSmallVertical(
                    child: TraitsRowWithTitleContainer(
                      traits: activeCreature.traits,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class EnemyCreatureContainer extends StatefulWidget {
  const EnemyCreatureContainer({super.key});

  @override
  State<EnemyCreatureContainer> createState() => _EnemyCreatureContainerState();
}

class _EnemyCreatureContainerState extends State<EnemyCreatureContainer> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
      builder: (context, state) {
        if (!state.initialized || state.battleState == null) {
          return const SizedBox.shrink();
        }
        final activeCreature = state.battleState!.enemy.active;
        if (activeCreature == null) {
          return const SizedBox.shrink();
        }

        final creatureBuffs = activeCreature.battleEffects
            ?.where((effect) => effect.category == BattleEffectCategory.buff)
            .toList();

        final creatureDebuffs = activeCreature.battleEffects
            ?.where((effect) => effect.category == BattleEffectCategory.debuff)
            .toList();
        final hasBuffs = creatureBuffs != null && creatureBuffs.isNotEmpty;
        final hasDebuffs =
            creatureDebuffs != null && creatureDebuffs.isNotEmpty;

        return Column(
          children: [
            // CreatureContainer(creature: activeCreature),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: CustomPaint(
                foregroundPainter: BottomFadeBorderPainter(
                  color: activeCreature.rarity.getColor(),
                  strokeWidth: 3,
                  borderRadius: 20,
                  direction: BorderTransitionDirection.topToBottom,
                ),
                child: FAPadding.normalAll(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      FAPadding.xSmallVertical(
                        child: TraitsRowWithTitleContainer(
                          traits: activeCreature.traits,
                        ),
                      ),
                      FAPadding.smallVertical(
                        child: CreatureStatsContainer(creature: activeCreature),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (hasBuffs)
                            Flexible(
                              child: FAPadding.xSmallVertical(
                                child: BattleEffectsRow(
                                  effects: creatureBuffs,
                                  size: 25,
                                  alignment: MainAxisAlignment.start,
                                ),
                              ),
                            ),
                          if (hasBuffs && hasDebuffs) const SizedBox(width: 8),
                          if (hasDebuffs)
                            Flexible(
                              child: FAPadding.xSmallVertical(
                                child: BattleEffectsRow(
                                  effects: creatureDebuffs,
                                  size: 25,
                                  alignment: MainAxisAlignment.start,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                CreatureHeader(
                                  creature: activeCreature,
                                ),
                                FAPadding.xSmallVertical(
                                  child: CreatureStaminaContainer(
                                    creature: activeCreature,
                                    fontSize: 13,
                                    height: 5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          FaImage(
                            activeCreature.image,
                            width: 75,
                            height: 75,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
