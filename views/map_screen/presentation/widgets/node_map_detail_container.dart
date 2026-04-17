import 'package:fantarise/src/domain/extensions/getBiomeColor.dart';
import 'package:fantarise/src/domain/extensions/string_extension.dart';
import 'package:fantarise/src/domain/models/fa_map_graph.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/map_screen/application/bloc/map_bloc.dart';
import 'package:fantarise/src/views/map_screen/presentation/widgets/node_danger_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NodeMapDetailContainer extends StatelessWidget {
  final FaMapNode node;
  final EdgeInsetsGeometry labelPadding;
  final double labelRadius;
  final double labelBorderWidth;
  final double labelFontSize;
  final bool isSelected;
  final bool isVisible;
  const NodeMapDetailContainer({
    super.key,
    required this.node,
    required this.labelPadding,
    required this.labelRadius,
    required this.labelBorderWidth,
    required this.labelFontSize,
    required this.isSelected,
    required this.isVisible,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isVisible,
      child: GestureDetector(
        onTap: () =>
            context.read<MapBloc>().add(MapEvent.setSelectedNode(node)),
        child: Container(
          padding: labelPadding,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(labelRadius),
            border: Border.all(
              width: labelBorderWidth,
              color: isSelected ? FAColors.primaryColor : Colors.black,
            ),
          ),
          child: Column(
            children: [
              Text(
                node.name,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      fontSize: labelFontSize,
                    ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  NodeDangerWidget(
                    danger: node.danger,
                    iconSize: labelFontSize,
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FAIcon(
                        icon: FAIcons.biome,
                        color: FAColors.biome,
                        size: labelFontSize,
                      ),
                      Text(
                        node.metadata?.biome?.formatJsonString() ?? '',
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  color: node.metadata?.getBiomeColor(),
                                  fontSize: labelFontSize - 3,
                                ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
