import 'package:fantarise/src/domain/models/fa_battle_info.dart';
import 'package:fantarise/src/game_engine/battle/battle_log.dart';
import 'package:fantarise/src/game_engine/battle/battle_state.dart';
import 'package:fantarise/src/game_engine/battle/test/battle_engine_test_bloc.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BattleInfoContainer extends StatefulWidget {
  const BattleInfoContainer({super.key});

  @override
  State<BattleInfoContainer> createState() => _BattleInfoContainerState();
}

class _BattleInfoContainerState extends State<BattleInfoContainer> {
  static const double _height = 45;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height,
      width: double.infinity,
      child: BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
        buildWhen: (previous, current) =>
            previous.battleInfo != current.battleInfo,
        builder: (context, state) {
          final info = state.battleInfo;

          return ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 420),
                reverseDuration: const Duration(milliseconds: 240),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                layoutBuilder: (currentChild, previousChildren) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      ...previousChildren,
                      if (currentChild != null) currentChild,
                    ],
                  );
                },
                transitionBuilder: (child, animation) {
                  final offset = child is _AnimatedBattleInfoChild
                      ? child.slideOffset
                      : Offset.zero;
                  final curvedAnimation = CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                    reverseCurve: Curves.easeInCubic,
                  );

                  return FadeTransition(
                    opacity: curvedAnimation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: offset,
                        end: Offset.zero,
                      ).animate(curvedAnimation),
                      child: child,
                    ),
                  );
                },
                child: info == null
                    ? const SizedBox.shrink(
                        key: ValueKey('battle-info-placeholder'),
                      )
                    : _BattleInfoCard(
                        key: ValueKey(info.id),
                        info: info,
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}

abstract class _AnimatedBattleInfoChild extends StatelessWidget {
  const _AnimatedBattleInfoChild({super.key});

  Offset get slideOffset;
}

class _BattleInfoCard extends _AnimatedBattleInfoChild {
  final FaBattleInfo info;

  const _BattleInfoCard({
    super.key,
    required this.info,
  });

  @override
  Offset get slideOffset => info.slideOffset;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final valueColor = info.valueColor;

    // if (info.logType == BattleLogType.attack ||
    //     info.logType == BattleLogType.skill)
    //   return Container(
    //     child: Row(
    //       children: [],
    //     ),
    //   );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            info.accentColor.withValues(alpha: 0.18),
            Colors.white.withValues(alpha: 0.96),
          ],
        ),
        border: Border.all(
          color: info.accentColor.withValues(alpha: 0.45),
          width: 1.2,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Row(
        children: [
          _BattleSourcePill(
            label: info.sourceLabel,
            color: info.accentColor,
          ),
          const SizedBox(width: 6),
          _BattleInfoAsset(
            imagePath: info.imagePath,
            fallbackColor: info.accentColor,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  info.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: FAColors.textPrimary,
                    height: 1,
                  ),
                ),
                Text(
                  info.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(
                    color: FAColors.textSecondary.withValues(alpha: 0.82),
                    height: 1,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                info.arrowIcon,
                size: 14,
                color: info.accentColor,
              ),
              const SizedBox(width: 2),
              Text(
                info.outcomeText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  color: valueColor,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BattleSourcePill extends StatelessWidget {
  final String label;
  final Color color;

  const _BattleSourcePill({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: color.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
              height: 1,
              fontSize: 9,
            ),
      ),
    );
  }
}

class _BattleInfoAsset extends StatelessWidget {
  final String? imagePath;
  final Color fallbackColor;

  const _BattleInfoAsset({
    required this.imagePath,
    required this.fallbackColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: fallbackColor.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(2),
      child: imagePath == null
          ? DecoratedBox(
              decoration: BoxDecoration(
                color: fallbackColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(6),
              ),
            )
          : ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: FaImage(
                imagePath!,
                width: 20,
                height: 20,
                fit: BoxFit.cover,
              ),
            ),
    );
  }
}

extension _FaBattleInfoPresentationX on FaBattleInfo {
  IconData get arrowIcon {
    return switch (targetSide) {
      Side.enemy => Icons.arrow_upward_rounded,
      Side.player => Icons.arrow_downward_rounded,
      null => Icons.arrow_forward_rounded,
    };
  }

  Offset get slideOffset {
    return switch (targetSide) {
      Side.enemy => const Offset(0, -0.18),
      Side.player => const Offset(0, 0.18),
      null => Offset.zero,
    };
  }

  Color get accentColor {
    final value = outcomeValue;
    if (value == null) {
      return logType.getColor();
    }

    if (value < 0) {
      return FAColors.alertColor;
    }

    if (value > 0) {
      return FAColors.successColor;
    }

    return logType.getColor();
  }

  Color get valueColor {
    final value = outcomeValue;
    if (value == null) {
      return FAColors.textPrimary;
    }

    if (value < 0) {
      return FAColors.alertColor;
    }

    if (value > 0) {
      return FAColors.successColor;
    }

    return accentColor;
  }
}
