import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/missions_screen/application/bloc/mission_result_bloc.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class MissionResultMiddleContainer extends StatelessWidget {
  final MissionResultState state;
  final bool showStepResultText;
  final Duration kBetweenStepsDelay;
  const MissionResultMiddleContainer(
      {super.key,
      required this.state,
      required this.showStepResultText,
      required this.kBetweenStepsDelay});

  @override
  Widget build(BuildContext context) {
    switch (state.missionProgress) {
      case MissionProgress.idle:
        return Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Center(
                child: PrimaryTextButton(
                  label: 'Start',
                  onTap: () {
                    context
                        .read<MissionResultBloc>()
                        .add(const MissionResultEvent.startMission());
                  },
                  isExpanded: false,
                  isDisabled: state.creaturesKeys.isEmpty,
                  isLoading: state.isMissionCalculating,
                ),
              ),
              const SizedBox(
                height: 25,
              ),
            ],
          ),
        );
      case MissionProgress.inProgress:
        return Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    key: const ValueKey('mission_current_success_rate'),
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedNumberText(
                        state.currentSuccessRate * 100,
                        curve: Curves.easeIn,
                        duration: const Duration(milliseconds: 500),
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(
                              fontWeight: FontWeight.w600,
                              fontStyle: FontStyle.italic,
                              color: FAColors.primaryColor,
                            ),
                        formatter: (value) => value.toStringAsFixed(2),
                      ),
                      Text(
                        Loc.of(context)
                            .missionResultMiddleContainerLabelPercentSuffix,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(
                              fontWeight: FontWeight.w600,
                              fontStyle: FontStyle.italic,
                              color: FAColors.primaryColor,
                            ),
                      ),
                    ],
                  ),
                  if (showStepResultText)
                    AnimatedTextKit(
                      key: ValueKey('result_${state.stepToken}'),
                      animatedTexts: [
                        ScaleAnimatedText(
                          state.currentStepPlayerWins ?? false ? 'Win' : 'Lose',
                          textStyle: Theme.of(context)
                              .textTheme
                              .headlineLarge!
                              .copyWith(
                                color: state.currentStepPlayerWins ?? false
                                    ? FAColors.successColor
                                    : FAColors.alertColor,
                                fontWeight: FontWeight.w600,
                                fontStyle: FontStyle.italic,
                              ),
                          duration: kBetweenStepsDelay ~/ 2, // show duration
                        ),
                      ],
                      displayFullTextOnTap: true,
                      stopPauseOnTap: true,
                      repeatForever: false,
                    ),
                  if (!showStepResultText)
                    const SizedBox(
                      height: 45,
                    ),
                ],
              ),
              const SizedBox(
                height: 25,
              ),
            ],
          ),
        );
      case MissionProgress.finished:
        return const Expanded(
          child: Center(
            child: SizedBox(),
          ),
        );
    }
  }
}
