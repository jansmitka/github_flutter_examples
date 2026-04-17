import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/views/bottom_sheets/choose_incubator_bs.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class ItemDetailBS extends StatelessWidget {
  final FaItem item;
  const ItemDetailBS({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return FAPadding.normalVertical(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            item.image,
            width: 100,
            height: 100,
          ),
          const SizedBox(width: 15),

          // Take the remaining width in the Row
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min, // don't force full height
              children: [
                Text(
                  item.description,
                  softWrap: true,
                ),
                const SizedBox(height: 15),
                PrimaryTextButton(
                  label: 'Use',
                  isExpanded: false,
                  onTap: () =>
                      Navigator.pop(context, IncubatorReturn.item(item)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
