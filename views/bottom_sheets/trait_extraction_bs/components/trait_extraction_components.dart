import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/services/enums/creature_enums.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/components/trait_description.dart';
import 'package:fantarise/src/views/bottom_sheets/trait_extraction_bs/bloc/trait_extraction_bloc.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/containers/creature_container.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectedTraitContainer extends StatelessWidget {
  final CreatureTrait selectedTrait;
  const SelectedTraitContainer({
    super.key,
    required this.selectedTrait,
  });

  @override
  Widget build(BuildContext context) {
    return FAPadding.normalAll(
      child: Column(
        children: [
          TraitDescriptionContainer(
            trait: selectedTrait,
          ),
          const SizedBox(
            height: 4,
          ),
          FAPadding.xSmallVertical(
            child: Text(
              Loc.of(context).bsTraitExtractAvailableCreature,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ),
          BlocBuilder<TraitExtractionBloc, TraitExtractionState>(
            buildWhen: (previous, current) =>
                previous.creatures != current.creatures,
            builder: (context, state) {
              if (state.creatures.isEmpty) {
                return Text(
                  Loc.of(context).bsTraitExtractNoCreatureTrait,
                );
              }
              return LayoutBuilder(
                builder: (context, constraints) {
                  const crossAxisCount = 7;
                  const mainAxisSpacing = 8.0;
                  const crossAxisSpacing = 8.0;
                  const childAspectRatio = 1.0;

                  final tileWidth = (constraints.maxWidth -
                          (crossAxisCount - 1) * crossAxisSpacing) /
                      crossAxisCount;
                  final tileHeight = tileWidth / childAspectRatio;
                  final totalRows =
                      (state.creatures.length / crossAxisCount).ceil();
                  final visibleRows = totalRows > 3 ? 3 : totalRows;
                  final maxHeight = (visibleRows * tileHeight) +
                      ((visibleRows - 1) * mainAxisSpacing);

                  return SizedBox(
                    height: maxHeight,
                    child: GridView.builder(
                      physics: totalRows > 3
                          ? const BouncingScrollPhysics()
                          : const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: mainAxisSpacing,
                        crossAxisSpacing: crossAxisSpacing,
                        childAspectRatio: childAspectRatio,
                      ),
                      itemCount: state.creatures.length,
                      itemBuilder: (context, index) {
                        final creature = state.creatures[index];
                        return CreatureContainer(
                          key: ValueKey(creature.id),
                          creature: creature,
                          onTap: () => context.read<TraitExtractionBloc>().add(
                                TraitExtractionEvent.tapOnCreature(creature),
                              ),
                        );
                      },
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class SelectedCreatureContainer extends StatelessWidget {
  final FaCreature creature;
  const SelectedCreatureContainer({
    super.key,
    required this.creature,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FaImage(
          creature.image,
          expandOnTuch: true,
          width: 80,
          height: 80,
        ),
        FAPadding.smallVertical(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                creature.name,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(
                width: 8,
              ),
              creature.type.getBadge(),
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
              '${creature.level}',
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
          child: PrimaryTextButton(
            label: Loc.of(context).select,
            onTap: () => context
                .read<TraitExtractionBloc>()
                .add(const TraitExtractionEvent.selectCreature()),
            isExpanded: false,
          ),
        ),
      ],
    );
  }
}
