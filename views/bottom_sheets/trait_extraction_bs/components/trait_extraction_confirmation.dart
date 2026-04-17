import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/bloc/trait_extraction_bloc.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/chips/trait_chip.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/traits_list_container.dart';
import 'package:fantarise/src/widgetbook/dialogs/confirm_dialog.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TraitExtractionConfirmation extends StatelessWidget {
  final TraitExtractionState state;
  const TraitExtractionConfirmation({super.key, required this.state});

  void onConfirmTap(BuildContext context) async {
    final bloc = context.read<TraitExtractionBloc>();
    final result = await showFAConfirmDialog(
      context,
      message: Loc.of(context).dialogConfirmExtractTrait,
    );
    if (result) {
      bloc.add(
        const TraitExtractionEvent.confirmCreature(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (state.selectedCreature == null ||
        state.selectedTrait == null ||
        state.newExtractor == null) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        const SizedBox(
          height: 8,
        ),
        FaImage(
          state.selectedCreature!.image,
          expandOnTuch: true,
          width: 80,
          height: 80,
        ),
        FAPadding.smallVertical(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                state.selectedCreature!.name,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(
                width: 8,
              ),
              state.selectedCreature!.type.getBadge(),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              Loc.of(context).collectionCreatureDetailLabelLevelAbbr,
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
            ),
            Text(
              '${state.selectedCreature!.level}',
              textAlign: TextAlign.center,
              textHeightBehavior: const TextHeightBehavior(
                applyHeightToFirstAscent: false,
                applyHeightToLastDescent: false,
              ),
              strutStyle: const StrutStyle(
                forceStrutHeight: true,
                height: 1.0,
                leading: 0,
              ),
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    color: FAColors.primaryColor,
                    fontSize: 22,
                    fontStyle: FontStyle.italic,
                    height: 1.0, // keep tight
                  ),
            ),
          ],
        ),
        FAPadding.smallVertical(
          child: TraitsRowWithTitleContainer(
            traits: state.selectedCreature!.traits,
            removedTrait: state.selectedTrait,
          ),
        ),
        FAPadding.smallVertical(
          child: Column(
            children: [
              Text(
                Loc.of(context).bsTraitExtractYouWillGet,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
              ),
              const Icon(
                Icons.arrow_downward_rounded,
              ),
            ],
          ),
        ),
        Column(
          children: [
            FaImage(
              state.newExtractor!.image,
              expandOnTuch: true,
              width: 80,
              height: 80,
            ),
            Text(
              state.newExtractor!.name,
              style: Theme.of(context).textTheme.labelLarge!.copyWith(),
            ),
            Text(
              'contains',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
            ),
            CreatureTraitChip(trait: state.selectedTrait!),
          ],
        ),
        FAPadding.normalVertical(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PrimaryTextButton(
                label: Loc.of(context).openChestScreenActionBtnBack,
                isFilled: false,
                onTap: () => context.read<TraitExtractionBloc>().add(
                      const TraitExtractionEvent.goBack(),
                    ),
              ),
              const SizedBox(
                width: 12,
              ),
              PrimaryTextButton(
                label: Loc.of(context).confirm,
                isLoading: state.isConfirmLoading,
                onTap: () => onConfirmTap(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
