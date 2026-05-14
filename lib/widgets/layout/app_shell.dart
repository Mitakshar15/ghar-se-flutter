import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:go_router/go_router.dart';

/// AppShell — bottom-nav root for the buyer experience. Wraps a
/// StatefulShellRoute so each tab keeps its own navigation stack.
///
/// Maker-mode is a separate route subtree (not bottom-nav based) and lives
/// outside this shell.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const _tabs = [
    _Tab(label: 'Home', icon: Icons.home_outlined, activeIcon: Icons.home, path: GsRoutes.home),
    _Tab(label: 'Search', icon: Icons.search, activeIcon: Icons.search, path: GsRoutes.browse),
    _Tab(label: 'Cart', icon: Icons.shopping_bag_outlined, activeIcon: Icons.shopping_bag, path: GsRoutes.cart),
    _Tab(label: 'Orders', icon: Icons.inventory_2_outlined, activeIcon: Icons.inventory_2, path: GsRoutes.orders),
    _Tab(label: 'Account', icon: Icons.person_outline, activeIcon: Icons.person, path: GsRoutes.account),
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

/// Generic placeholder used by Phase-0 tab routes. Each real feature will
/// replace its placeholder with the actual screen in later phases.
class TabPlaceholder extends StatelessWidget {
  const TabPlaceholder({required this.title, required this.subtitle, super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: GsSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: GsColors.greenLighter,
                  borderRadius: BorderRadius.circular(GsRadius.xl),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.construction, size: 32, color: GsColors.green),
              ),
              const SizedBox(height: GsSpacing.lg),
              Text(
                title,
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: GsSpacing.sm),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(color: GsColors.ink2),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
