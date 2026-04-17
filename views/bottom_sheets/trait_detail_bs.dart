import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/views/bottom_sheets/components/trait_description.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/services/enums/creature_trait_stat_enum.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/badges/text_badge.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';

class TraitDetailBS extends StatefulWidget {
  final CreatureTrait trait;
  const TraitDetailBS({super.key, required this.trait});

  @override
  State<TraitDetailBS> createState() => _TraitDetailBSState();
}

class _TraitDetailBSState extends State<TraitDetailBS> {
  late CreatureTrait _current;

  static const List<TraitRarity> _rarityOrder = [
    TraitRarity.common,
    TraitRarity.rare,
    TraitRarity.epic,
    TraitRarity.legendary,
    TraitRarity.mythical,
  ];

  @override
  void initState() {
    super.initState();
    _current = widget.trait;
  }

  @override
  Widget build(BuildContext context) {
    final allTraits = CreatureTraitRegistry.all;

    final Map<TraitRarity, List<CreatureTrait>> grouped = {
      for (final r in _rarityOrder) r: [],
    };
    for (final t in allTraits) {
      grouped[t.rarity]!.add(t);
    }

    return SingleChildScrollView(
      child: FAPadding.smallHorizontal(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FAPadding.normalHorizontal(
              child: Text(
                Loc.of(context).traitInfoText,
                style: Theme.of(context).textTheme.labelSmall!.copyWith(),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            // ---- Selected trait header
            TraitDescriptionContainer(
              trait: _current,
            ),

            const FAPadding.small(
              child: Divider(color: FAColors.greyPrimary, height: 1),
            ),

            // ---- Rarity sections with wrapped chips
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final rarity in _rarityOrder)
                  if (grouped[rarity]!.isNotEmpty) ...[
                    Text(
                      rarity.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: rarity.getColor(),
                          ),
                    ),
                    FAPadding.xSmallVertical(
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final trait in grouped[rarity]!)
                            UnconstrainedBox(
                              // let the badge be only as wide as it needs
                              child: IntrinsicWidth(
                                child: FATextBadge(
                                  key: ValueKey(trait),
                                  text: trait.name,
                                  color: trait.rarity.getColor(),
                                  onTap: () => setState(() => _current = trait),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
