import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FAIcon extends StatelessWidget {
  final String icon;
  final double size;
  final Color color;

  const FAIcon({
    super.key,
    required this.icon,
    this.size = 24,
    this.color = FAColors.primarySwatch,
  });

  @override
  Widget build(BuildContext context) {
    final isSvg = icon.toLowerCase().endsWith('.svg');

    if (isSvg) {
      return SvgPicture.asset(
        icon,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    }

    // PNG / JPG / WebP etc.
    return Image.asset(
      icon,
      width: size,
      height: size,
      color: color,
      colorBlendMode: BlendMode.srcIn,
      filterQuality: FilterQuality.high,
    );
  }
}
