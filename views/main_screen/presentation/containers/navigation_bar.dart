import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/main_screen/blocs/main_bloc.dart';
import 'package:fantarise/src/views/main_screen/presentation/containers/navigation_bar_item.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:flutter/material.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class NavBar extends StatelessWidget {
  final MainState state;
  const NavBar({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: FAColors.greySecondary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Stack(
        children: [
          // Image.asset(FAImages.bgNavBar),
          SafeArea(
            child: IntrinsicHeight(
              child: FAPadding.normalAll(
                bottom: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    NavBarItem(
                      type: ScreenState.home,
                      icon: Icons.home_outlined,
                      iconActive: Icons.home,
                      label: Loc.of(context).mainScreenHomeScreen,
                      isActive: state.screenState == ScreenState.home ||
                          state.screenState == ScreenState.profile,
                    ),
                    NavBarItem(
                      type: ScreenState.loadout,
                      icon: Icons.adjust_outlined,
                      iconActive: Icons.adjust,
                      label: Loc.of(context).mainScreenLoadoutScreen,
                      isActive: state.screenState == ScreenState.loadout,
                    ),
                    NavBarItem(
                      type: ScreenState.collection,
                      icon: Icons.collections_outlined,
                      iconActive: Icons.collections,
                      label: Loc.of(context).mainScreenCollectionScreen,
                      isActive: state.screenState == ScreenState.collection,
                    ),
                    NavBarItem(
                      type: ScreenState.inventory,
                      icon: Icons.receipt_outlined,
                      iconActive: Icons.receipt,
                      label: Loc.of(context).mainScreenInventoryScreen,
                      isActive: state.screenState == ScreenState.inventory,
                    ),
                    NavBarItem(
                      type: ScreenState.market,
                      icon: Icons.shopping_cart_outlined,
                      iconActive: Icons.shopping_cart,
                      label: Loc.of(context).mainScreenMarketScreen,
                      isActive: state.screenState == ScreenState.market,
                    ),
                    // NavBarItem(
                    //   type: ScreenState.profile,
                    //   icon: Icons.person_outline,
                    //   iconActive: Icons.person,
                    //   label: Loc.of(context).mainScreenProfileScreen,
                    //   isActive: state.screenState == ScreenState.profile,
                    // ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
