import 'package:fantarise/src/domain/extensions/int_time_extension.dart';
import 'package:fantarise/src/domain/extensions/string_extension.dart';
import 'package:fantarise/src/domain/models/fa_map_graph.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class EdgeDetailContainer extends StatelessWidget {
  final FaMapEdge edge;
  const EdgeDetailContainer({super.key, required this.edge});

  @override
  Widget build(BuildContext context) {
    return FAPadding.small(
      child: Column(
        children: [
          Text(
            edge.name,
            style: Theme.of(context).textTheme.titleSmall!,
          ),
          Text(
            edge.type.formatJsonString(),
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          if (edge.isLocked)
            FAPadding.xSmallVertical(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.lock,
                    size: 14,
                    color: FAColors.greyPrimary,
                  ),
                  FAPadding.xSmallHorizontal(
                    child: Text(
                      Loc.of(context).edgeDetailContainerLabelLocked,
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                    ),
                  )
                ],
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.access_time,
                size: 15,
                color: FAColors.travel,
              ),
              const SizedBox(
                width: 4,
              ),
              FAPadding.smallVertical(
                child: Text(
                  edge.travelTimeInSeconds!.toInt().secondsTotime(),
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(),
                ),
              ),
            ],
          ),
          Text(
            edge.metadata?.description ?? '',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(),
          ),
          const SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }
}
