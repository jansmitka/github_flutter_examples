import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/bloc/trait_extraction_bloc.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/components/trait_extraction_components.dart';
import 'package:flutter/material.dart';

class TraitIntegrationSelection extends StatelessWidget {
  final TraitExtractionState state;
  const TraitIntegrationSelection({super.key, required this.state});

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
      ],
    );
  }
}
