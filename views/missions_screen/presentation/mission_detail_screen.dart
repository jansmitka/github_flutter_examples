import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/clock_service.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/router/routes.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/select_loadout_bs/select_loadout_bs.dart';
import 'package:fantarise/src/views/missions_screen/application/bloc/mission_detail_bloc.dart';
import 'package:fantarise/src/views/missions_screen/presentation/containers/mission_info_container.dart';
import 'package:fantarise/src/views/missions_screen/presentation/widgets/stamina_reduction_widget.dart';
import 'package:fantarise/src/widgetbook/animations/animated_column.dart';
import 'package:fantarise/src/widgetbook/animations/clock_countdown.dart';
import 'package:fantarise/src/widgetbook/buttons/back_button.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/containers/creature_detailed_container.dart';
import 'package:fantarise/src/widgetbook/containers/item_container.dart';
import 'package:fantarise/src/widgetbook/containers/neumorphic_container.dart';
import 'package:fantarise/src/widgetbook/containers/stamina_display_container.dart';
import 'package:fantarise/src/widgetbook/dialogs/custom_dialog.dart';
import 'package:fantarise/src/widgetbook/dialogs/modal_bottom_sheet.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MissionDetailScreen extends StatefulWidget {
  final FAUser user;
  final FaMission mission;
  const MissionDetailScreen({
    super.key,
    required this.mission,
    required this.user,
  });

  @override
  State<MissionDetailScreen> createState() => _MissionDetailScreenState();
}

class _MissionDetailScreenState extends State<MissionDetailScreen> {
  final navigator = getIt<NavigationService>();
  late final MissionDetailBloc bloc = getIt<MissionDetailBloc>();

  @override
  void initState() {
    super.initState();
    bloc.add(MissionDetailEvent.init(
      widget.user,
      widget.mission,
    ));
  }

  Future<void> openLoadoutSelector(
      FaMission mission, MissionDetailState state) async {
    final loadout = await showFABottomSheet<FaLoadout>(
      context: context,
      title: Loc.of(context).bsSelectLoadout,
      builder: (context) => SelectLoadoutBS(
        user: widget.user,
        isSelectable: true,
      ),
    );
    if (!mounted) return;
    if (loadout != null) {
      showFADialog(
        context,
        child: StaminaReductionWidget(
          maxStamina: state.user!.maxStamina.toDouble(),
          currentStamina: state.user!.currentStamina.toDouble(),
          reduction: mission.staminaRequire.toDouble(),
        ),
      );
      bloc.add(MissionDetailEvent.startMission(mission, loadout));
    }
  }

  @override
  Widget build(BuildContext context) {
    // final clockNow = getIt<FAClock>().nowUtc();
    return Scaffold(
      backgroundColor: FAColors.generalBg,
      floatingActionButton: const FABackButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      body: SizedBox(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: Image.asset(
                widget.mission.bgImage!,
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
              ),
            ),
            Positioned.fill(
              top: 220,
              left: 0,
              right: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: FAColors.generalBg,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: BlocProvider.value(
                  value: bloc,
                  child: BlocBuilder<MissionDetailBloc, MissionDetailState>(
                    builder: (context, state) {
                      final clock = getIt<FAClock>();
                      if (state.mission == null) {
                        return const Center(
                          child: SizedBox(
                            width: 40,
                            height: 40,
                            child: CircularProgressIndicator(
                              color: FAColors.primaryColor,
                            ),
                          ),
                        );
                      }
                      return SingleChildScrollView(
                        child: FAAnimatedColumn(
                          itemDuration: const Duration(milliseconds: 100),
                          itemDelay: const Duration(milliseconds: 30),
                          children: [
                            Column(
                              children: [
                                const SizedBox(
                                  height: 16,
                                ),
                                Text(
                                  state.mission!.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium!
                                      .copyWith(
                                          // color: widget.quest.rarity.getColor(),
                                          ),
                                ),
                                Text(
                                  state.mission!.rarity.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(
                                        color: state.mission!.rarity.getColor(),
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                            if (state.mission!.isActive &&
                                (state.mission!.finishesAt == null ||
                                    (state.mission!.finishesAt
                                            ?.isBefore(clock.nowUtc()) ??
                                        true)))
                              FAPadding.normalVertical(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: FAColors.primaryColor,
                                    ),
                                  ),
                                  child: FAPadding.largeHorizontal(
                                    child: FAPadding.normalVertical(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            Loc.of(context)
                                                .missionDetailScreenDescriptionInvestigated,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium!
                                                .copyWith(
                                                  fontStyle: FontStyle.italic,
                                                ),
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          PrimaryTextButton(
                                            label: 'See results',
                                            isExpanded: false,
                                            onTap: () => navigator.navigateTo(
                                              Routes.missionResultScreen,
                                              arguments: {
                                                'user': state.user,
                                                'mission': state.mission,
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            if (state.mission!.isActive &&
                                state.mission!.finishesAt != null &&
                                (state.mission!.finishesAt
                                        ?.isAfter(clock.nowUtc()) ??
                                    false))
                              FAPadding.normalVertical(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: FAColors.primaryColor,
                                    ),
                                  ),
                                  child: FAPadding.largeHorizontal(
                                    child: FAPadding.normalVertical(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            Loc.of(context)
                                                .missionDetailScreenDescriptionInvestigating,
                                            textAlign: TextAlign.center,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium!
                                                .copyWith(
                                                  fontStyle: FontStyle.italic,
                                                ),
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          CountdownClockText(
                                            from: clock.nowUtc(),
                                            to: state.mission!.finishesAt!,
                                            onComplete: () {
                                              if (!mounted) return;
                                              setState(() {});
                                            },
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyLarge!
                                                .copyWith(
                                                  color: FAColors.primaryColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            const SizedBox(
                              height: 12,
                            ),
                            MissionInfoContainer(
                              mission: state.mission!,
                            ),
                            FAPadding.normalAll(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      const FAIcon(
                                        icon: FAIcons.questObjective,
                                        color: FAColors.textSecondary,
                                        size: 18,
                                      ),
                                      const SizedBox(
                                        width: 8,
                                      ),
                                      Text(
                                        Loc.of(context)
                                            .missionDetailScreenTitleObjectives,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!,
                                      ),
                                    ],
                                  ),
                                  ...state.mission!.objectives.map((obj) {
                                    return FAPadding.smallVertical(
                                      child: NeumorphicContainer(
                                        child: FAPadding.normalHorizontal(
                                          child: FAPadding.smallVertical(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  obj.name,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge!
                                                      .copyWith(
                                                        fontStyle:
                                                            FontStyle.italic,
                                                        // fontWeight: FontWeight.bold,
                                                      ),
                                                ),
                                                Text(
                                                  obj.combatPower
                                                      .toStringAsFixed(2),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge!
                                                      .copyWith(
                                                        color: FAColors
                                                            .primaryColor,
                                                        fontStyle:
                                                            FontStyle.italic,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                            FAPadding.normalAll(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      const FAIcon(
                                        icon: FAIcons.reward,
                                        color: FAColors.textSecondary,
                                        size: 18,
                                      ),
                                      const SizedBox(
                                        width: 8,
                                      ),
                                      Text(
                                        Loc.of(context).missionsScreenRewards,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!,
                                      ),
                                    ],
                                  ),
                                  FAPadding.smallVertical(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        NeumorphicContainer(
                                          borderRadius: 8,
                                          width: 135,
                                          child: FAPadding.small(
                                            child: Row(
                                              children: [
                                                const FAIcon(
                                                  icon: FAIcons.exp,
                                                  color: FAColors.exp,
                                                ),
                                                SizedBox(
                                                  width: 90,
                                                  child: Column(
                                                    children: [
                                                      Text(Loc.of(context)
                                                          .missionDetailScreenLabelExperience),
                                                      Text(
                                                        state
                                                            .mission!.experience
                                                            .toString(),
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodyMedium!
                                                            .copyWith(
                                                              color:
                                                                  FAColors.exp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 16,
                                        ),
                                        NeumorphicContainer(
                                          borderRadius: 8,
                                          width: 135,
                                          child: FAPadding.small(
                                            child: Row(
                                              children: [
                                                const FaImage(
                                                  FAImages.emberstone,
                                                  width: 25,
                                                  height: 25,
                                                ),
                                                SizedBox(
                                                  width: 90,
                                                  child: Column(
                                                    children: [
                                                      Text(Loc.of(context)
                                                          .missionDetailScreenLabelEmberstone),
                                                      Text(
                                                        state.mission!
                                                            .emberstoneReward
                                                            .toString(),
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodyMedium!
                                                            .copyWith(
                                                              color: FAColors
                                                                  .rarityMythical,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  FAPadding.normalVertical(
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: state.mission!.rewardItems
                                            .map((item) {
                                          return Row(
                                            children: [
                                              ItemContainer(
                                                item: item,
                                                size: 60,
                                              ),
                                              const SizedBox(
                                                width: 8,
                                              ),
                                            ],
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ),
                                  if (state.mission!.rewardCreatures.isNotEmpty)
                                    Column(
                                      children: [
                                        Text(
                                          Loc.of(context)
                                              .missionDetailScreenDescriptionAlsoGet,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(
                                                fontStyle: FontStyle.italic,
                                              ),
                                        ),
                                        FAPadding.smallVertical(
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              children: state
                                                  .mission!.rewardCreatures
                                                  .map((creature) {
                                                return Row(
                                                  children: [
                                                    CreatureDetailedContainer(
                                                      creature: creature,
                                                      size: 80,
                                                    ),
                                                    const SizedBox(
                                                      width: 8,
                                                    ),
                                                  ],
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  if (!state.mission!.isActive)
                                    Column(
                                      children: [
                                        const SizedBox(
                                          height: 16,
                                        ),
                                        StaminaDisplayContiner(
                                          user: state.user!,
                                          color: state.user!.currentStamina <
                                                  state.mission!.staminaRequire
                                              ? FAColors.alertColor
                                              : FAColors.stamina,
                                        ),
                                      ],
                                    ),
                                  if (!state.mission!.isActive)
                                    FAPadding.normalVertical(
                                      child: Column(
                                        children: [
                                          PrimaryTextButton(
                                            label: 'Accept',
                                            isDisabled: state.isLoading ||
                                                state.user!.currentStamina <
                                                    state.mission!
                                                        .staminaRequire,
                                            onTap: () => openLoadoutSelector(
                                              state.mission!,
                                              state,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 16,
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
