import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:flutter/material.dart';

class ItemImage extends StatelessWidget {
  final String imagePath;
  final bool expand;
  const ItemImage({
    super.key,
    required this.imagePath,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        return SizedBox(
          width: c.maxWidth,
          height: c.maxHeight,
          child: FittedBox(
              fit: BoxFit.contain,
              child: FaImage(
                imagePath,
                expandOnTuch: expand,
              )),
        );
      },
    );
  }
}
