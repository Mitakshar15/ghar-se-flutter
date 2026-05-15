import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/data/repositories/auth_repository.dart';
import 'package:gharse_mobile/data/secure_storage.dart';
import 'package:gharse_mobile/domain/maker.dart';

/// AuthState — sealed union representing the user's auth status.
///
/// `unknown`        — we haven't checked secure storage yet (very brief).
/// `unauthenticated`— no token in secure storage / session expired.
/// `authenticated`  — bearer token present + maker hydrated.
sealed class AuthState {
  const AuthState();
  const factory AuthState.unknown() = AuthUnknown;
  const factory AuthState.unauthenticated() = AuthUnauthenticated;
  const factory AuthState.authenticated(Maker maker) = AuthAuthenticated;
}

final class AuthUnknown extends AuthState {
  const AuthUnknown();
}

final class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

final class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.maker);
  final Maker maker;
}

/// AuthController — single source of truth for the auth lifecycle.
///
/// On `build()` it inspects secure storage and tries to hydrate the session.
/// `verifyOtp` runs the repository call, persists the token, and flips state.
/// `signOut` wipes storage and flips state back. UI watches `authStateProvider`
/// for routing decisions; everything else (api_client, repositories) reads
/// the token straight from secure storage.
class AuthController extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    final storage = ref.read(secureStorageProvider);

    final token = await storage.read(SecureKeys.accessToken);
    if (token == null || token.isEmpty) {
      return const AuthState.unauthenticated();
    }
    // Token exists — silently revalidate. If fetchMe throws (expired,
    // network error), drop back to unauthenticated rather than blocking
    // the user on the splash.
    try {
      final repo = ref.read(authRepositoryProvider);
      final maker = await repo.fetchMe();
      return AuthState.authenticated(maker);
    } on Object {
      await storage.delete(SecureKeys.accessToken);
      await storage.delete(SecureKeys.refreshToken);
      return const AuthState.unauthenticated();
    }
  }

  /// Called by the OTP screen on a successful 6-digit submission.
  /// Persists tokens to secure storage and flips state to authenticated.
  Future<void> verifyOtp({
    required String requestId,
    required String code,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(authRepositoryProvider);
      final session = await repo.verifyOtp(requestId: requestId, code: code);
      final storage = ref.read(secureStorageProvider);
      await storage.write(SecureKeys.accessToken, session.accessToken);
      await storage.write(SecureKeys.refreshToken, session.refreshToken);
      return AuthState.authenticated(session.maker);
    });
  }

  /// Wipes tokens and flips state. Routes will redirect to the login screen.
  Future<void> signOut() async {
    final storage = ref.read(secureStorageProvider);
    await storage.delete(SecureKeys.accessToken);
    await storage.delete(SecureKeys.refreshToken);
    state = const AsyncData(AuthState.unauthenticated());
  }
}

final authControllerProvider =
    AsyncNotifierProvider<AuthController, AuthState>(AuthController.new);
