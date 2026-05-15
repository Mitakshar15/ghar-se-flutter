import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:go_router/go_router.dart';

/// MakerShell — bottom-nav root for maker mode. Same StatefulShellRoute
/// pattern as the buyer AppShell, but with maker tabs and a deep-green
/// tint to signal the mode switch visually.
class MakerShell extends StatelessWidget {
  const MakerShell({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;

  static const _tabs = <_Tab>[
    _Tab(
      label: 'Home',
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard,
      path: GsRoutes.makerDashboard,
    ),
    _Tab(
      label: 'Orders',
      icon: Icons.assignment_outlined,
      activeIcon: Icons.assignment,
      path: GsRoutes.makerOrders,
    ),
    _Tab(
      label: 'Menu',
      icon: Icons.restaurant_menu_outlined,
      activeIcon: Icons.restaurant_menu,
      path: GsRoutes.makerMenu,
    ),
    _Tab(
      label: 'Calendar',
      icon: Icons.calendar_today_outlined,
      activeIcon: Icons.calendar_today,
      path: GsRoutes.makerCalendar,
    ),
    _Tab(
      label: 'More',
      icon: Icons.more_horiz,
      activeIcon: Icons.more_horiz,
      path: '/maker/more',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (i) => navigationShell.goBranch(
          i,
          initialLocation: i == navigationShell.currentIndex,
        ),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: GsColors.green,
        unselectedItemColor: GsColors.ink3,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: [
          for (final t in _tabs)
            BottomNavigationBarItem(
              icon: Icon(t.icon),
              activeIcon: Icon(t.activeIcon),
              label: t.label,
            ),
        ],
      ),
    );
  }
}

class _Tab {
  const _Tab({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.path,
  });
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final String path;
}
