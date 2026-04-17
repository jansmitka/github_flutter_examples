import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/router/routes.dart';
import 'package:fantarise/src/views/crafting_screen/application/bloc/crafting_bloc.dart';
import 'package:fantarise/src/views/crafting_screen/presentation/components/blueprint_tile.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/traits_list_container.dart';
import 'package:fantarise/src/widgetbook/containers/user_resources_suffix_widgets.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:fantarise/src/widgetbook/wrappers/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CraftingScreen extends StatefulWidget {
  final String userId;
  final List<CreatureTrait> activeTraits;
  const CraftingScreen({
    super.key,
    required this.userId,
    this.activeTraits = const <CreatureTrait>[],
  });

  @override
  State<CraftingScreen> createState() => _CraftingScreenState();
}

class _CraftingScreenState extends State<CraftingScreen> {
  late final CraftingBloc bloc = getIt<CraftingBloc>();

  @override
  void initState() {
    super.initState();
    bloc.add(CraftingEvent.init(
      widget.userId,
      widget.activeTraits,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: FAScreenWrapper(
        useExpanded: true,
        canBack: true,
        useBgColor: true,
        suffixWidget: BlocBuilder<CraftingBloc, CraftingState>(
          builder: (context, state) {
            if (state.user != null) {
              return UserResourcesSuffixWidget(
                emberstone: state.user!.emberstone,
                stamina: state.user!.currentStamina.toDouble(),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
        title: Loc.of(context).craftingScreenTitle,
        screenName: 'crafting_screen',
        child: BlocBuilder<CraftingBloc, CraftingState>(
          builder: (context, state) {
            if (state.isLoading || state.user == null) {
              return const Center(
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(),
                ),
              );
            }
            if (state.blueprints.isEmpty) {
              return const Center(
                child: Text('no blueprints learned yet'),
              );
            }

            return Column(
              children: [
                if (widget.activeTraits.isNotEmpty)
                  FAPadding.smallVertical(
                    child: TraitsRowWithTitleContainer(
                      traits: state.activeCraftingTraits,
                    ),
                  ),
                Expanded(
                  child: ListView.separated(
                    itemCount: state.blueprints.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => getIt<NavigationService>().navigateTo(
                          Routes.craftingDetailScreen,
                          arguments: {
                            'blueprint': state.blueprints[index],
                          },
                        ),
                        child: BlueprintTile(
                          blueprint: state.blueprints[index],
                          inventory: state.inventory,
                          currentEmberstones: state.user!.emberstone,
                          successRateMod: state.successRateMod,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
