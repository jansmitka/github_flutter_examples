import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/game_engine/creature_stats_calculator.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/loadout_stats_bs.dart';
import 'package:fantarise/src/views/loadout_screen/application/bloc/loadout_bloc.dart';
import 'package:fantarise/src/widgetbook/buttons/unfilled_icon_button.dart';
import 'package:fantarise/src/widgetbook/containers/traits_lists/animated_traits_list_container.dart';
import 'package:fantarise/src/widgetbook/dialogs/modal_bottom_sheet.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class LoadoutStatsSection extends StatefulWidget {
  const LoadoutStatsSection({super.key});

  @override
  State<LoadoutStatsSection> createState() => _LoadoutStatsSectionState();
}

class _LoadoutStatsSectionState extends State<LoadoutStatsSection>
    with TickerProviderStateMixin {
  void statsTapped(FaLoadout loadout) async {
    await showFABottomSheet<void>(
      context: context,
      title: Loc.of(context).bsLoadoutStats,
      builder: (context) => LoadoutStatsBS(
        loadout: loadout,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoadoutBloc, LoadoutState>(
      builder: (context, state) {
        if (state.loadout == null) {
          return const SizedBox.shrink();
        }
        final accountTraits = getAccountWideTraits(
          state.loadout!,
          // onlyUnique: true,
        );
        final creatureTraits = getCreatureWideTraits(
          state.loadout!,
          // onlyUnique: false,
        );

        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      Loc.of(context).combatPower,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    FAPadding.smallHorizontal(
                      child: AnimatedNumberText(
                        state.loadout!.combatPower,
                        curve: Curves.easeIn,
                        duration: const Duration(milliseconds: 500),
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(
                                fontWeight: FontWeight.w600,
                                fontStyle: FontStyle.italic,
                                color: FAColors.primaryColor),
                        formatter: (value) => value.toStringAsFixed(2),
                      ),
                    ),
                  ],
                ),
                FAUnfilledIconBtn(
                  icon: Icons.stacked_bar_chart_rounded,
                  onTap: () => statsTapped(state.loadout!),
                  // color: FAColors.secondaryColor,
                ),
              ],
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, anim) => SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -0.15),
                  end: Offset.zero,
                ).animate(anim),
                child: FadeTransition(opacity: anim, child: child),
              ),
              child: accountTraits.isEmpty
                  ? const SizedBox.shrink(key: ValueKey('empty-account-traits'))
                  : FAPadding.xSmallVertical(
                      child: Row(
                        key: const ValueKey('account-traits'),
                        children: [
                          Text(
                            Loc.of(context).accountTraits,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: AnimatedTraitsListContainer(
                              traits: accountTraits,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, anim) => SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -0.15),
                  end: Offset.zero,
                ).animate(anim),
                child: FadeTransition(opacity: anim, child: child),
              ),
              child: creatureTraits.isEmpty
                  ? const SizedBox.shrink(
                      key: ValueKey('empty-creature-traits'))
                  : FAPadding.xSmallVertical(
                      child: Row(
                        key: const ValueKey('creature-traits'),
                        children: [
                          Text(
                            Loc.of(context).creatureTraits,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: AnimatedTraitsListContainer(
                              traits: creatureTraits,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
