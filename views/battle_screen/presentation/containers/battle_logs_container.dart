import 'package:fantarise/src/game_engine/battle/battle_log.dart';
import 'package:fantarise/src/game_engine/battle/test/battle_engine_test_bloc.dart';
import 'package:fantarise/src/settings/fa_icon.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/battle_screen/presentation/containers/battle_screen_expansion_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BattleLogsContainer extends StatefulWidget {
  final BattleScreenExpansionController expansionController;

  const BattleLogsContainer({
    super.key,
    required this.expansionController,
  });

  @override
  State<BattleLogsContainer> createState() => _BattleLogsContainerState();
}

class _BattleLogsContainerState extends State<BattleLogsContainer> {
  static const double _collapsedLogSize = 35;
  static const double _containerHeight = 450;

  int? _selectedLogIndex;

  @override
  void initState() {
    super.initState();
    widget.expansionController.registerPanel(
      id: BattleScreenPanelIds.battleLogs,
      collapse: _dismissDetail,
    );
  }

  @override
  void didUpdateWidget(covariant BattleLogsContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.expansionController == widget.expansionController) {
      return;
    }
    oldWidget.expansionController
        .unregisterPanel(BattleScreenPanelIds.battleLogs);
    widget.expansionController.registerPanel(
      id: BattleScreenPanelIds.battleLogs,
      collapse: _dismissDetail,
    );
    widget.expansionController.setExpanded(
      BattleScreenPanelIds.battleLogs,
      _selectedLogIndex != null,
    );
  }

  @override
  void dispose() {
    widget.expansionController.unregisterPanel(BattleScreenPanelIds.battleLogs);
    super.dispose();
  }

  void _setSelectedLogIndex(int? value) {
    if (_selectedLogIndex == value) {
      return;
    }
    setState(() {
      _selectedLogIndex = value;
    });
    widget.expansionController.setExpanded(
      BattleScreenPanelIds.battleLogs,
      value != null,
    );
  }

  void _onLogTap(int index) {
    if (_selectedLogIndex == index) {
      _setSelectedLogIndex(null);
    } else {
      _setSelectedLogIndex(index);
    }
  }

  void _dismissDetail() {
    if (_selectedLogIndex == null) {
      return;
    }
    _setSelectedLogIndex(null);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BattleEngineTestBloc, BattleEngineTestState>(
      builder: (context, state) {
        if (!state.initialized) {
          return const SizedBox.shrink();
        }
        final logs = state.battleState?.logs ?? const <BattleLog>[];
        final maxExpandedWidth = MediaQuery.sizeOf(context).width * 0.7;
        final selectedIndex = (_selectedLogIndex != null &&
                _selectedLogIndex! >= 0 &&
                _selectedLogIndex! < logs.length)
            ? _selectedLogIndex
            : null;
        if (_selectedLogIndex != null && selectedIndex == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              return;
            }
            _dismissDetail();
          });
        }
        final panelWidth = logs.isEmpty
            ? 0.0
            : (selectedIndex == null ? _collapsedLogSize : maxExpandedWidth);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          width: panelWidth,
          height: _containerHeight,
          child: SingleChildScrollView(
            child: Column(
              children: [
                for (int i = 0; i < logs.length; i++)
                  _BattleLogRow(
                    log: logs[i],
                    isExpanded: selectedIndex == i,
                    collapsedSize: _collapsedLogSize,
                    maxExpandedWidth: maxExpandedWidth,
                    onTap: () => _onLogTap(i),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BattleLogRow extends StatelessWidget {
  final BattleLog log;
  final bool isExpanded;
  final double collapsedSize;
  final double maxExpandedWidth;
  final VoidCallback onTap;

  const _BattleLogRow({
    required this.log,
    required this.isExpanded,
    required this.collapsedSize,
    required this.maxExpandedWidth,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: Alignment.topRight,
          child: Container(
            constraints: isExpanded
                ? BoxConstraints(
                    minWidth: collapsedSize,
                    minHeight: collapsedSize,
                    maxWidth: maxExpandedWidth,
                  )
                : null,
            width: isExpanded ? null : collapsedSize,
            height: isExpanded ? null : collapsedSize,
            margin: const EdgeInsets.symmetric(vertical: 2),
            padding: EdgeInsets.all(isExpanded ? 8 : 4),
            decoration: BoxDecoration(
              color: isExpanded ? FAColors.greyPrimary : FAColors.greySecondary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              layoutBuilder: (currentChild, previousChildren) {
                return currentChild ?? const SizedBox.shrink();
              },
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: isExpanded
                  ? BattleLogExpandedContainer(
                      key: ValueKey(
                        'expanded-log-${log.turn}-${log.tick}-${log.createdAt.microsecondsSinceEpoch}',
                      ),
                      log: log,
                    )
                  : FAIcon(
                      key: ValueKey(
                        'collapsed-log-${log.turn}-${log.tick}-${log.createdAt.microsecondsSinceEpoch}',
                      ),
                      icon: log.icon ?? log.type.getIcon(),
                      color: log.type.getColor(),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class BattleLogExpandedContainer extends StatelessWidget {
  final BattleLog log;
  const BattleLogExpandedContainer({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                'T${log.turn}, k${log.tick}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                log.source,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Text(
          log.description,
          style: const TextStyle(
            fontSize: 10,
            height: 1.25,
          ),
          softWrap: true,
        ),
      ],
    );
  }
}
