import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/config/router_refresh.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/theme.dart';
import 'package:gharse_mobile/features/account/account_screen.dart';
import 'package:gharse_mobile/features/addresses/addresses_screen.dart';
import 'package:gharse_mobile/features/addresses/edit_address_screen.dart';
import 'package:gharse_mobile/features/addresses/pick_on_map_screen.dart';
import 'package:gharse_mobile/features/auth/auth_controller.dart';
import 'package:gharse_mobile/features/auth/location_screen.dart';
import 'package:gharse_mobile/features/auth/login_screen.dart';
import 'package:gharse_mobile/features/auth/onboarding_screen.dart';
import 'package:gharse_mobile/features/auth/otp_screen.dart';
import 'package:gharse_mobile/features/auth/splash_screen.dart';
import 'package:gharse_mobile/features/cart/cart_screen.dart';
import 'package:gharse_mobile/features/checkout/checkout_screen.dart';
import 'package:gharse_mobile/features/home/home_screen.dart';
import 'package:gharse_mobile/features/item/item_screen.dart';
import 'package:gharse_mobile/features/maker/maker_screen.dart';
import 'package:gharse_mobile/features/maker_calendar/maker_calendar_screen.dart';
import 'package:gharse_mobile/features/maker_dashboard/maker_dashboard_screen.dart';
import 'package:gharse_mobile/features/maker_earnings/maker_earnings_screen.dart';
import 'package:gharse_mobile/features/maker_menu/maker_menu_screen.dart';
import 'package:gharse_mobile/features/maker_more/maker_more_screen.dart';
import 'package:gharse_mobile/features/maker_orders/maker_orders_screen.dart';
import 'package:gharse_mobile/features/maker_profile/maker_profile_screen.dart';
import 'package:gharse_mobile/features/orders/order_success_screen.dart';
import 'package:gharse_mobile/features/orders/order_tracking_screen.dart';
import 'package:gharse_mobile/features/orders/orders_screen.dart';
import 'package:gharse_mobile/features/plus/plus_screen.dart';
import 'package:gharse_mobile/features/search/search_screen.dart';
import 'package:gharse_mobile/l10n/app_localizations.dart';
import 'package:gharse_mobile/widgets/feedback/coming_soon_screen.dart';
import 'package:gharse_mobile/widgets/feedback/offline_banner.dart';
import 'package:gharse_mobile/widgets/layout/app_shell.dart';
import 'package:gharse_mobile/widgets/layout/maker_shell.dart';
import 'package:go_router/go_router.dart';

/// Routes that are reachable WITHOUT a session. The redirect guard sends
/// authenticated users away from these to /home. `/location` is intentionally
/// NOT here — it's the post-OTP address-pick step, reached only after the
/// session has flipped to authenticated.
const _authRoutes = <String>{
  GsRoutes.onboard,
  GsRoutes.login,
  GsRoutes.otp,
};

/// Root MaterialApp.router. The router is provided so we can swap it in
/// tests, and so future auth guards live as Riverpod providers.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = AuthRouterRefresh(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: GsRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final goingTo = state.matchedLocation;

      // Splash is sacred — let it render. It watches auth state itself
      // and pushes onward once secure-storage hydration is done.
      if (goingTo == GsRoutes.splash) return null;
      // While the controller is still hydrating, don't interfere — the
      // splash will be on screen and will redirect when it's ready.
      if (auth.isLoading || auth.hasError) return null;

      final value = auth.value ?? const AuthState.unknown();
      final isOnAuthRoute = _authRoutes.contains(goingTo);

      return switch (value) {
        AuthAuthenticated() when isOnAuthRoute => GsRoutes.home,
        AuthUnauthenticated() when !isOnAuthRoute => GsRoutes.login,
        _ => null,
      };
    },
    routes: [
      GoRoute(
        path: GsRoutes.splash,
        builder: (_, _) => const SplashScreen(),
      ),
      GoRoute(
        path: GsRoutes.onboard,
        builder: (_, _) => const OnboardingScreen(),
      ),
      GoRoute(
        path: GsRoutes.login,
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: GsRoutes.otp,
        builder: (_, _) => const OtpScreen(),
      ),
      GoRoute(
        path: GsRoutes.location,
        builder: (_, _) => const LocationScreen(),
      ),
      // Detail routes — sit above the bottom-nav shell so they cover the
      // tab bar (Swiggy/Zomato pattern). Pop returns to whatever tab the
      // user was on.
      GoRoute(
        path: GsRoutes.maker,
        builder: (_, state) => MakerScreen(
          id: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: GsRoutes.item,
        builder: (_, state) => ItemScreen(
          id: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: GsRoutes.checkout,
        builder: (_, _) => const CheckoutScreen(),
      ),
      GoRoute(
        path: GsRoutes.orderSuccess,
        builder: (_, state) => OrderSuccessScreen(
          id: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: GsRoutes.tracking,
        builder: (_, state) => OrderTrackingScreen(
          id: state.pathParameters['id']!,
        ),
      ),
      // Account-tab destinations. Sit above the shell so they cover the
      // bottom nav while open.
      GoRoute(
        path: GsRoutes.addresses,
        builder: (_, _) => const AddressesScreen(),
      ),
      GoRoute(
        path: GsRoutes.addAddress,
        builder: (_, _) => const EditAddressScreen(),
      ),
      GoRoute(
        path: GsRoutes.pickOnMap,
        builder: (_, _) => const PickOnMapScreen(),
      ),
      GoRoute(
        path: '/addresses/:id/edit',
        builder: (_, state) => EditAddressScreen(
          addressId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        path: GsRoutes.plus,
        builder: (_, _) => const PlusScreen(),
      ),
      GoRoute(
        path: GsRoutes.wallet,
        builder: (_, _) => const ComingSoonScreen(
          title: 'Wallet',
          subtitle: 'Credits, refunds, and Plus statement land here in '
              'a future phase.',
          emoji: '👛',
        ),
      ),
      GoRoute(
        path: GsRoutes.help,
        builder: (_, _) => const ComingSoonScreen(
          title: 'Help centre',
          subtitle: 'FAQs, refund policy, and a way to message us. '
              'Building this in Phase 5b.',
          emoji: '💬',
        ),
      ),
      GoRoute(
        path: GsRoutes.notifications,
        builder: (_, _) => const ComingSoonScreen(
          title: 'Notifications',
          subtitle: 'Order updates and festival reminders will live here.',
          emoji: '🔔',
        ),
      ),
      GoRoute(
        path: GsRoutes.refer,
        builder: (_, _) => const ComingSoonScreen(
          title: 'Refer & earn',
          subtitle: 'Invite friends to Ghar Se. Both of you get '
              '₹100 on their first order.',
          emoji: '🤝',
        ),
      ),
      GoRoute(
        path: GsRoutes.ourStory,
        builder: (_, _) => const ComingSoonScreen(
          title: 'Our story',
          subtitle: 'Why we built Ghar Se in Sirsi.',
          emoji: '🌿',
        ),
      ),
      GoRoute(
        path: GsRoutes.makerOnboard,
        builder: (_, _) => const ComingSoonScreen(
          title: 'Become a maker',
          subtitle: 'FSSAI registration, KYC, bank linking and your '
              'first listing flow lands in Phase 6b. For now the maker '
              'mode is unlocked from the Account tab.',
          emoji: '🍳',
        ),
      ),
      GoRoute(
        path: GsRoutes.makerEarnings,
        builder: (_, _) => const MakerEarningsScreen(),
      ),
      GoRoute(
        path: GsRoutes.makerProfile,
        builder: (_, _) => const MakerProfileScreen(),
      ),
      GoRoute(
        path: GsRoutes.rateOrder,
        builder: (_, state) => ComingSoonScreen(
          title: 'Rate order ${state.pathParameters['id']}',
          subtitle: 'Rating + review submission flow — Phase 5b.',
          emoji: '⭐',
        ),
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
                builder: (_, _) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.browse,
                builder: (_, _) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.cart,
                builder: (_, _) => const CartScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.orders,
                builder: (_, _) => const OrdersScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.account,
                builder: (_, _) => const AccountScreen(),
              ),
            ],
          ),
        ],
      ),
      // Maker-mode shell — separate StatefulShellRoute with its own bottom
      // nav. Lives in parallel to the buyer shell; the user enters it by
      // navigating to /maker/dashboard (via AppMode toggle in Account).
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) =>
            MakerShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.makerDashboard,
                builder: (_, _) => const MakerDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.makerOrders,
                builder: (_, _) => const MakerOrdersScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.makerMenu,
                builder: (_, _) => const MakerMenuScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.makerCalendar,
                builder: (_, _) => const MakerCalendarScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: GsRoutes.makerMore,
                builder: (_, _) => const MakerMoreScreen(),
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
      // i18n — supported locales follow l10n.yaml. Missing translations
      // fall back to English so the UI never blanks.
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) =>
          OfflineBanner.wrap(child ?? const SizedBox()),
    );
  }
}
