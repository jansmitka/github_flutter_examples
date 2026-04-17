import 'package:fantarise/src/services/enums/creature_sort_enum.dart';
import 'package:fantarise/src/widgetbook/buttons/sort_type_button.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class LoadoutSortBs extends StatefulWidget {
  final CreatureSort sort;
  const LoadoutSortBs({super.key, required this.sort});

  @override
  State<LoadoutSortBs> createState() => _LoadoutSortBsState();
}

class _LoadoutSortBsState extends State<LoadoutSortBs> {
  late CreatureSort selectedSort;

  @override
  void initState() {
    super.initState();
    selectedSort = widget.sort;
  }

  void selectSort(CreatureSort sort) {
    Navigator.pop(context, sort);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FAPadding.largeHorizontal(
        child: FAPadding.normalVertical(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FAPadding.normalAll(
                top: false,
                left: false,
                right: false,
                child: GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 4,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: CreatureSort.values.map((type) {
                    return SortTypeButton(
                      iconPath: type.getIcon(),
                      isAsc: type.isAscending(),
                      isSelected: selectedSort == type,
                      onTap: () => selectSort(type),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
