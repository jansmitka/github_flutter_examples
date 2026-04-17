import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:fantarise/src/game_engine/battle/test/battle_engine_test_bloc.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BattlePowerContainer extends StatelessWidget {
  const BattlePowerContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
      builder: (context, state) {
        if (state.battleState == null) {
          return const SizedBox.shrink();
        }
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Row(
                children: [
                  const FAIcon(
                    icon: FAIcons.energy,
                    color: FAColors.energy,
                    size: 20,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  AnimatedNumberText(
                    state.battleState?.enemyPower ?? 0,
                    curve: Curves.easeIn,
                    duration: const Duration(milliseconds: 500),
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontStyle: FontStyle.italic,
                        color: FAColors.energy),
                    formatter: (value) => value.toStringAsFixed(0),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 24,
            ),
            Center(
              child: Row(
                children: [
                  const FAIcon(
                    icon: FAIcons.energy,
                    color: FAColors.energy,
                    size: 20,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  AnimatedNumberText(
                    state.battleState?.playerPower ?? 0,
                    curve: Curves.easeIn,
                    duration: const Duration(milliseconds: 500),
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontStyle: FontStyle.italic,
                        color: FAColors.energy),
                    formatter: (value) => value.toStringAsFixed(0),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
