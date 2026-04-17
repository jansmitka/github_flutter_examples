import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/services/enums/creature_trait_enum.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/widgetbook/animations/animated_row.dart';
import 'package:fantarise/src/widgetbook/containers/creature_container.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/traits_list_container.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class UserLoadoutSection extends StatelessWidget {
  final FaLoadout loadout;
  final GlobalKey creatureEndKey;
  final List<GlobalKey> creatureKeys;
  final Set<String> visibleCreatureIds;
  final FaCreature? activeCreature;
  final double? playerCp;
  final bool showEnd;
  final bool showActiveCreature;
  final List<CreatureTrait> combatTraits;
  UserLoadoutSection({
    super.key,
    required this.loadout,
    required this.creatureEndKey,
    required this.creatureKeys,
    required this.visibleCreatureIds,
    required this.activeCreature,
    required this.showEnd,
    required this.combatTraits,
    this.showActiveCreature = true,
    this.playerCp,
  }) : assert(creatureKeys.length == loadout.creatures.length);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 500),
      child: Column(
        children: [
          Column(
            children: [
              Container(
                key: creatureEndKey,
                decoration: BoxDecoration(
                  // color: FAColors.greyPrimary,
                  borderRadius: BorderRadius.circular(12),
                ),
                width: 60,
                height: 60,
                alignment: Alignment.center,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) {
                    // Only animate the outgoing widget; new child appears instantly.
                    final isExiting =
                        animation.status == AnimationStatus.reverse;
                    return isExiting
                        ? FadeTransition(
                            opacity: animation,
                            child: child,
                          )
                        : child;
                  },
                  child: activeCreature != null && showActiveCreature
                      ? CreatureContainer(
                          key: ValueKey(activeCreature!.id),
                          creature: activeCreature!,
                        )
                      : const SizedBox.shrink(key: ValueKey('empty')),
                ),
              ),
              FAPadding.smallVertical(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Opacity(
                      opacity: (activeCreature != null && playerCp != null)
                          ? 1.0
                          : 0.0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            Loc.of(context).userLoadoutSectionLabelCombatPowerAbbr,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(fontStyle: FontStyle.italic),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          AnimatedNumberText(
                            playerCp!,
                            curve: Curves.easeIn,
                            duration: const Duration(milliseconds: 500),
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FontStyle.italic,
                                  color: FAColors.primaryColor,
                                ),
                            formatter: (value) => value.toStringAsFixed(2),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          if (combatTraits.isNotEmpty)
            FAPadding.normalVertical(
              child: TraitsRowWithTitleContainer(
                traits: combatTraits,
              ),
            ),
          StaggeredAnimatedRow(
            offsetY: 0.5,
            duration: const Duration(seconds: 1),
            children: loadout.creatures.asMap().entries.map((entry) {
              final creature = entry.value;
              final creatureKey = creatureKeys[entry.key];
              final isVisible = visibleCreatureIds.contains(creature.id);
              return AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: isVisible ? 1 : 0,
                child: CreatureContainer(
                  key: creatureKey,
                  creature: creature,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
