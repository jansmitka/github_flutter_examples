import 'package:flutter/material.dart';

/// Page transition that:
/// 1) Fades the previous screen into white
/// 2) Then fades the new screen in from white
class WhiteFlashPageTransitionsBuilder extends PageTransitionsBuilder {
  const WhiteFlashPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // Don't animate the very first route
    if (route.isFirst) return child;

    // Respect your isAnimated flag in route arguments
    final args = route.settings.arguments;
    final shouldAnimate = !(args is Map && args['isAnimated'] == false);
    if (!shouldAnimate) return child;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = Curves.easeInOut.transform(animation.value);

        // Phase split: 0–0.5 = fade to white, 0.5–1 = fade new page in
        double whiteOpacity;
        double childOpacity;

        if (t <= 0.5) {
          final phase = t / 0.5; // 0 → 1
          whiteOpacity = phase;
          childOpacity = 0.0;
        } else {
          final phase = (t - 0.5) / 0.5; // 0 → 1
          whiteOpacity = 1.0;
          childOpacity = phase;
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            // White overlay that covers the old screen
            Opacity(
              opacity: whiteOpacity,
              child: const ColoredBox(color: Colors.white),
            ),

            // New page fading in from white
            Opacity(
              opacity: childOpacity,
              child: child,
            ),
          ],
        );
      },
    );
  }
}
