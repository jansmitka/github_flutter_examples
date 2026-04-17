import 'dart:async';

import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_quest.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/services/animations/move_widget_to_place.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/router/routes.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/missions_screen/application/bloc/mission_result_bloc.dart';
import 'package:fantarise/src/views/missions_screen/presentation/containers/mission_result_detail_section.dart';
import 'package:fantarise/src/views/missions_screen/presentation/containers/mission_result_middle_container.dart';
import 'package:fantarise/src/views/missions_screen/presentation/containers/user_loadout_section.dart';
import 'package:fantarise/src/widgetbook/containers/creature_container.dart';
import 'package:fantarise/src/widgetbook/wrappers/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MissionResultScreen extends StatefulWidget {
  final FAUser user;
  final FaMission mission;
  const MissionResultScreen(
      {super.key, required this.user, required this.mission});

  @override
  State<MissionResultScreen> createState() => _MissionResultScreenState();
}

class _MissionResultScreenState extends State<MissionResultScreen> {
  static const Duration kStepDuration = Duration(milliseconds: 800);
  static const Duration kBetweenStepsDelay = Duration(milliseconds: 2000);
  static const Duration kHideSectionsDuration = Duration(milliseconds: 500);

  late final MissionResultBloc bloc = getIt<MissionResultBloc>();
  final endKey = GlobalKey();
  int _lastStepToken = 0;
  bool _isAnimatingStep = false;
  bool _showActiveCreature = true;
  bool _showStepResultText = false;
  bool _detailHidden = false;
  bool _loadoutHidden = false;
  bool _hasCalledFinish = false;
  String? _lastAnimatedCreatureId;

  @override
  void initState() {
    super.initState();
    bloc.add(MissionResultEvent.init(
      widget.user,
      widget.mission,
    ));
  }

  GlobalKey? _creatureKeyForId(String id, MissionResultState state) {
    if (state.loadout == null) return null;
    final idx =
        state.loadout!.creatures.indexWhere((creature) => creature.id == id);
    if (idx < 0 || idx >= state.creaturesKeys.length) return null;
    return state.creaturesKeys[idx];
  }

  Future<void> _playStepAnimation(MissionResultState state) async {
    if (_isAnimatingStep || state.activeCreature == null) return;
    _isAnimatingStep = true;
    _showStepResultText = false;

    final showDuration = kBetweenStepsDelay ~/ 2;
    final initialDelay = kBetweenStepsDelay - showDuration;

    try {
      final fromKey = _creatureKeyForId(state.activeCreature!.id, state);
      final shouldAnimate = _lastAnimatedCreatureId != state.activeCreature!.id;
      if (shouldAnimate && fromKey != null && mounted) {
        setState(() {
          _showActiveCreature = false;
        });
        await animateWidgetMove(
          context: context,
          fromKey: fromKey,
          toKey: endKey,
          child: SizedBox(
            width: 60,
            height: 60,
            child: CreatureContainer(
              creature: state.activeCreature!,
            ),
          ),
          duration: kStepDuration,
        );
        if (mounted) {
          setState(() {
            _showActiveCreature = true;
          });
        }
      }
      // If we did not animate (missing keys or same creature), ensure the slot is visible.
      if (!shouldAnimate && mounted && !_showActiveCreature) {
        setState(() {
          _showActiveCreature = true;
        });
      }

      // Wait first half of the delay without showing the result text.
      await Future.delayed(initialDelay);

      // Show the step result text for the second half of the delay.
      if (mounted) {
        setState(() {
          _showStepResultText = true;
        });
      }
      await Future.delayed(showDuration);
      if (mounted) {
        setState(() {
          _showStepResultText = false;
        });
      }

      if (mounted && state.missionProgress == MissionProgress.inProgress) {
        bloc.add(const MissionResultEvent.progressToNextStep());
      }
      _lastAnimatedCreatureId = state.activeCreature?.id;
    } finally {
      _isAnimatingStep = false;
    }
  }

  void onQuestResultFinish(BuildContext context, MissionResultState state) {
    final navigator = getIt<NavigationService>();
    navigator.navigateTo(
      Routes.battleResultScreen,
      arguments: {
        'returnToRoute': Routes.missionsScreen,
        'user': widget.user,
        'isVictorious': state.playerWon,
        'playerCreatures': state.allCreatures,
        'rewardItems': state.mission!.rewardItems,
        'rewardCreatures': state.mission!.rewardCreatures,
        'rewardBaseExp': state.mission!.experience,
        'stamina': null,
        'rewardEmberstone': state.mission!.emberstoneReward,
      },
      isReplacement: true,
    );
  }

  void _resetHideTracking() {
    _detailHidden = false;
    _loadoutHidden = false;
    _hasCalledFinish = false;
  }

  void _markSectionHidden(String section, MissionResultState state) {
    if (_hasCalledFinish) return;
    if (section == 'detail') {
      _detailHidden = true;
    } else if (section == 'loadout') {
      _loadoutHidden = true;
    }
    if (_detailHidden && _loadoutHidden) {
      _hasCalledFinish = true;
      onQuestResultFinish(context, state);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FAScreenWrapper(
      screenName: 'quests_screen',
      title: 'Quest Results',
      useExpanded: true,
      useScrollable: false,
      useBgColor: true,
      canBack: true,
      child: BlocProvider.value(
        value: bloc,
        child: MultiBlocListener(
          listeners: [
            BlocListener<MissionResultBloc, MissionResultState>(
              listenWhen: (previous, current) =>
                  current.missionProgress == MissionProgress.inProgress &&
                  current.stepToken != previous.stepToken,
              listener: (context, state) {
                if (state.stepToken != _lastStepToken) {
                  _lastStepToken = state.stepToken;
                  _playStepAnimation(state);
                }
              },
            ),
            BlocListener<MissionResultBloc, MissionResultState>(
              listenWhen: (previous, current) =>
                  previous.missionProgress != current.missionProgress,
              listener: (context, state) {
                // Reset tracking whenever the quest progress changes to allow future callbacks.
                _resetHideTracking();
              },
            ),
          ],
          child: BlocBuilder<MissionResultBloc, MissionResultState>(
            builder: (context, state) {
              if (state.user == null ||
                  state.mission == null ||
                  state.loadout == null ||
                  (state.isLoading &&
                      state.missionProgress == MissionProgress.idle)) {
                return const Center(
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(
                      color: FAColors.primaryColor,
                    ),
                  ),
                );
              }

              final visibleObjectives =
                  state.missionProgress == MissionProgress.idle
                      ? state.mission!.objectives
                      : [
                          if (state.activeObjective != null)
                            state.activeObjective!,
                          ...state.pendingObjectives
                        ];
              final visibleCreatureIds =
                  state.missionProgress == MissionProgress.idle
                      ? state.loadout!.creatures.map((c) => c.id).toSet()
                      : state.waitingCreatures.map((c) => c.id).toSet();
              final isFinished =
                  state.missionProgress == MissionProgress.finished;

              return Column(
                children: [
                  _SlideFadeSwitcher(
                    isVisible: !isFinished,
                    alignment: Alignment.topCenter,
                    exitOffset: const Offset(0, 0.15),
                    duration: kHideSectionsDuration,
                    childKey: 'mission_result_detail_section',
                    onHideCompleted: () => _markSectionHidden('detail', state),
                    child: MissionResultDetailSection(
                      mission: state.mission!,
                      visibleObjectives: visibleObjectives,
                      activeObjective: state.activeObjective,
                      objectiveKeys: state.objectivesKeys,
                    ),
                  ),
                  MissionResultMiddleContainer(
                    state: state,
                    showStepResultText: _showStepResultText,
                    kBetweenStepsDelay: kBetweenStepsDelay,
                  ),
                  _SlideFadeSwitcher(
                    isVisible: !isFinished,
                    alignment: Alignment.bottomCenter,
                    exitOffset: const Offset(0, -0.15),
                    duration: kHideSectionsDuration,
                    childKey: 'user_loadout_section',
                    onHideCompleted: () => _markSectionHidden('loadout', state),
                    child: UserLoadoutSection(
                      loadout: state.loadout!,
                      creatureEndKey: endKey,
                      creatureKeys: state.creaturesKeys,
                      visibleCreatureIds: visibleCreatureIds,
                      activeCreature: state.activeCreature,
                      showActiveCreature: _showActiveCreature,
                      showEnd:
                          state.missionProgress == MissionProgress.finished,
                      playerCp: state.playerCp,
                      combatTraits: state.playerCombatTraits,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SlideFadeSwitcher extends StatefulWidget {
  final bool isVisible;
  final Widget child;
  final Offset exitOffset;
  final Duration duration;
  final Alignment alignment;
  final String childKey;
  final VoidCallback? onHideCompleted;

  const _SlideFadeSwitcher({
    required this.isVisible,
    required this.child,
    required this.exitOffset,
    required this.childKey,
    this.duration = const Duration(milliseconds: 400),
    this.alignment = Alignment.center,
    this.onHideCompleted,
  });

  @override
  State<_SlideFadeSwitcher> createState() => _SlideFadeSwitcherState();
}

class _SlideFadeSwitcherState extends State<_SlideFadeSwitcher> {
  Timer? _hideTimer;

  @override
  void didUpdateWidget(covariant _SlideFadeSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isVisible && !widget.isVisible) {
      _scheduleHideCallback();
    } else if (!oldWidget.isVisible && widget.isVisible) {
      _hideTimer?.cancel();
    }
  }

  void _scheduleHideCallback() {
    _hideTimer?.cancel();
    if (widget.onHideCompleted == null) return;
    _hideTimer = Timer(widget.duration, widget.onHideCompleted!);
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final contentKey = ValueKey('${widget.childKey}_visible');
    final placeholderKey = ValueKey('${widget.childKey}_hidden');

    return AnimatedSwitcher(
      duration: widget.duration,
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      layoutBuilder: (currentChild, previousChildren) => Stack(
        alignment: widget.alignment,
        clipBehavior: Clip.none,
        children: [
          ...previousChildren,
          if (currentChild != null) currentChild,
        ],
      ),
      transitionBuilder: (transitionChild, animation) {
        final isContent = transitionChild.key == contentKey;
        final curvedAnimation =
            CurvedAnimation(parent: animation, curve: Curves.easeInOut);

        if (!isContent) {
          return FadeTransition(
            opacity: curvedAnimation,
            child: transitionChild,
          );
        }

        final isSlidingOut = animation.status == AnimationStatus.reverse;
        final slideTween = Tween<Offset>(
          begin: isSlidingOut ? Offset.zero : -widget.exitOffset,
          end: isSlidingOut ? widget.exitOffset : Offset.zero,
        );

        return FadeTransition(
          opacity: curvedAnimation,
          child: SlideTransition(
            position: slideTween.animate(curvedAnimation),
            child: transitionChild,
          ),
        );
      },
      child: widget.isVisible
          ? KeyedSubtree(
              key: contentKey,
              child: widget.child,
            )
          : SizedBox.shrink(key: placeholderKey),
    );
  }
}
