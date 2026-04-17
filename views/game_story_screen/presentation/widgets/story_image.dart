import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:flutter/material.dart';

class GameStoryImageContainer extends StatefulWidget {
  final String image;
  const GameStoryImageContainer({super.key, required this.image});

  @override
  State<GameStoryImageContainer> createState() =>
      _GameStoryImageContainerState();
}

class _GameStoryImageContainerState extends State<GameStoryImageContainer> {
  String? _displayedImage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _displayedImage = widget.image;
      });
    });
  }

  @override
  void didUpdateWidget(covariant GameStoryImageContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.image != widget.image) {
      setState(() {
        _displayedImage = widget.image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 1000),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) =>
          FadeTransition(opacity: animation, child: child),
      child: _displayedImage == null
          ? const SizedBox.expand(key: ValueKey('empty'))
          : SizedBox.expand(
              key: ValueKey(_displayedImage),
              child: TweenAnimationBuilder<double>(
                duration: const Duration(seconds: 7),
                tween: Tween<double>(begin: 1.0, end: 1.06),
                curve: Curves.easeOut,
                builder: (context, scale, child) => Transform.scale(
                  scale: scale,
                  alignment: Alignment.center,
                  child: child,
                ),
                child: FaImage(
                  _displayedImage!,
                  fit: BoxFit.cover,
                ),
              ),
            ),
    );
  }
}
