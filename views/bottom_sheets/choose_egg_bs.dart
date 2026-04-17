import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/views/bottom_sheets/components/item_detail_bs.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/components/inventory_slot.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class ChooseEggBS extends StatefulWidget {
  final List<FaItem> eggs;
  final FaItem incubator;
  const ChooseEggBS({
    super.key,
    required this.eggs,
    required this.incubator,
  });

  @override
  State<ChooseEggBS> createState() => _ChooseEggBSState();
}

class _ChooseEggBSState extends State<ChooseEggBS> {
  late FaItem selectedEgg;
  FaItem? selected;

  @override
  void initState() {
    super.initState();
  }

  void selectEgg(FaItem egg) {
    setState(() {
      selected = selected == egg ? null : egg;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FAPadding.largeHorizontal(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FAPadding.normalAll(
              top: false,
              left: false,
              right: false,
              child: Column(
                children: [
                  AnimatedSize(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: selected == null
                        ? const SizedBox.shrink()
                        : ItemDetailBS(item: selected!),
                  ),
                  FAPadding.normalVertical(
                    child: GridView.count(
                      crossAxisCount: 5,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: widget.eggs.map((egg) {
                        return InventorySlot(
                          item: egg,
                          onTap: () => selectEgg(egg),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
