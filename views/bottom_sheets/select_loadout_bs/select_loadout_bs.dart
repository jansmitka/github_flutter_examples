import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/constants/seraphite_cost.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/router/routes.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/select_loadout_bs/bloc/select_loadout_bloc.dart';
import 'package:fantarise/src/views/bottom_sheets/select_loadout_bs/components/shimmer_skeleton.dart';
import 'package:fantarise/src/views/collection_screen/presentation/components/collection_slot.dart';
import 'package:fantarise/src/widgetbook/animations/clock_countdown.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/traits_list_container.dart';
import 'package:fantarise/src/widgetbook/dialogs/confirm_buy_dialog.dart';
import 'package:fantarise/src/widgetbook/dialogs/confirm_dialog.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/input_fields/text_input_field.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectLoadoutBS extends StatefulWidget {
  final FAUser user;
  final bool isSelectable;
  const SelectLoadoutBS({
    super.key,
    required this.user,
    this.isSelectable = false,
  });

  @override
  State<SelectLoadoutBS> createState() => _SelectLoadoutBSState();
}

class _SelectLoadoutBSState extends State<SelectLoadoutBS> {
  late final SelectLoadoutBloc bloc = getIt<SelectLoadoutBloc>();

  @override
  void initState() {
    super.initState();
    bloc.add(SelectLoadoutEvent.init(user: widget.user));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: BlocBuilder<SelectLoadoutBloc, SelectLoadoutState>(
        builder: (context, state) {
          if (state.isLoading || state.loadouts.isEmpty) {
            return const ShimmerSkeleton();
          }

          return FAPadding.normalAll(
            child: Column(
              children: List.generate(
                  widget.isSelectable ? state.loadouts.length : 3, (index) {
                final loadout = index < state.loadouts.length
                    ? state.loadouts[index]
                    : null;
                final isActive = loadout != null &&
                    loadout.id == state.user!.activeLoadoutId;

                return FAPadding.smallVertical(
                  child: LoadoutSelectorContainer(
                    loadout: loadout,
                    user: state.user!,
                    isActive: isActive,
                    isSelectable: widget.isSelectable,
                  ),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}

class LoadoutSelectorContainer extends StatelessWidget {
  final FaLoadout? loadout;
  final FAUser user;
  final bool isActive;
  final bool isSelectable;
  const LoadoutSelectorContainer({
    super.key,
    required this.loadout,
    required this.user,
    required this.isActive,
    required this.isSelectable,
  });
  Future<String?> renameLoadout(BuildContext context) async {
    final controller = TextEditingController(text: loadout?.name ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(Loc.of(context).selectLoadoutBsTitleRenameLoadout),
          content: FAInputField(
            controller: controller,
            label: 'Name',
            icon: Icons.edit,
            autoFocus: true,
            maxLength: 20,
          ),
          actions: [
            FilledButton(
              onPressed: () =>
                  Navigator.of(context).pop(controller.text.trim()),
              style: TextButton.styleFrom(
                backgroundColor: FAColors.primaryColor,
              ),
              child: Text(Loc.of(context).selectLoadoutBsLabelSave),
            ),
          ],
        );
      },
    );

    final trimmed = result?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }

  Future<void> buyLoadoutSlot(BuildContext context) async {
    if (isSelectable) {
      return;
    }
    if (user.seraphite < SeraphiteCost.loadoutSlot) {
      final navigator = getIt<NavigationService>();
      Navigator.of(context).pop();
      navigator.navigateTo(
        Routes.pursacheCoinsScreen,
        arguments: {'userId': user.userId},
      );
    } else {
      final result = await showFAConfirmBuyDialog(
        context,
        items: ['Loadout Slot'],
        totalCost: SeraphiteCost.loadoutSlot,
      );
      if (!context.mounted) return;
      if (result) {
        context.read<SelectLoadoutBloc>().add(
              const SelectLoadoutEvent.buyLoadout(),
            );
        Navigator.of(context).pop();
      }
    }
  }

  Future<void> selectLoadout(BuildContext context) async {
    if (isSelectable && (loadout?.isPresent ?? false)) {
      final res = await showFAConfirmDialog(context,
          message: Loc.of(context).dialogConfirmSelectLoadout);
      if (!context.mounted) return;
      if (res) {
        Navigator.of(context).pop(loadout);
      }
    }
    if (!isSelectable && !isActive) {
      context.read<SelectLoadoutBloc>().add(
            SelectLoadoutEvent.selectLoadout(loadout: loadout!),
          );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final clockNow = getIt<FAClock>().nowUtc();
    if (loadout != null) {
      return GestureDetector(
        onTap: () => selectLoadout(context),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: isActive
                ? FAColors.primaryColor.withAlpha(20)
                : FAColors.greyPrimary.withAlpha(20),
            border: Border.all(
              color: isActive ? FAColors.primaryColor : FAColors.greyPrimary,
              width: isActive ? 2 : 1,
            ),
          ),
          child: Stack(
            children: [
              if (!(loadout!.isPresent))
                Positioned(
                  top: 8,
                  left: 8,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (loadout!.returnsAt != null &&
                          (loadout!.returnsAt?.isAfter(clockNow) ?? false))
                        Text(
                          Loc.of(context).returns,
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                        ),
                      if (loadout!.returnsAt != null &&
                          (loadout!.returnsAt?.isAfter(clockNow) ?? false))
                        CountdownClockText(
                          from: clockNow,
                          to: loadout!.returnsAt!,
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: FAColors.primaryColor,
                                  ),
                        ),
                      if (loadout!.returnsAt == null ||
                          (loadout!.returnsAt?.isBefore(clockNow) ?? true))
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: FAColors.alertColor,
                              )),
                          child: FAPadding.smallHorizontal(
                            child: Text(
                              Loc.of(context).currentlyAway,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    fontStyle: FontStyle.italic,
                                    color: FAColors.alertColor,
                                  ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              if (!isSelectable)
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () async {
                      // Capture bloc before awaiting to avoid using a possibly deactivated context.
                      final bloc = context.read<SelectLoadoutBloc>();
                      final newName = await renameLoadout(context);
                      if (!context.mounted ||
                          newName == null ||
                          loadout == null) {
                        return;
                      }
                      bloc.add(
                        SelectLoadoutEvent.renameLoadout(
                          loadout: loadout!,
                          name: newName,
                        ),
                      );
                    },
                    child: const Icon(
                      Icons.edit,
                      size: 18,
                      color: FAColors.greyPrimary,
                    ),
                  ),
                ),
              FAPadding.smallVertical(
                child: Column(
                  children: [
                    Text(
                      loadout!.name,
                      style: Theme.of(context).textTheme.headlineSmall!,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          Loc.of(context).selectLoadoutBsLabelCombatPowerAbbr,
                          style:
                              Theme.of(context).textTheme.labelMedium!.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                        ),
                        FAPadding.xSmallHorizontal(
                          child: Text(
                            loadout!.combatPower.toStringAsFixed(2),
                            style:
                                Theme.of(context).textTheme.bodyLarge!.copyWith(
                                      color: FAColors.primaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                          ),
                        ),
                      ],
                    ),
                    FAPadding.xSmallVertical(
                      child: TraitsRowWithTitleContainer(
                        traits: loadout!.activeAwTraits,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: loadout!.creatures.map((creature) {
                        return FAPadding.xSmallHorizontal(
                          child: SizedBox(
                            height: 40,
                            width: 40,
                            child: CollectionSlot(
                              creature: creature,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () => buyLoadoutSlot(context),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: FAColors.greyPrimary.withAlpha(20),
          border: Border.all(
            color: FAColors.greyPrimary,
            width: 1,
          ),
        ),
        child: Column(
          children: [
            FAPadding.xSmallVertical(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.lock,
                    size: 16,
                    color: FAColors.greyPrimary,
                  ),
                  FAPadding.xSmallHorizontal(
                    child: Text(
                      Loc.of(context).selectLoadoutBsLabelLocked,
                      style:
                          Theme.of(context).textTheme.headlineSmall!.copyWith(
                                color: FAColors.greyPrimary,
                              ),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              Loc.of(context).selectLoadoutBsDescriptionBuyAdditionalSlot,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    // color: FAColors.greyPrimary,
                    fontStyle: FontStyle.italic,
                  ),
            ),
            FAPadding.xSmallVertical(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const FaImage(
                    FAImages.seraphite,
                    width: 25,
                    height: 25,
                  ),
                  FAPadding.xSmallHorizontal(
                    child: Text(
                      SeraphiteCost.loadoutSlot.toString(),
                      style:
                          Theme.of(context).textTheme.headlineSmall!.copyWith(
                                color: FAColors.primaryColor,
                                fontStyle: FontStyle.italic,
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
