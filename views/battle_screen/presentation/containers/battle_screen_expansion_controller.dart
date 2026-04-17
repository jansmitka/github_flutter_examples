import 'package:flutter/material.dart';

abstract final class BattleScreenPanelIds {
  static const String battleLogs = 'battle-logs';
  static const String playerLoadout = 'player-loadout';
  static const String enemyLoadout = 'enemy-loadout';
}

class BattleScreenExpansionController extends ChangeNotifier {
  final Map<String, bool> _expandedPanels = <String, bool>{};
  final Map<String, VoidCallback> _collapseCallbacks = <String, VoidCallback>{};

  bool isExpanded(String id) => _expandedPanels[id] ?? false;

  bool get hasExpandedPanels => _expandedPanels.values.any((value) => value);

  void registerPanel({
    required String id,
    required VoidCallback collapse,
  }) {
    _collapseCallbacks[id] = collapse;
  }

  void unregisterPanel(String id) {
    final wasExpanded = _expandedPanels.remove(id) ?? false;
    _collapseCallbacks.remove(id);
    if (wasExpanded) {
      notifyListeners();
    }
  }

  void setExpanded(String id, bool isExpanded) {
    if (_expandedPanels[id] == isExpanded) {
      return;
    }
    _expandedPanels[id] = isExpanded;
    notifyListeners();
  }

  void dismissAll() {
    if (!hasExpandedPanels) {
      return;
    }
    final callbacks = List<VoidCallback>.from(_collapseCallbacks.values);
    for (final collapse in callbacks) {
      collapse();
    }
  }
}
