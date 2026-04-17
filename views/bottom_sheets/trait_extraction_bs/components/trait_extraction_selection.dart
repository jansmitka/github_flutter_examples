import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/bloc/trait_extraction_bloc.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/components/trait_extraction_components.dart';
import 'package:fantarise/src/widgetbook/badges/text_badge.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TraitExtractionSelection extends StatelessWidget {
  final TraitExtractionState state;
  const TraitExtractionSelection({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (state.selectedCreature != null)
          SelectedCreatureContainer(
            creature: state.selectedCreature!,
          ),
        if (state.selectedTrait != null)
          SelectedTraitContainer(
            key: ValueKey(state.selectedTrait),
            selectedTrait: state.selectedTrait!,
          ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FAPadding.xSmallVertical(
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final trait in state.availableTraits)
                    UnconstrainedBox(
                      // let the badge be only as wide as it needs
                      child: IntrinsicWidth(
                        child: FATextBadge(
                            key: ValueKey(trait),
                            text: trait.name,
                            color: trait.rarity.getColor(),
                            onTap: () => context
                                .read<TraitExtractionBloc>()
                                .add(TraitExtractionEvent.selectTrait(trait))),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
