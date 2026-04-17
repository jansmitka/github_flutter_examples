import 'package:fantarise/src/domain/models/fa_blueprint.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/traits_list_container.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:fantarise/src/widgetbook/wrappers/screen_wrapper.dart';
import 'package:fantarise/src/widgetbook/containers/user_resources_suffix_widgets.dart';
import 'package:fantarise/src/widgetbook/containers/item_container.dart';
import 'package:fantarise/src/widgetbook/containers/item_effects_describer.dart';
import 'package:fantarise/src/views/crafting_screen/application/bloc/crafting_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class CraftingDetailScreen extends StatefulWidget {
  final FaBlueprint blueprint;
  const CraftingDetailScreen({
    super.key,
    required this.blueprint,
  });

  @override
  State<CraftingDetailScreen> createState() => _CraftingDetailScreenState();
}

class _CraftingDetailScreenState extends State<CraftingDetailScreen> {
  final CraftingBloc _craftingBloc = getIt<CraftingBloc>();

  @override
  void initState() {
    super.initState();
    _craftingBloc.resetCraftingResult();
  }

  @override
  Widget build(BuildContext context) {
    return FAScreenWrapper(
      useExpanded: true,
      canBack: true,
      useBgColor: true,
      suffixWidget: BlocBuilder<CraftingBloc, CraftingState>(
        bloc: _craftingBloc,
        builder: (context, state) {
          if (state.user != null) {
            return UserResourcesSuffixWidget(
              emberstone: state.user!.emberstone,
              stamina: state.user!.currentStamina.toDouble(),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      screenName: 'crafting_detail_screen',
      child: BlocBuilder<CraftingBloc, CraftingState>(
        bloc: _craftingBloc,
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
          final amountByItemId = <String, int>{};
          for (final inventoryItem in state.inventory) {
            final current = amountByItemId[inventoryItem.itemId] ?? 0;
            amountByItemId[inventoryItem.itemId] =
                current + (inventoryItem.amount ?? 0);
          }

          final canCraft =
              state.user!.emberstone >= widget.blueprint.emberstoneCost &&
                  widget.blueprint.itemsNeeded.every((reqItem) {
                    final requiredAmount = reqItem.amount ?? 0;
                    if (requiredAmount == 0) {
                      return true;
                    }
                    return (amountByItemId[reqItem.itemId] ?? 0) >=
                        requiredAmount;
                  });

          final successRate =
              widget.blueprint.successRate + state.successRateMod;
          return SingleChildScrollView(
            child: Column(
              children: [
                FAPadding.normalVertical(
                  child: FaImage(widget.blueprint.resultItem.image,
                      width: 150, height: 150),
                ),
                Text(
                  widget.blueprint.resultItem.name,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  (widget.blueprint.resultItem.rarity
                      .toString()
                      .split('.')
                      .last),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: widget.blueprint.resultItem.rarity.getColor(),
                        fontWeight: FontWeight.bold,
                      ),
                ),
                FAPadding.normalVertical(
                  child:
                      ItemEffectsDescriber(item: widget.blueprint.resultItem),
                ),
                Text(
                  Loc.of(context).craftingDetailScreenTitleItemsNeeded,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                ),
                FAPadding.normalVertical(
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.blueprint.itemsNeeded.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      // mainAxisSpacing: 12,
                      // crossAxisSpacing: 12,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      final item = widget.blueprint.itemsNeeded[index];
                      final ownedAmount = amountByItemId[item.itemId] ?? 0;
                      final neededAmount = item.amount ?? 0;
                      final hasEnough = ownedAmount >= neededAmount;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ItemContainer(
                            item: item,
                            size: 60,
                            showAmount: false,
                          ),
                          // Text(
                          //   item.name,
                          //   textAlign: TextAlign.center,
                          //   maxLines: 2,
                          //   overflow: TextOverflow.ellipsis,
                          //   style: Theme.of(context)
                          //       .textTheme
                          //       .bodySmall!
                          //       .copyWith(),
                          // ),
                          Text(
                            '$ownedAmount / $neededAmount',
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .copyWith(
                                  color: hasEnough ? null : FAColors.alertColor,
                                  fontStyle: FontStyle.italic,
                                ),
                          )
                        ],
                      );
                    },
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FAPadding.small(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const FAIcon(
                            icon: FAIcons.successRate,
                            color: FAColors.primaryColor,
                            size: 25,
                          ),
                          Text(
                            Loc.of(context).craftingDetailScreenLabelSuccessChance,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                          ),
                          if (state.activeCraftingTraits.isNotEmpty)
                            FAPadding.smallVertical(
                              child: TraitsRowWithTitleContainer(
                                traits: state.activeCraftingTraits,
                              ),
                            ),
                          if (state.successRateMod != 0)
                            Text(
                              '+ ${state.successRateMod * 100}%',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    fontStyle: FontStyle.italic,
                                    color: FAColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          const SizedBox(
                            height: 8,
                          ),
                          Text(
                            "${(successRate * 100).toString()} %",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(
                                  color: FAColors.primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FontStyle.italic,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    NeumorphicContainer(
                      borderRadius: 8,
                      width: 70,
                      child: FAPadding.small(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const FaImage(
                              FAImages.emberstone,
                              width: 20,
                              height: 20,
                            ),
                            Text(
                              widget.blueprint.emberstoneCost.toString(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    color: FAColors.rarityMythical,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (state.craftingSucceded != null)
                      Column(
                        children: [
                          const SizedBox(
                            height: 24,
                          ),
                          Text(
                            state.craftingSucceded! ? 'Success!' : 'Failed',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(
                                  color: state.craftingSucceded!
                                      ? FAColors.successColor
                                      : FAColors.alertColor,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FontStyle.italic,
                                ),
                          ),
                        ],
                      )
                  ],
                ),
                FAPadding.large(
                  child: PrimaryTextButton(
                    label: "Craft",
                    isDisabled: !canCraft,
                    isLoading: state.isCraftingLoading,
                    onTap: () => _craftingBloc
                        .add(CraftingEvent.craftItem(widget.blueprint)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
