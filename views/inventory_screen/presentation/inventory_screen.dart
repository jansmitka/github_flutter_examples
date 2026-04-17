import 'dart:math' as math;

import 'package:fantarise/my_app.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/services/enums/inventory_sort_enum.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/router/routes.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/bottom_sheets/inventory_sort_bs.dart';
import 'package:fantarise/src/views/inventory_screen/application/bloc/inventory_bloc.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/components/inventory_item_detail.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/components/inventory_slot.dart';
import 'package:fantarise/src/views/inventory_screen/presentation/components/search_sort_header.dart';
import 'package:fantarise/src/views/main_screen/blocs/user_bloc.dart';
import 'package:fantarise/src/widgetbook/dialogs/modal_bottom_sheet.dart';
import 'package:fantarise/src/widgetbook/loadings/circular_loading_overlay.dart';
import 'package:fantarise/src/widgetbook/wrappers/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class InvetoryScreen extends StatefulWidget {
  const InvetoryScreen({super.key});

  @override
  State<InvetoryScreen> createState() => _InvetoryScreenState();
}

class _InvetoryScreenState extends State<InvetoryScreen>
    with TickerProviderStateMixin, RouteAware {
  FaItem? _selected;
  final searchController = TextEditingController();
  late final InventoryBloc bloc = getIt<InventoryBloc>();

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
    searchController.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    setState(() {
      _selected = null;
    });
  }

  @override
  void initState() {
    super.initState();
    final userId = context.read<UserBloc>().state.user!.userId!;
    final rawItems = context.read<UserBloc>().state.rawItems;
    bloc.add(InventoryEvent.init(userId, rawItems));
  }

  void sortTapped(BuildContext context, InventorySort selectedSort) async {
    final bloc = context.read<InventoryBloc>();

    final result = await showFABottomSheet<InventorySort>(
      context: context,
      title: Loc.of(context).inventoryScreenSortTitle,
      builder: (context) => InventorySortBS(
        sort: selectedSort,
      ),
    );

    if (result != null) {
      bloc.add(InventoryEvent.changeSortType(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final userId = context.read<UserBloc>().state.user!.userId!;
    return BlocProvider.value(
      value: bloc,
      child: FAScreenWrapper(
        title: Loc.of(context).inventoryScreenTitle,
        screenName: 'inventory_screen',
        suffixWidget: GestureDetector(
          onTap: () => getIt<NavigationService>().navigateTo(
            Routes.craftingScreen,
            arguments: {
              'userId': context.read<UserBloc>().state.user!.userId,
              'activeTraits': context.read<UserBloc>().state.activeAwTraits,
            },
          ),
          child: const Icon(
            Icons.card_giftcard_rounded,
            color: FAColors.primaryColor,
          ),
        ),
        useExpanded: true,
        canBack: false,
        child: BlocListener<UserBloc, UserState>(
          listenWhen: (previous, current) =>
              previous.rawItems != current.rawItems,
          listener: (context, state) {
            context
                .read<InventoryBloc>()
                .add(InventoryEvent.refetchInventory(state.rawItems));
          },
          child: BlocBuilder<InventoryBloc, InventoryState>(
            builder: (context, state) {
              final items = state.items;
              final totalSlots = items.length;
              final isTypeSort =
                  state.selectedSortType == InventorySort.typeAsc ||
                      state.selectedSortType == InventorySort.typeDsc;

              String typeLabel(ItemType type) {
                final name = type.name;
                return name.isEmpty
                    ? ''
                    : '${name[0].toUpperCase()}${name.substring(1)}s';
              }

              return LayoutBuilder(
                builder: (context, constraints) {
                  // Responsive columns: clamp to 4..10
                  final width = constraints.maxWidth;
                  // target tile + spacing ≈ 120
                  final crossAxisCount =
                      math.max(4, math.min(10, (width / 120).floor()));
                  const spacing = 12.0;

                  return Column(
                    children: [
                      SearchAndSortBar(
                        controller: searchController,
                        selectedInvSort: state.selectedSortType,
                        onChanged: (val) => context.read<InventoryBloc>().add(
                              InventoryEvent.filterByText(val),
                            ),
                        onSortTap: () =>
                            sortTapped(context, state.selectedSortType),
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        alignment: Alignment.topCenter,
                        child: _selected == null
                            ? const SizedBox.shrink()
                            : ItemDetailPanel(
                                userId: userId,
                                onClose: () => setState(() => _selected = null),
                                maxWidth: width,
                              ),
                      ),
                      Expanded(
                        child: Stack(
                          children: [
                            if (!isTypeSort)
                              GridView.builder(
                                padding: const EdgeInsets.all(spacing),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  mainAxisSpacing: spacing,
                                  crossAxisSpacing: spacing,
                                  childAspectRatio: 1,
                                ),
                                itemCount: totalSlots,
                                itemBuilder: (context, index) {
                                  final hasItem = index < items.length;
                                  final item = hasItem ? items[index] : null;

                                  return InventorySlot(
                                    item: item,
                                    onTap: hasItem
                                        ? () {
                                            setState(() {
                                              _selected = (_selected == item)
                                                  ? null
                                                  : item;
                                            });
                                            context.read<InventoryBloc>().add(
                                                InventoryEvent.selectItem(
                                                    item));
                                          }
                                        : null,
                                  );
                                },
                              ),
                            if (isTypeSort)
                              Builder(
                                builder: (context) {
                                  final sections = <_TypeSection>[];
                                  ItemType? currentType;
                                  List<FaItem> currentItems = [];

                                  for (final item in items) {
                                    if (currentType != item.type) {
                                      if (currentItems.isNotEmpty) {
                                        sections.add(
                                          _TypeSection(
                                              currentType!, currentItems),
                                        );
                                      }
                                      currentType = item.type;
                                      currentItems = [item];
                                    } else {
                                      currentItems.add(item);
                                    }
                                  }
                                  if (currentItems.isNotEmpty &&
                                      currentType != null) {
                                    sections.add(
                                      _TypeSection(currentType, currentItems),
                                    );
                                  }

                                  return CustomScrollView(
                                    slivers: [
                                      for (final section in sections) ...[
                                        SliverToBoxAdapter(
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                                spacing, spacing, spacing, 4),
                                            child: Text(
                                              typeLabel(section.type),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleSmall,
                                            ),
                                          ),
                                        ),
                                        SliverPadding(
                                          padding: const EdgeInsets.fromLTRB(
                                              spacing, 0, spacing, spacing),
                                          sliver: SliverGrid(
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: crossAxisCount,
                                              mainAxisSpacing: spacing,
                                              crossAxisSpacing: spacing,
                                              childAspectRatio: 1,
                                            ),
                                            delegate:
                                                SliverChildBuilderDelegate(
                                              (context, index) {
                                                final item =
                                                    section.items[index];
                                                return InventorySlot(
                                                  item: item,
                                                  onTap: () {
                                                    setState(() {
                                                      _selected =
                                                          (_selected == item)
                                                              ? null
                                                              : item;
                                                    });
                                                    context
                                                        .read<InventoryBloc>()
                                                        .add(InventoryEvent
                                                            .selectItem(item));
                                                  },
                                                );
                                              },
                                              childCount: section.items.length,
                                            ),
                                          ),
                                        ),
                                      ],
                                      if (sections.isEmpty)
                                        const SliverToBoxAdapter(
                                          child: SizedBox.shrink(),
                                        ),
                                    ],
                                  );
                                },
                              ),
                            if (state.isLoading) const CircularLoadingOverlay(),
                          ],
                        ),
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

class _TypeSection {
  final ItemType type;
  final List<FaItem> items;

  _TypeSection(this.type, this.items);
}
