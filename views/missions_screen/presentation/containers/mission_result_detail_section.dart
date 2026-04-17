import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_mission_objective.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:implicitly_animated_reorderable_list_2/implicitly_animated_reorderable_list_2.dart';
import 'package:implicitly_animated_reorderable_list_2/transitions.dart';

class MissionResultDetailSection extends StatelessWidget {
  final FaMission mission;
  final List<FaMissionObjective> visibleObjectives;
  final FaMissionObjective? activeObjective;
  final List<GlobalKey> objectiveKeys;
  const MissionResultDetailSection({
    super.key,
    required this.mission,
    required this.visibleObjectives,
    required this.activeObjective,
    required this.objectiveKeys,
  });

  final _detailHeight = 200.0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Background card with fade – fixed height, does not constrain the objectives column.
        Positioned(
          left: 0,
          right: 0,
          height: _detailHeight,
          child: ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.black, Colors.black, Colors.transparent],
              stops: [0.0, 0.2, 1.0], // keep opaque, then fade to transparent
            ).createShader(bounds),
            blendMode:
                BlendMode.dstIn, // keeps the destination, uses shader as alpha
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 500),
              decoration: BoxDecoration(
                color: FAColors.generalBg,
                border: Border.all(color: mission.rarity.getColor(), width: 2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: FAPadding.normalAll(
                child: Column(
                  children: [
                    Text(mission.name,
                        style: Theme.of(context).textTheme.headlineMedium),
                    Text(mission.rarity.name,
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  color: mission.rarity.getColor(),
                                  fontWeight: FontWeight.bold,
                                )),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Objectives column sits above and defines the overall height.
        Padding(
          padding: const EdgeInsets.only(top: 50),
          child: FAPadding.normalAll(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ImplicitlyAnimatedList<FaMissionObjective>(
                items: visibleObjectives,
                areItemsTheSame: (a, b) => a == b,
                reverse: true, // show the next objective at the bottom first
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                insertDuration: const Duration(milliseconds: 400),
                removeDuration: const Duration(milliseconds: 650),
                padding: EdgeInsets.zero,
                itemBuilder: (context, animation, obj, i) {
                  final idx = mission.objectives.indexWhere((o) => o == obj);
                  final isActive = activeObjective == obj;
                  final key = idx >= 0 && idx < objectiveKeys.length
                      ? objectiveKeys[idx]
                      : null;

                  return SizeFadeTransition(
                    animation: animation,
                    axisAlignment: -1,
                    child: _ObjectiveTile(
                      containerKey: key,
                      objective: obj,
                      isActive: isActive,
                    ),
                  );
                },
                removeItemBuilder: (context, animation, oldObj) {
                  final idx = mission.objectives.indexWhere((o) => o == oldObj);
                  final isActive = activeObjective == oldObj;
                  final key = idx >= 0 && idx < objectiveKeys.length
                      ? objectiveKeys[idx]
                      : null;

                  final shake = TweenSequence<double>([
                    TweenSequenceItem(
                        tween: Tween(begin: 0.0, end: -8.0), weight: 1),
                    TweenSequenceItem(
                        tween: Tween(begin: -8.0, end: 8.0), weight: 2),
                    TweenSequenceItem(
                        tween: Tween(begin: 8.0, end: -6.0), weight: 2),
                    TweenSequenceItem(
                        tween: Tween(begin: -6.0, end: 6.0), weight: 2),
                    TweenSequenceItem(
                        tween: Tween(begin: 6.0, end: 0.0), weight: 1),
                  ]).animate(
                    CurvedAnimation(
                      parent: ReverseAnimation(animation),
                      curve: Curves.easeInOut,
                    ),
                  );

                  return FadeTransition(
                    opacity: CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOut,
                    ),
                    child: SizeTransition(
                      sizeFactor: animation,
                      axisAlignment: -1,
                      child: AnimatedBuilder(
                        animation: shake,
                        builder: (context, child) => Transform.translate(
                          offset: Offset(shake.value, 0),
                          child: child,
                        ),
                        child: _ObjectiveTile(
                          containerKey: key,
                          objective: oldObj,
                          isActive: isActive,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        )
      ],
    );
  }
}

class _ObjectiveTile extends StatelessWidget {
  final FaMissionObjective objective;
  final bool isActive;
  final Key? containerKey;

  const _ObjectiveTile({
    required this.objective,
    required this.isActive,
    this.containerKey,
  });

  @override
  Widget build(BuildContext context) {
    return FAPadding.smallVertical(
      child: Container(
        key: containerKey,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isActive ? FAColors.primaryColor : FAColors.greyPrimary,
          ),
        ),
        child: FAPadding.normalHorizontal(
          child: FAPadding.smallVertical(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  objective.name,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.normal,
                      ),
                ),
                Text(
                  objective.combatPower.toStringAsFixed(2),
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: isActive
                            ? FAColors.primaryColor
                            : FAColors.greyPrimary,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
