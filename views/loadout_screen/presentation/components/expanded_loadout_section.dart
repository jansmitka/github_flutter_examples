import 'package:carousel_slider/carousel_slider.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/views/collection_screen/presentation/widgets/creature_stats.dart';
import 'package:fantarise/src/views/loadout_screen/application/bloc/loadout_bloc.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExpandedLoadoutSection extends StatefulWidget {
  const ExpandedLoadoutSection({super.key});

  @override
  State<ExpandedLoadoutSection> createState() => _ExpandedLoadoutSectionState();
}

class _ExpandedLoadoutSectionState extends State<ExpandedLoadoutSection> {
  FaCreature? activeCreature;

  void setActiveCreature(FaCreature creature) {
    setState(() {
      activeCreature = creature;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoadoutBloc, LoadoutState>(
      buildWhen: (previous, current) => previous.loadout != current.loadout,
      builder: (context, state) {
        if (state.loadout == null) {
          return const SizedBox.shrink();
        }

        final loadoutCreatures = [...state.loadout!.creatures]
          ..sort((a, b) => a.slotIndex.compareTo(b.slotIndex));

        if (loadoutCreatures.isEmpty) {
          return const SizedBox.shrink();
        }

        var resolvedActiveCreature = loadoutCreatures.first;
        if (activeCreature != null) {
          final selectedIndex = loadoutCreatures.indexWhere(
            (creature) => creature.id == activeCreature!.id,
          );
          if (selectedIndex != -1) {
            resolvedActiveCreature = loadoutCreatures[selectedIndex];
          }
        }

        return Column(
          children: [
            const SizedBox(
              height: 100,
            ),
            Text(
              resolvedActiveCreature.name,
            ),
            CarouselSlider(
              options: CarouselOptions(
                height: 300,
                aspectRatio: 16 / 9,
                viewportFraction: 0.6,
                initialPage: 0,
                enableInfiniteScroll: false,
                reverse: false,
                autoPlay: false,
                // autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.45,
                onPageChanged: (index, reason) =>
                    setActiveCreature(loadoutCreatures[index]),
                scrollDirection: Axis.horizontal,
              ),
              items: loadoutCreatures.map((creature) {
                return ExpandedCreatureContainer(
                  creature: creature,
                );
              }).toList(),
            ),
            FAPadding.normalAll(
              child: SizedBox(
                width: 200,
                child: CreatureStatsContainer(creature: resolvedActiveCreature),
              ),
            ),
          ],
        );
      },
    );
  }
}

class ExpandedCreatureContainer extends StatelessWidget {
  final FaCreature creature;
  const ExpandedCreatureContainer({super.key, required this.creature});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FaImage(
          creature.image,
          height: 250,
        ),
      ],
    );
  }
}
