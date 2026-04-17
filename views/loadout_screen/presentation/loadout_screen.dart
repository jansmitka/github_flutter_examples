import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:fantarise/my_app.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/services/enums/creature_sort_enum.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/loadout_sort_bs.dart';
import 'package:fantarise/src/views/bottom_sheets/select_loadout_bs/select_loadout_bs.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/components/search_sort_header.dart';
import 'package:fantarise/src/views/loadout_screen/application/bloc/loadout_bloc.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/components/expanded_loadout_section.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/components/loadout_collection_detail_panel.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/components/loadout_collection_slot.dart';
import 'package:fantarise/src/views/loadout_screen/presentation/components/loadout_section.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:fantarise/src/widgetbook/dialogs/modal_bottom_sheet.dart';
import 'package:fantarise/src/widgetbook/loadings/circular_loading_overlay.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:fantarise/src/widgetbook/wrappers/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class LoadoutScreen extends StatefulWidget {
  const LoadoutScreen({super.key});

  @override
  State<LoadoutScreen> createState() => _LoadoutScreenState();
}

class _LoadoutScreenState extends State<LoadoutScreen>
    with TickerProviderStateMixin, RouteAware {
  static const double _sheetMaxHeightFactor = 0.7;

  FaCreature? _selectedInCollection;

  final searchController = TextEditingController();
  late final LoadoutBloc bloc = getIt<LoadoutBloc>();
  late final AnimationController _sheetController;
  double? _collapsedSheetHeight;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    _sheetController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    setState(() {
      _selectedInCollection = null;
    });
  }

  @override
  void initState() {
    super.initState();
    _sheetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
      value: 0,
    );
    final userState = context.read<UserBloc>().state;
    final userId = userState.user!.userId!;
    final rawCreature = userState.rawCreatures;
    final loadout = userState.activeLoadout;
    bloc.add(LoadoutEvent.init(userId, rawCreature, loadout!));
  }

  void _toggleSheet() {
    final target = _sheetController.value < 0.5 ? 1.0 : 0.0;
    _sheetController.animateTo(
      target,
      curve: Curves.easeOutCubic,
    );
  }

  void _handleSheetDragUpdate(
    DragUpdateDetails details,
    double dragRange,
  ) {
    if (dragRange <= 0) {
      return;
    }

    _sheetController.stop();
    _sheetController.value =
        (_sheetController.value + ((details.primaryDelta ?? 0) / dragRange))
            .clamp(0.0, 1.0);
  }

  void _handleSheetDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    final target = velocity.abs() > 600
        ? (velocity > 0 ? 1.0 : 0.0)
        : (_sheetController.value >= 0.5 ? 1.0 : 0.0);

    _sheetController.animateTo(
      target,
      curve: Curves.easeOutCubic,
    );
  }

  void _updateCollapsedSheetHeight(Size size) {
    final nextHeight = size.height;
    if (nextHeight <= 0) {
      return;
    }

    final currentHeight = _collapsedSheetHeight;
    if (currentHeight != null && (currentHeight - nextHeight).abs() < 0.5) {
      return;
    }

    setState(() {
      _collapsedSheetHeight = nextHeight;
    });
  }

  void sortTapped(BuildContext context, CreatureSort selectedSort) async {
    final bloc = context.read<LoadoutBloc>();

    final result = await showFABottomSheet<CreatureSort>(
      context: context,
      title: Loc.of(context).collectionScreenSortTitle,
      builder: (context) => LoadoutSortBs(
        sort: selectedSort,
      ),
    );

    if (result != null) {
      bloc.add(LoadoutEvent.changeSortType(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final userId = context.read<UserBloc>().state.user!.userId!;
    return FAScreenWrapper(
      screenName: 'loadout_screen',
      title: Loc.of(context).loadoutScreenTitle,
      useExpanded: true,
      canBack: false,
      suffixWidget: const LoadoutSelectorChip(),
      child: BlocProvider.value(
        value: bloc,
        child: BlocListener<UserBloc, UserState>(
          listenWhen: (previous, current) =>
              previous.rawCreatures != current.rawCreatures ||
              previous.activeLoadout != current.activeLoadout,
          listener: (context, state) {
            context.read<LoadoutBloc>().add(
                  LoadoutEvent.refetchCollection(state.rawCreatures),
                );
            context.read<LoadoutBloc>().add(
                  LoadoutEvent.refetchLoadout(state.activeLoadout!),
                );
          },
          child: BlocBuilder<LoadoutBloc, LoadoutState>(
            builder: (context, state) {
              final creatures = state.creatures; // List<FaItem>
              final totalSlots = creatures.length;
              return LayoutBuilder(
                builder: (context, constraints) {
                  // Responsive columns: clamp to 4..10
                  final width = constraints.maxWidth;
                  // target tile + spacing ≈ 120
                  final crossAxisCount =
                      math.max(6, math.min(10, (width / 120).floor()));
                  const spacing = 12.0;
                  final collapsedSheetHeight = _collapsedSheetHeight;
                  final hasMeasuredCollapsedHeight =
                      collapsedSheetHeight != null && collapsedSheetHeight > 0;

                  final measurementProbe = Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: IgnorePointer(
                      child: Offstage(
                        offstage: true,
                        child: _MeasureSize(
                          onChange: _updateCollapsedSheetHeight,
                          child: const LoadoutSection(
                            key: Key('loadout_section_measure'),
                          ),
                        ),
                      ),
                    ),
                  );

                  if (!hasMeasuredCollapsedHeight) {
                    return Stack(
                      children: [
                        measurementProbe,
                        const Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: LoadoutSection(
                            key: Key('loadout_section'),
                          ),
                        ),
                      ],
                    );
                  }

                  final expandedSheetHeight = math.max(
                    collapsedSheetHeight,
                    math.min(
                      MediaQuery.sizeOf(context).height * _sheetMaxHeightFactor,
                      constraints.maxHeight,
                    ),
                  );
                  final dragRange = expandedSheetHeight - collapsedSheetHeight;

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      measurementProbe,
                      AnimatedBuilder(
                        animation: _sheetController,
                        builder: (context, child) {
                          final expansion = _sheetController.value;
                          final sheetHeight = lerpDouble(
                            collapsedSheetHeight,
                            expandedSheetHeight,
                            expansion,
                          )!;

                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                  top: collapsedSheetHeight + 15,
                                ),
                                child: Column(
                                  children: [
                                    SearchAndSortBar(
                                      controller: searchController,
                                      selectedCreSort: state.selectedSortType,
                                      onChanged: (val) =>
                                          context.read<LoadoutBloc>().add(
                                                LoadoutEvent.filterByText(val),
                                              ),
                                      onSortTap: () => sortTapped(
                                        context,
                                        state.selectedSortType,
                                      ),
                                    ),
                                    AnimatedSize(
                                      duration:
                                          const Duration(milliseconds: 250),
                                      curve: Curves.easeInOut,
                                      alignment: Alignment.topCenter,
                                      child: _selectedInCollection == null
                                          ? const SizedBox.shrink()
                                          : LoadoutCollectionDetailPanel(
                                              userId: userId,
                                              onClose: () => setState(() =>
                                                  _selectedInCollection = null),
                                              maxWidth: width,
                                            ),
                                    ),
                                    Expanded(
                                      child: Stack(
                                        children: [
                                          GridView.builder(
                                            padding:
                                                const EdgeInsets.all(spacing),
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: crossAxisCount,
                                              mainAxisSpacing: spacing,
                                              crossAxisSpacing: spacing,
                                              childAspectRatio: 1,
                                            ),
                                            itemCount: totalSlots,
                                            itemBuilder: (context, index) {
                                              final hasCreature =
                                                  index < creatures.length;
                                              final creature = hasCreature
                                                  ? creatures[index]
                                                  : null;

                                              return LoadoutCollectionSlot(
                                                creature: creature,
                                                onTap: hasCreature
                                                    ? () {
                                                        setState(() {
                                                          _selectedInCollection =
                                                              (_selectedInCollection ==
                                                                      creature)
                                                                  ? null
                                                                  : creature;
                                                        });
                                                        context
                                                            .read<LoadoutBloc>()
                                                            .add(
                                                              LoadoutEvent
                                                                  .selectCreature(
                                                                creature,
                                                              ),
                                                            );
                                                      }
                                                    : null,
                                              );
                                            },
                                          ),
                                          if (state.isLoading)
                                            const CircularLoadingOverlay(),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 0,
                                left: 0,
                                right: 0,
                                child: _LoadoutExpansionSheet(
                                  height: sheetHeight,
                                  progress: expansion,
                                  onTap: _toggleSheet,
                                  onVerticalDragUpdate: (details) =>
                                      _handleSheetDragUpdate(
                                    details,
                                    dragRange,
                                  ),
                                  onVerticalDragEnd: _handleSheetDragEnd,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class LoadoutSelectorChip extends StatefulWidget {
  const LoadoutSelectorChip({super.key});

  @override
  State<LoadoutSelectorChip> createState() => _LoadoutSelectorChipState();
}

class _LoadoutSelectorChipState extends State<LoadoutSelectorChip> {
  String loadoutName = '';

  @override
  void initState() {
    super.initState();
    loadoutName = context.read<UserBloc>().state.activeLoadout?.name ?? '';
  }

  void openLoadoutSelector(BuildContext context) async {
    final user = context.read<UserBloc>().state.user;
    if (user != null) {
      await showFABottomSheet<void>(
        context: context,
        title: Loc.of(context).bsSelectLoadout,
        builder: (context) => SelectLoadoutBS(
          user: user,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => openLoadoutSelector(context),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: FAColors.primaryColor,
          ),
        ),
        child: FAPadding.smallHorizontal(
          child: BlocListener<UserBloc, UserState>(
            listenWhen: (previous, current) =>
                (previous.activeLoadout != current.activeLoadout) &&
                current.activeLoadout != null,
            listener: (context, state) {
              setState(() {
                loadoutName = state.activeLoadout!.name;
              });
            },
            child: Row(
              children: [
                const SizedBox(
                  width: 4,
                ),
                Text(
                  loadoutName,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                ),
                const Icon(
                  Icons.arrow_drop_down_sharp,
                  color: FAColors.primaryColor,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoadoutExpansionSheet extends StatelessWidget {
  static const double _cornerRadius = 28.0;
  static const double _handleHeight = 20.0;
  static const double _handleOverflow = 10.0;
  static const double _shadowExtent = 36.0;

  final double height;
  final double progress;
  final VoidCallback onTap;
  final GestureDragUpdateCallback onVerticalDragUpdate;
  final GestureDragEndCallback onVerticalDragEnd;

  const _LoadoutExpansionSheet({
    required this.height,
    required this.progress,
    required this.onTap,
    required this.onVerticalDragUpdate,
    required this.onVerticalDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    final collapsedOpacity =
        (1 - Curves.easeOut.transform(progress)).clamp(0.0, 1.0);
    final expandedOpacity = Curves.easeIn.transform(progress).clamp(0.0, 1.0);
    final handleTop = height - (_handleHeight - _handleOverflow);

    return SizedBox(
      height: height + math.max(_handleOverflow, _shadowExtent),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _BottomSheetShadowPainter(
                  containerHeight: height,
                  cornerRadius: _cornerRadius,
                  visibleFraction: 0.15,
                  shadowExtent: _shadowExtent,
                  shadowColor: Colors.black.withValues(alpha: 0.12),
                ),
              ),
            ),
          ),
          Container(
            height: height,
            decoration: const BoxDecoration(
              color: FAColors.generalBg,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(_cornerRadius),
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(_cornerRadius),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  IgnorePointer(
                    ignoring: progress > 0.5,
                    child: Opacity(
                      opacity: collapsedOpacity,
                      child: const LoadoutSection(
                        key: Key('loadout_section'),
                      ),
                    ),
                  ),
                  IgnorePointer(
                    ignoring: progress < 0.5,
                    child: Opacity(
                      opacity: expandedOpacity,
                      child: const ExpandedLoadoutSection(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: handleTop,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: onTap,
                onVerticalDragUpdate: onVerticalDragUpdate,
                onVerticalDragEnd: onVerticalDragEnd,
                child: Container(
                  width: 82,
                  height: _handleHeight,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: FAColors.primaryColor.withValues(alpha: 0.22),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 28,
                      height: 4,
                      decoration: BoxDecoration(
                        color: FAColors.primaryColor.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomSheetShadowPainter extends CustomPainter {
  final double containerHeight;
  final double cornerRadius;
  final double visibleFraction;
  final double shadowExtent;
  final Color shadowColor;

  const _BottomSheetShadowPainter({
    required this.containerHeight,
    required this.cornerRadius,
    required this.visibleFraction,
    required this.shadowExtent,
    required this.shadowColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final sheetPath = Path()
      ..addRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(0, 0, size.width, containerHeight),
          bottomLeft: Radius.circular(cornerRadius),
          bottomRight: Radius.circular(cornerRadius),
        ),
      );

    canvas.save();
    canvas.clipRect(
      Rect.fromLTRB(
        -shadowExtent,
        containerHeight * (1 - visibleFraction),
        size.width + shadowExtent,
        containerHeight + shadowExtent,
      ),
    );
    canvas.drawShadow(
      sheetPath,
      shadowColor,
      24,
      false,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BottomSheetShadowPainter oldDelegate) {
    return oldDelegate.containerHeight != containerHeight ||
        oldDelegate.cornerRadius != cornerRadius ||
        oldDelegate.visibleFraction != visibleFraction ||
        oldDelegate.shadowExtent != shadowExtent ||
        oldDelegate.shadowColor != shadowColor;
  }
}

class _MeasureSize extends SingleChildRenderObjectWidget {
  final ValueChanged<Size> onChange;

  const _MeasureSize({
    required this.onChange,
    required super.child,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderMeasureSize(onChange);
  }

  @override
  void updateRenderObject(
    BuildContext context,
    covariant _RenderMeasureSize renderObject,
  ) {
    renderObject.onChange = onChange;
  }
}

class _RenderMeasureSize extends RenderProxyBox {
  ValueChanged<Size> onChange;
  Size? _oldSize;

  _RenderMeasureSize(this.onChange);

  @override
  void performLayout() {
    super.performLayout();

    final newSize = child?.size;
    if (newSize == null || newSize == _oldSize) {
      return;
    }

    _oldSize = newSize;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (attached) {
        onChange(newSize);
      }
    });
  }
}
