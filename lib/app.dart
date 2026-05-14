import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/theme.dart';
import 'package:gharse_mobile/features/auth/splash_screen.dart';
import 'package:gharse_mobile/widgets/layout/app_shell.dart';
import 'package:go_router/go_router.dart';

/// Root MaterialApp.router. The router is provided so we can swap it in
/// tests, and so future auth guards live as Riverpod providers.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: GsRoutes.splash,
    routes: [
      GoRoute(
        path: GsRoutes.splash,
        builder: (_, _) => const SplashScreen(),
      ),
      // Bottom-nav shell. Each branch keeps its own navigation stack so
      // pushing inside a tab doesn't pop the user out of that tab.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.home,
                builder: (_, _) => const TabPlaceholder(
                  title: 'Home',
                  subtitle: 'Hero, festival CTA, categories, maker cards land here.',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.browse,
                builder: (_, _) => const TabPlaceholder(
                  title: 'Search',
                  subtitle: 'Browse by category, search dishes & makers.',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.cart,
                builder: (_, _) => const TabPlaceholder(
                  title: 'Cart',
                  subtitle: 'Items grouped by maker, total before checkout.',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.orders,
                builder: (_, _) => const TabPlaceholder(
                  title: 'Orders',
                  subtitle: 'Your past and live orders, tracking.',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.account,
                builder: (_, _) => const TabPlaceholder(
                  title: 'Account',
                  subtitle: 'Plus, Wallet, Addresses, Refer, Settings, Help.',
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

class GharSeApp extends ConsumerWidget {
  const GharSeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: Env.appName,
      debugShowCheckedModeBanner: false,
      theme: GsTheme.light(),
      routerConfig: router,
    );
  }
}
