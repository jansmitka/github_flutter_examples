import 'dart:ui';

import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:flutter/material.dart';

class GameStoryTextWidget extends StatefulWidget {
  final String text;
  const GameStoryTextWidget({
    super.key,
    required this.text,
  });

  @override
  State<GameStoryTextWidget> createState() => _GameStoryTextWidgetState();
}

class _GameStoryTextWidgetState extends State<GameStoryTextWidget> {
  List<TextSpan> _buildTextSpans(String text, TextStyle baseStyle) {
    final matches = RegExp(r'\*\*(.+?)\*\*').allMatches(text).toList();
    if (matches.isEmpty) {
      return [TextSpan(text: text, style: baseStyle)];
    }

    final spans = <TextSpan>[];
    var currentIndex = 0;
    for (final match in matches) {
      if (match.start > currentIndex) {
        spans.add(TextSpan(
          text: text.substring(currentIndex, match.start),
          style: baseStyle,
        ));
      }
      final highlighted = match.group(1);
      if (highlighted != null && highlighted.isNotEmpty) {
        spans.add(TextSpan(
          text: highlighted,
          style: baseStyle.copyWith(color: FAColors.alertColor),
        ));
      }
      currentIndex = match.end;
    }
    if (currentIndex < text.length) {
      spans.add(TextSpan(
        text: text.substring(currentIndex),
        style: baseStyle,
      ));
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodyLarge!.copyWith(
          color: FAColors.generalBg,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        );
    const horizontalPadding = 6.0;
    const verticalPadding = 3.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxTextWidth = constraints.maxWidth.isFinite
            ? (constraints.maxWidth - (horizontalPadding * 2))
                .clamp(0.0, double.infinity)
            : double.infinity;
        final textSpans = _buildTextSpans(widget.text, textStyle);
        final textPainter = TextPainter(
          text: TextSpan(style: textStyle, children: textSpans),
          textAlign: TextAlign.center,
          textDirection: Directionality.of(context),
        )..layout(maxWidth: maxTextWidth);

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 1000),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) {
            final fade = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
              reverseCurve: Curves.easeIn,
            );
            final isIncoming = child.key == ValueKey(widget.text);
            final offsetAnimation = Tween<Offset>(
              begin:
                  isIncoming ? const Offset(0, 0.08) : const Offset(0, -0.08),
              end: Offset.zero,
            ).animate(animation);
            return FadeTransition(
              opacity: fade,
              child: SlideTransition(
                position: offsetAnimation,
                child: child,
              ),
            );
          },
          child: ClipRRect(
            key: ValueKey(widget.text),
            borderRadius: BorderRadius.circular(12),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                color: Colors.black.withAlpha(70),
                child: SizedBox(
                  width: textPainter.width,
                  height: textPainter.height,
                  child: Text.rich(
                    TextSpan(style: textStyle, children: textSpans),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
