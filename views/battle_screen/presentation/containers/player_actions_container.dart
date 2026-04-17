import 'package:fantarise/src/domain/models/inner_db/fa_ability.dart';
import 'package:fantarise/src/game_engine/battle/battle_configs/battle_configs.dart';
import 'package:fantarise/src/game_engine/battle/battle_state.dart';
import 'package:fantarise/src/game_engine/battle/test/battle_engine_test_bloc.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/battle_screen/presentation/widgets/basic_player_actions.dart';
import 'package:fantarise/src/views/battle_screen/presentation/widgets/battle_action_value_label.dart';
import 'package:fantarise/src/views/battle_screen/presentation/widgets/player_creature_ability.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PlayerActionsContainer extends StatelessWidget {
  const PlayerActionsContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
      builder: (context, state) {
        final bloc = context.read<BattleEngineTestBloc>();
        final battleState = state.battleState;
        final waitingForPlayer = state.awaitingInputFrom == Side.player;
        final actionDisabled = state.battleEnded || !waitingForPlayer;
        final isSelectingSwapTarget = state.isSelectingSwapTarget;
        if (battleState == null) {
          return const SizedBox.shrink();
        }
        final activeCreature = battleState.player.active;
        if (activeCreature == null) {
          return const SizedBox.shrink();
        }
        final basicAttackPreview = previewBasicAttackDamage(
          state: battleState,
          side: Side.player,
        );

        if (battleState.tick != 0) {
          return SizedBox(
            height: 100,
            child: getActionBtnsPerAbilities(
              activeCreature.abilities,
              basicAttackPreview,
              state,
            ),
          );
        }

        if (battleState.tick != 0) {
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BasicBattleActionButton(
                    icon: FAIcons.attack,
                    iconColor: FAColors.typeFire,
                    label: Loc.of(context).battleBasicAttack,
                    value: basicAttackPreview.value,
                    valueModifier: basicAttackPreview.modifierDelta,
                    isDisabled: actionDisabled,
                    onTap: actionDisabled
                        ? null
                        : () => bloc.add(
                            const BattleEngineTestEvent.playerBasicAttack()),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  BasicBattleActionButton(
                    icon: FAIcons.swap,
                    iconColor: FAColors.swap,
                    // label: Loc.of(context).battleSwap,
                    isDisabled: actionDisabled,
                    isSelected: isSelectingSwapTarget,
                    onTap: actionDisabled
                        ? null
                        : () => bloc.add(
                              isSelectingSwapTarget
                                  ? const BattleEngineTestEvent
                                      .swapSelectionCancelled()
                                  : const BattleEngineTestEvent
                                      .swapSelectionRequested(),
                            ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  BasicBattleActionButton(
                    icon: FAIcons.backpack,
                    iconColor: FAColors.backpack,
                    // label: Loc.of(context).battleSwap,
                    isDisabled: actionDisabled,
                    // isSelected: isSelectingSwapTarget,
                    onTap: null,
                    // onTap: actionDisabled
                    //     ? null
                    //     : () => bloc.add(
                    //           isSelectingSwapTarget
                    //               ? const BattleEngineTestEvent
                    //                   .swapSelectionCancelled()
                    //               : const BattleEngineTestEvent
                    //                   .swapSelectionRequested(),
                    //         ),
                  ),
                ],
              ),
              if (activeCreature.abilities.isNotEmpty)
                Column(
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: activeCreature.abilities.map((ability) {
                        final abilityDisabled = actionDisabled ||
                            battleState.playerPower < ability.energyCost ||
                            !ability.hasRemainingUsage;
                        final abilityPreview = previewAbilityDamage(
                          state: battleState,
                          side: Side.player,
                          ability: ability,
                        );

                        return CreatureAbilityContainer(
                          ability: ability,
                          value: abilityPreview.value,
                          valueModifier: abilityPreview.modifierDelta,
                          onTap: abilityDisabled
                              ? null
                              : () => bloc.add(
                                    BattleEngineTestEvent.playerUseAbility(
                                      ability.id.isNotEmpty
                                          ? ability.id
                                          : ability.abilityId,
                                    ),
                                  ),
                          isDisabled: abilityDisabled,
                        );
                      }).toList(),
                    ),
                  ],
                ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget getActionBtnsPerAbilities(
    List<FaAbility> abilities,
    BattleDamagePreview basicAttackDemage,
    BattleEngineTestState state,
  ) {
    switch (abilities.length) {
      case 0:
        return NoAbilitiesActionBar(
          basicAttackDemage: basicAttackDemage,
          state: state,
        );
      case 1:
        return OneAbilityActionBar(
          abilities: abilities,
          basicAttackDemage: basicAttackDemage,
          state: state,
        );
      case 2:
        return TwoAbilitiesActionBar(
          abilities: abilities,
          basicAttackDemage: basicAttackDemage,
          state: state,
        );
      default:
        return NoAbilitiesActionBar(
          basicAttackDemage: basicAttackDemage,
          state: state,
        );
    }
  }
}

class NoAbilitiesActionBar extends StatelessWidget {
  final BattleDamagePreview basicAttackDemage;
  final BattleEngineTestState state;
  const NoAbilitiesActionBar(
      {super.key, required this.basicAttackDemage, required this.state});

  @override
  Widget build(BuildContext context) {
    final actionDisabled =
        state.battleEnded || !(state.awaitingInputFrom == Side.player);
    return Row(
      children: [
        Container(
          color: Colors.green,
        ),
        Container(
          color: Colors.blue,
        ),
      ],
    );
  }
}

class OneAbilityActionBar extends StatelessWidget {
  final List<FaAbility> abilities;
  final BattleDamagePreview basicAttackDemage;
  final BattleEngineTestState state;
  const OneAbilityActionBar(
      {super.key,
      required this.abilities,
      required this.basicAttackDemage,
      required this.state});

  @override
  Widget build(BuildContext context) {
    final actionDisabled =
        state.battleEnded || !(state.awaitingInputFrom == Side.player);
    return Row(
      children: [
        Container(
          color: Colors.green,
        ),
        Container(
          color: Colors.blue,
        ),
      ],
    );
  }
}

class TwoAbilitiesActionBar extends StatelessWidget {
  final List<FaAbility> abilities;
  final BattleDamagePreview basicAttackDemage;
  final BattleEngineTestState state;
  const TwoAbilitiesActionBar(
      {super.key,
      required this.abilities,
      required this.basicAttackDemage,
      required this.state});

  @override
  Widget build(BuildContext context) {
    final actionDisabled =
        state.battleEnded || !(state.awaitingInputFrom == Side.player);
    final bloc = context.read<BattleEngineTestBloc>();
    return Row(
      children: [
        Expanded(
          flex: 7,
          child: Column(
            children: abilities.map((ability) {
              final abilityPreview = previewAbilityDamage(
                state: state.battleState!,
                side: Side.player,
                ability: ability,
              );
              final abilityDisabled = actionDisabled ||
                  state.battleState!.playerPower < ability.energyCost ||
                  !ability.hasRemainingUsage;
              return Expanded(
                flex: 1,
                child: FAPadding.xSmall(
                  child: GestureDetector(
                    onTap: abilityDisabled
                        ? null
                        : () => bloc.add(
                              BattleEngineTestEvent.playerUseAbility(
                                ability.id.isNotEmpty
                                    ? ability.id
                                    : ability.abilityId,
                              ),
                            ),
                    child: NeumorphicContainer(
                      borderRadius: 10,
                      child: AbilityWidgetUI(
                        ability: ability,
                        preview: abilityPreview,
                        isDisabled: actionDisabled,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 1,
                child: FAPadding.xSmall(
                  child: GestureDetector(
                    onTap: actionDisabled
                        ? null
                        : () => bloc.add(
                            const BattleEngineTestEvent.playerBasicAttack()),
                    child: NeumorphicContainer(
                      borderRadius: 10,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          FAIcon(
                            icon: FAIcons.attack,
                            color: actionDisabled
                                ? FAColors.greyPrimary
                                : FAColors.attack,
                          ),
                          BattleActionValueLabel(
                            value: basicAttackDemage.value,
                            modifierDelta: basicAttackDemage.modifierDelta,
                            isDisabled: actionDisabled,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      flex: 1,
                      child: FAPadding.xSmall(
                        child: GestureDetector(
                          onTap: actionDisabled
                              ? null
                              : () => bloc.add(
                                    state.isSelectingSwapTarget
                                        ? const BattleEngineTestEvent
                                            .swapSelectionCancelled()
                                        : const BattleEngineTestEvent
                                            .swapSelectionRequested(),
                                  ),
                          child: NeumorphicContainer(
                            borderRadius: 10,
                            child: FAPadding.small(
                              child: FAIcon(
                                icon: FAIcons.swap,
                                color: actionDisabled
                                    ? FAColors.greyPrimary
                                    : FAColors.swap,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: FAPadding.xSmall(
                        child: GestureDetector(
                          onTap: () {},
                          child: NeumorphicContainer(
                            borderRadius: 10,
                            child: FAPadding.small(
                              child: FAIcon(
                                icon: FAIcons.backpack,
                                color: actionDisabled
                                    ? FAColors.greyPrimary
                                    : FAColors.backpack,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AbilityWidgetUI extends StatelessWidget {
  final FaAbility ability;
  final BattleDamagePreview preview;
  final bool isDisabled;
  const AbilityWidgetUI({
    super.key,
    required this.ability,
    required this.preview,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: FaImage(
                ability.image,
                height: 30,
                width: 30,
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            FAPadding.xSmallVertical(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  FAIcon(
                    icon: FAIcons.energy,
                    color: isDisabled ? FAColors.greyPrimary : FAColors.energy,
                    size: 8,
                  ),
                  Text(
                    ability.energyCost.toString(),
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: isDisabled
                              ? FAColors.greyPrimary
                              : FAColors.energy,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
        Text(
          ability.name,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: isDisabled ? FAColors.greyPrimary : FAColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
        ),
        FAPadding.smallHorizontal(
          child: BattleActionValueLabel(
            value: preview.value,
            modifierDelta: preview.modifierDelta,
            isDisabled: isDisabled,
          ),
        ),
      ],
    );
  }
}
