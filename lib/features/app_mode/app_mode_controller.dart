import 'package:flutter_riverpod/flutter_riverpod.dart';

/// AppMode — which side of the marketplace the user is currently using.
///
/// The same person can be both a buyer (ordering food) and a maker (selling
/// food). They toggle between modes from the Account tab; the router uses
/// this to pick the right bottom-nav shell.
enum AppMode { buyer, maker }

class AppModeController extends Notifier<AppMode> {
  @override
  AppMode build() {
    // Always start in buyer mode. The toggle persists within a single
    // session via the Riverpod state; a cold start always lands the user
    // back in buyer mode (matches the prototype demo reset rule — see
    // AuthController for the same policy). Real persistence (for the
    // production build) lands in Phase 7 alongside session restore.
    return AppMode.buyer;
  }

  void becomeMaker() => state = AppMode.maker;
  void backToBuyer() => state = AppMode.buyer;
  void toggle() => state =
      state == AppMode.buyer ? AppMode.maker : AppMode.buyer;
}

final appModeProvider =
    NotifierProvider<AppModeController, AppMode>(AppModeController.new);
