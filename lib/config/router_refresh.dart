import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/features/auth/auth_controller.dart';

/// GoRouter takes a [Listenable] via `refreshListenable` and re-evaluates
/// redirects whenever it notifies. This adapter bridges the auth controller
/// (a Riverpod AsyncNotifierProvider) into that interface.
///
/// Specialised on [authControllerProvider] — Riverpod 3 doesn't export
/// `ProviderListenable` publicly, so a generic adapter would dangle off
/// internal symbols. Adding a sibling adapter for another provider is a
/// 5-line copy/paste; the indirection is not worth the leaky abstraction.
class AuthRouterRefresh extends ChangeNotifier {
  AuthRouterRefresh(this._ref) {
    _sub = _ref.listen<AsyncValue<AuthState>>(
      authControllerProvider,
      (_, _) => notifyListeners(),
    );
  }

  final Ref _ref;
  late final ProviderSubscription<AsyncValue<AuthState>> _sub;

  @override
  void dispose() {
    _sub.close();
    super.dispose();
  }
}
