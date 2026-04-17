import 'package:fantarise/src/domain/extensions/int_time_extension.dart';
import 'package:fantarise/src/domain/models/fa_mission.dart';
import 'package:fantarise/src/domain/models/fa_quest.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/constants/icons.dart';
import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/router/routes.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/missions_screen/presentation/containers/time_left_container.dart';
import 'package:fantarise/src/widgetbook/containers/creature_container.dart';
import 'package:fantarise/src/widgetbook/containers/item_container.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';

class MissionContainer extends StatefulWidget {
  final FAUser user;
  final FaMission mission;
  const MissionContainer({
    super.key,
    required this.mission,
    required this.user,
  });

  @override
  State<MissionContainer> createState() => _MissionContainerState();
}

class _MissionContainerState extends State<MissionContainer> {
  final navigator = getIt<NavigationService>();
  @override
  Widget build(BuildContext context) {
    return FAPadding.smallVertical(
      child: GestureDetector(
        onTap: () => navigator.navigateTo(
          Routes.missionDetailScreen,
          arguments: {
            'user': widget.user,
            'mission': widget.mission,
          },
        ),
        child: Container(
          width: double.maxFinite,
          height: 205,
          decoration: BoxDecoration(
              color: FAColors.generalBg,
              borderRadius: BorderRadius.circular(16),
              border:
                  Border.all(color: widget.mission.rarity.getColor(), width: 1),
              boxShadow: [
                BoxShadow(
                  blurRadius: 12,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                  color: widget.mission.rarity.getColor().withValues(alpha: 1),
                ),
              ]),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16),
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                      colors: [
                        Colors.transparent,
                        FAColors.generalBg,
                      ],
                    ),
                  ),
                  child: Image.asset(
                    widget.mission.bgImage!,
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
              Stack(
                children: [
                  Row(
                    children: [
                      Flexible(
                        flex: 1,
                        fit: FlexFit.tight,
                        child: Container(color: Colors.transparent),
                      ),
                      Flexible(
                        flex: 4,
                        fit: FlexFit.tight,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Colors.transparent,
                                FAColors.generalBg,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Flexible(
                        flex: 10,
                        fit: FlexFit.tight,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: FAColors.generalBg,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(16),
                              bottomRight: Radius.circular(16),
                            ),
                          ),
                          child: FAPadding.normalAll(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      widget.mission.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall!
                                          .copyWith(
                                              // color: widget.quest.rarity.getColor(),
                                              ),
                                    ),
                                    Text(
                                      widget.mission.rarity.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(
                                            color: widget.mission.rarity
                                                .getColor(),
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 80,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  const FAIcon(
                                                    icon: FAIcons.time,
                                                    color: FAColors.speed,
                                                    size: 16,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    widget.mission
                                                        .secondsToComplete
                                                        .secondsTotime(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium!,
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(
                                                height: 4,
                                              ),
                                              Row(
                                                children: [
                                                  const FAIcon(
                                                    icon: FAIcons.stamina,
                                                    color: FAColors.stamina,
                                                    size: 16,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    widget
                                                        .mission.staminaRequire
                                                        .toString(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium!,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                const FAIcon(
                                                  icon: FAIcons.questObjective,
                                                  color: FAColors.textSecondary,
                                                  size: 16,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  widget
                                                      .mission.objectives.length
                                                      .toString(),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 4,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  Loc.of(context)
                                                      .missionContainerLabelCombatPowerAbbr,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  widget.mission.totalCp
                                                      .toStringAsFixed(2),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FontStyle.italic,
                                                        color: FAColors
                                                            .primaryColor,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const FAIcon(
                                          icon: FAIcons.reward,
                                          color: FAColors.greyPrimary,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          Loc.of(context).missionsScreenRewards,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium!
                                              .copyWith(
                                                fontStyle: FontStyle.italic,
                                              ),
                                        ),
                                      ],
                                    ),
                                    FAPadding.xSmallVertical(
                                      child: Row(
                                        children: [
                                          Row(
                                            children: [
                                              const FaImage(
                                                FAImages.emberstone,
                                                width: 20,
                                                height: 20,
                                              ),
                                              const SizedBox(
                                                width: 4,
                                              ),
                                              Text(
                                                widget.mission.emberstoneReward
                                                    .toString(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.bold),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: widget.mission.rewardItems
                                                .map((item) {
                                              return Row(
                                                children: [
                                                  ItemContainer(
                                                    item: item,
                                                    size: 40,
                                                  ),
                                                  const SizedBox(
                                                    width: 4,
                                                  ),
                                                ],
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                        if (widget
                                            .mission.rewardCreatures.isNotEmpty)
                                          Row(
                                            children: widget
                                                .mission.rewardCreatures
                                                .map((creature) {
                                              return Row(
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                        color:
                                                            FAColors.generalBg,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    40 / 4)),
                                                    child: CreatureContainer(
                                                      creature: creature,
                                                      size: 40,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 4,
                                                  ),
                                                ],
                                              );
                                            }).toList(),
                                          )
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: TimeLeftContainer(
                      mission: widget.mission,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
