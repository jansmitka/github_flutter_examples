import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/services/enums/inventory_sort_enum.dart';
import 'package:fantarise/src/views/bottom_sheets/components/item_detail_bs.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/components/inventory_slot.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class IncubatorReturn {
  final FaItem? item;
  final bool? flag;

  IncubatorReturn.item(this.item) : flag = null;
  IncubatorReturn.flag(this.flag) : item = null;
}

class ChooseIncubatorBS extends StatefulWidget {
  final List<FaItem> incubators;
  final FaItem egg;
  final int hatchingLimit;
  const ChooseIncubatorBS({
    super.key,
    required this.incubators,
    required this.egg,
    required this.hatchingLimit,
  });

  @override
  State<ChooseIncubatorBS> createState() => _ChooseIncubatorBSState();
}

class _ChooseIncubatorBSState extends State<ChooseIncubatorBS> {
  late FaItem selectedIncubator;
  FaItem? selected;

  @override
  void initState() {
    super.initState();
  }

  void selectSort(InventorySort sort) {
    Navigator.pop(context, sort);
  }

  void selectIncubator(FaItem incubator) {
    setState(() {
      selected = selected == incubator ? null : incubator;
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
                      children: widget.incubators.map((incubator) {
                        return InventorySlot(
                          item: incubator,
                          onTap: () => selectIncubator(incubator),
                        );
                      }).toList(),
                    ),
                  ),
                  FAPadding.large(
                    bottom: false,
                    child: PrimaryTextButton(
                      label: 'No Incubator',
                      isFilled: false,
                      onTap: () => Navigator.pop(
                        context,
                        IncubatorReturn.flag(true),
                      ),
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
