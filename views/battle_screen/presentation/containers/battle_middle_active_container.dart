import 'package:flutter/material.dart';

class BattleMiddleActiveContainer extends StatefulWidget {
  const BattleMiddleActiveContainer({super.key});

  @override
  State<BattleMiddleActiveContainer> createState() =>
      _BattleMiddleActiveContainerState();
}

class _BattleMiddleActiveContainerState
    extends State<BattleMiddleActiveContainer> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.amber,
      ),
    );
  }
}
