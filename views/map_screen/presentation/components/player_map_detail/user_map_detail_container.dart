import 'package:fantarise/src/domain/extensions/getBiomeColor.dart';
import 'package:fantarise/src/domain/models/fa_map_graph.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/select_loadout_bs/select_loadout_bs.dart';
import 'package:fantarise/src/views/map_screen/application/bloc/map_bloc.dart';
import 'package:fantarise/src/views/map_screen/presentation/components/player_map_detail/edge_detail_container.dart';
import 'package:fantarise/src/views/map_screen/presentation/components/player_map_detail/node_detail_container.dart';
import 'package:fantarise/src/widgetbook/containers/stamina_display_container.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/traits_list_container.dart';
import 'package:fantarise/src/widgetbook/dialogs/modal_bottom_sheet.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserMapDetailContainer extends StatefulWidget {
  const UserMapDetailContainer({
    super.key,
  });

  @override
  State<UserMapDetailContainer> createState() => _UserMapDetailContainerState();
}

class _UserMapDetailContainerState extends State<UserMapDetailContainer>
    with SingleTickerProviderStateMixin {
  void openLoadoutSelector(BuildContext context, FAUser user) async {
    await showFABottomSheet<void>(
      context: context,
      title: Loc.of(context).bsSelectLoadout,
      builder: (context) => SelectLoadoutBS(
        user: user,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapBloc, MapState>(
      builder: (context, state) {
        return FAPadding.smallHorizontal(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (state.loadout != null)
                FAPadding.normalVertical(
                  child: TraitsRowWithTitleContainer(
                      traits: state.loadout!.activeAwTraits),
                ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: FAColors.generalBg,
                ),
                child: AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  alignment: Alignment.bottomCenter,
                  child: FAPadding.xSmall(
                    child: Column(
                      children: [
                        if (state.selectedNode != null)
                          const NodeDetailContainer(),
                        if (state.selectedEdge != null)
                          EdgeDetailContainer(
                            edge: state.selectedEdge!,
                          ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 4,
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                width: 45,
                                height: 45,
                                decoration: BoxDecoration(
                                  color: FAColors.generalBg.withAlpha(100),
                                  borderRadius: BorderRadius.circular(
                                    50,
                                  ),
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.arrow_back,
                                    color: FAColors.primaryColor,
                                    size: 25,
                                  ),
                                ),
                              ),
                            ),
                            if (state.user != null)
                              Expanded(
                                child: FAPadding.smallHorizontal(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      StaminaDisplayContiner(
                                        user: state.user!,
                                        color: FAColors.stamina,
                                        size: 35,
                                        strokeWidth: 2,
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'Speed',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                  fontStyle: FontStyle.italic,
                                                ),
                                          ),
                                          Text(
                                            "${(state.loadout!.speedPowerMod * 100).toStringAsFixed(0)}%",
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium!
                                                .copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: FAColors.travel,
                                                ),
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        onTap: () => openLoadoutSelector(
                                          context,
                                          state.user!,
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              'Loadout',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .copyWith(
                                                    fontStyle: FontStyle.italic,
                                                  ),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  state.loadout?.name ?? '',
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                                const Icon(
                                                  Icons.arrow_drop_down,
                                                  color: FAColors.primaryColor,
                                                  size: 18,
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            state.isTraveling
                                                ? 'Travels to'
                                                : 'Currently at',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                  fontStyle: FontStyle.italic,
                                                ),
                                          ),
                                          Text(
                                            state.isTraveling
                                                ? state.travelsToNode!.name
                                                : state
                                                        .mapGraph
                                                        ?.nodeById[state.user
                                                            ?.currentMapLocation]
                                                        ?.name ??
                                                    '',
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium!
                                                .copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
