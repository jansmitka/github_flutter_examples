import 'dart:ui' show lerpDouble;
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/services/enums/creature_sort_enum.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/router/routes.dart';
import 'package:fantarise/src/widgetbook/buttons/pill_button.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/services/enums/inventory_sort_enum.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/settings/fa_icon.dart';

class SearchAndSortBar extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onSortTap;
  final InventorySort? selectedInvSort;
  final CreatureSort? selectedCreSort;
  final List<FaCreature>? playerCreatures;

  const SearchAndSortBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSortTap,
    this.selectedInvSort,
    this.selectedCreSort,
    this.playerCreatures,
  });

  @override
  State<SearchAndSortBar> createState() => _SearchAndSortBarState();
}

class _SearchAndSortBarState extends State<SearchAndSortBar>
    with SingleTickerProviderStateMixin {
  final FocusNode _focusNode = FocusNode();

  late final AnimationController _ctrl;
  late final Animation<double> _t; // 0=collapsed, 1=expanded

  static const _height = 40.0;
  static const _radius = 28.0;
  static const _dur = Duration(milliseconds: 280);
  static const Curve _curve = Curves.easeInOutCubic;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: _dur);
    _t = CurvedAnimation(parent: _ctrl, curve: _curve);

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus && _ctrl.value > 0) _collapse();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  void _expand() {
    _ctrl.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  void _collapse() {
    _focusNode.unfocus();
    _ctrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final navigator = getIt<NavigationService>();
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        if (_ctrl.value > 0) _collapse();
      },
      child: AnimatedBuilder(
        animation: _t,
        builder: (context, _) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final maxW = constraints.maxWidth;

              // Search width animates from circle → full width
              final searchW = lerpDouble(_height, maxW, _t.value)!;

              final isAsc = widget.selectedInvSort?.isAscending() ??
                  widget.selectedCreSort?.isAscending();
              final iconPath = widget.selectedInvSort?.getIcon() ??
                  widget.selectedCreSort?.getIcon();

              return ClipRect(
                child: AnimatedContainer(
                  duration: _dur,
                  curve: _curve,
                  height: _height,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      // SEARCH track
                      Align(
                        alignment: Alignment.centerLeft,
                        child: SizedBox(
                          width: searchW,
                          height: double.infinity,
                          child: _ctrl.value > 0
                              ? FullWidthSearchField(
                                  controller: widget.controller,
                                  focusNode: _focusNode,
                                  onChanged: (val) {
                                    setState(() {}); // update clear suffix
                                    widget.onChanged(val);
                                  },
                                  onClear: () {
                                    widget.controller.clear();
                                    widget.onChanged('');
                                    _collapse();
                                  },
                                )
                              : _CircleIconButton(
                                  size: _height,
                                  icon: Icons.search_rounded,
                                  onTap: _expand,
                                ),
                        ),
                      ),

                      // SORT pill floats on the right; fades out and ignores pointer
                      Align(
                        alignment: Alignment.centerRight,
                        child: IgnorePointer(
                          ignoring: _ctrl.value > 0.0,
                          child: AnimatedOpacity(
                            opacity: _ctrl.value > 0.0 ? 0.0 : 1.0,
                            duration: _dur,
                            curve: _curve,
                            child: SizedBox(
                              height: _height,
                              // Give it natural width; no Row math → no overflow
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  if (widget.playerCreatures != null)
                                    FAPadding.smallHorizontal(
                                      child: PillButton(
                                        height: _height,
                                        onTap: () => navigator.navigateTo(
                                          Routes.albumScreen,
                                          arguments: {
                                            'playerCreatures':
                                                widget.playerCreatures!,
                                            'gameConfig':
                                                getIt<GameConfigRepository>()
                                                    .getConfig(),
                                          },
                                        ),
                                        child: const FAPadding.xSmall(
                                          child: Icon(
                                            Icons.photo_album,
                                            color: FAColors.primaryColor,
                                            size: 17,
                                          ),
                                        ),
                                      ),
                                    ),
                                  PillButton(
                                    height: _height,
                                    onTap: widget.onSortTap,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        FAIcon(
                                            icon: iconPath ?? '',
                                            size: 22,
                                            color: FAColors.primaryColor),
                                        Icon(
                                          isAsc ?? false
                                              ? Icons.arrow_drop_up
                                              : Icons.arrow_drop_down,
                                          color: FAColors.primaryColor,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final double size;
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.size,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: Material(
        color: FAColors.greySecondary,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Icon(icon, color: FAColors.greyPrimary),
        ),
      ),
    );
  }
}

class FullWidthSearchField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const FullWidthSearchField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: _SearchAndSortBarState._dur,
      curve: _SearchAndSortBarState._curve,
      decoration: BoxDecoration(
        color: FAColors.greySecondary,
        borderRadius: BorderRadius.circular(
          _SearchAndSortBarState._radius,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        autocorrect: false,
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.search,
        onTapOutside: (_) => FocusScope.of(context).unfocus(),
        style: Theme.of(context)
            .textTheme
            .bodyMedium, // ensure consistent vertical height
        decoration: InputDecoration(
          hintText: Loc.of(context).search,
          hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: FAColors.greyPrimary,
              ),
          border: InputBorder.none,
          isDense: true, // ✅ reduces default height
          contentPadding: const EdgeInsets.symmetric(
            vertical: 10, // ✅ centers text nicely
            horizontal: 0,
          ),
          prefixIconConstraints: const BoxConstraints(
              minWidth: 24, minHeight: 24), // ✅ smaller icon box
          prefixIcon: const Icon(Icons.search_rounded,
              size: 20, color: FAColors.greyPrimary),
          suffixIconConstraints: const BoxConstraints(
              minWidth: 24, minHeight: 24), // ✅ smaller close icon box
          suffixIcon: (controller.text.isNotEmpty)
              ? IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 20,
                  icon: const Icon(Icons.close, color: FAColors.primaryColor),
                  onPressed: onClear,
                )
              : null,
        ),
      ),
    );
  }
}
