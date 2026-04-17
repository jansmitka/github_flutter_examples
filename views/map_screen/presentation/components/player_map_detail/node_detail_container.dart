import 'package:fantarise/src/domain/extensions/getBiomeColor.dart';
import 'package:fantarise/src/domain/extensions/int_time_extension.dart';
import 'package:fantarise/src/domain/extensions/string_extension.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/map_screen/application/bloc/map_bloc.dart';
import 'package:fantarise/src/views/map_screen/presentation/widgets/node_danger_widget.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/dialogs/confirm_dialog.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class NodeDetailContainer extends StatefulWidget {
  const NodeDetailContainer({
    super.key,
  });

  @override
  State<NodeDetailContainer> createState() => _NodeDetailContainerState();
}

class _NodeDetailContainerState extends State<NodeDetailContainer> {
  void teleportToNode() async {
    final bloc = context.read<MapBloc>();
    final result = await showFAConfirmDialog(
      context,
      message: Loc.of(context).dialogConfirmTeleport,
    );

    if (result) {
      bloc.add(const MapEvent.teleportToNode());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapBloc, MapState>(
      builder: (context, state) {
        if (state.selectedNode == null) {
          return const SizedBox.shrink();
        }
        return FAPadding.small(
          child: Column(
            children: [
              SizedBox(
                width: double.maxFinite,
                child: Stack(
                  children: [
                    if (state.teleports.isNotEmpty &&
                        state.totalTimeToTravelInSeconds != null &&
                        !state.isTraveling)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: teleportToNode,
                          child: Container(
                            decoration: BoxDecoration(
                                color: FAColors.primaryColor,
                                borderRadius: BorderRadius.circular(25)),
                            child: FAPadding.xSmall(
                              child: FAPadding.smallHorizontal(
                                child: Row(
                                  children: [
                                    FaImage(
                                      state.teleports.first.image,
                                      width: 20,
                                    ),
                                    Text(
                                      "${state.teleports.first.amount.toString()}x",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium!
                                          .copyWith(
                                            color: FAColors.generalBg,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.selectedNode!.name,
                            style: Theme.of(context).textTheme.titleSmall!,
                          ),
                          Text(
                            state.selectedNode!.type.formatJsonString(),
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 4,
              ),
              FAPadding.smallVertical(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FAPadding.normalHorizontal(
                      child: NodeDangerWidget(
                        danger: state.selectedNode!.danger,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const FAIcon(
                          icon: FAIcons.biome,
                          color: FAColors.biome,
                        ),
                        Text(
                          state.selectedNode!.metadata?.biome
                                  ?.formatJsonString() ??
                              '',
                          style:
                              Theme.of(context).textTheme.labelMedium!.copyWith(
                                    color: state.selectedNode!.metadata
                                        ?.getBiomeColor(),
                                  ),
                        ),
                      ],
                    ),
                    if (state.totalTimeToTravelInSeconds != null)
                      FAPadding.normalHorizontal(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const FAIcon(
                              icon: FAIcons.travel,
                              color: FAColors.travel,
                            ),
                            Text(
                              state.totalTimeToTravelInSeconds!.secondsTotime(),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Text(
                state.selectedNode!.metadata?.description ?? '',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(),
              ),
              if (state.isTraveling && state.edgesToTravel.isNotEmpty)
                Text(
                  Loc.of(context)
                      .nodeDetailContainerDescriptionCurrentlyTraveling,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontStyle: FontStyle.italic,
                        color: FAColors.alertColor,
                      ),
                ),
              if (!state.isTraveling && state.edgesToTravel.isNotEmpty)
                FAPadding.normalVertical(
                  child: PrimaryTextButton(
                    label: 'Travel',
                    onTap: () => context
                        .read<MapBloc>()
                        .add(MapEvent.travelToNode(state.selectedNode!)),
                    isExpanded: false,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
