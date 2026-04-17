import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/bloc/trait_extraction_bloc.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/components/trait_extraction_confirmation.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/components/trait_extraction_selection.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/components/trait_integration_confirmation.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/components/trait_integration_selection.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TraitExtractionBS extends StatefulWidget {
  final String userId;
  final List<FaCreature> rawCreatures;
  final FaItem extractor;
  final TraitExtractuionScreenState state;
  const TraitExtractionBS({
    super.key,
    required this.rawCreatures,
    required this.userId,
    required this.extractor,
    required this.state,
  });

  @override
  State<TraitExtractionBS> createState() => _TraitExtractionBSState();
}

class _TraitExtractionBSState extends State<TraitExtractionBS> {
  late final TraitExtractionBloc bloc = getIt<TraitExtractionBloc>();

  @override
  void initState() {
    super.initState();
    bloc.add(TraitExtractionEvent.init(
      widget.userId,
      widget.rawCreatures,
      widget.extractor,
      widget.state,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: BlocListener<TraitExtractionBloc, TraitExtractionState>(
        listenWhen: (previous, current) =>
            (previous.isDone != current.isDone) && current.isDone == true,
        listener: (context, state) {
          Navigator.pop(context, true);
        },
        child: BlocBuilder<TraitExtractionBloc, TraitExtractionState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const FAPadding.normalAll(
                child: SizedBox(
                  height: 30,
                  width: 30,
                  child: CircularProgressIndicator(
                    color: FAColors.primaryColor,
                  ),
                ),
              );
            }

            switch (state.screenType) {
              case TraitExtractuionScreenState.traitExtractionSelection:
                return TraitExtractionSelection(
                  state: state,
                );
              case TraitExtractuionScreenState.traitExtractionConfirmation:
                return TraitExtractionConfirmation(
                  state: state,
                );
              case TraitExtractuionScreenState.traitIntegrationSelection:
                return TraitIntegrationSelection(
                  state: state,
                );
              case TraitExtractuionScreenState.traitIntegrationConfirmation:
                return TraitIntegrationConfirmation(
                  state: state,
                );
            }
          },
        ),
      ),
    );
  }
}
