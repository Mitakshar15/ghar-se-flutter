import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/mock/fixtures.dart';
import 'package:gharse_mobile/domain/maker.dart';

/// AuthRepository — abstract contract for the auth API surface.
/// Mirrors the web's `gharse-web/src/features/auth/api.ts`:
///   - requestOtp(phone)            → returns a server-side requestId
///   - verifyOtp(requestId, code)   → returns token + maker
///   - fetchMe()                    → silently revalidates current session
abstract interface class AuthRepository {
  Future<OtpRequest> requestOtp(String phone);

  /// Verifies the OTP. For the mock impl, the only accepted code is `123456`.
  Future<VerifiedSession> verifyOtp({required String requestId, required String code});

  Future<Maker> fetchMe();
}

class OtpRequest {
  const OtpRequest({required this.requestId, required this.expiresInSec});
  final String requestId;
  final int expiresInSec;
}

class VerifiedSession {
  const VerifiedSession({
    required this.accessToken,
    required this.refreshToken,
    required this.maker,
  });
  final String accessToken;
  final String refreshToken;
  final Maker maker;
}

/// Mock implementation — returns canned responses with a small artificial
/// delay so loading states show. Mirrors the web's MSW pattern.
class MockAuthRepository implements AuthRepository {
  const MockAuthRepository();

  @override
  Future<OtpRequest> requestOtp(String phone) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!RegExp(r'^\d{10}$').hasMatch(phone)) {
      throw const AuthException('Please enter a valid 10-digit phone number');
    }
    return OtpRequest(
      requestId: 'req-${DateTime.now().millisecondsSinceEpoch}',
      expiresInSec: 60,
    );
  }

  @override
  Future<VerifiedSession> verifyOtp({required String requestId, required String code}) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (code != '123456') {
      throw const AuthException('Invalid code. Try 123456 for the prototype.');
    }
    return const VerifiedSession(
      accessToken: 'mock-access-token',
      refreshToken: 'mock-refresh-token',
      maker: mockMaker,
    );
  }

  @override
  Future<Maker> fetchMe() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return mockMaker;
  }
}

/// Real implementation — placeholder until the Spring Boot backend exists.
/// Will use the dio provider and hit `/api/v1/auth/*` endpoints.
class ApiAuthRepository implements AuthRepository {
  const ApiAuthRepository();

  @override
  Future<OtpRequest> requestOtp(String phone) =>
      throw UnimplementedError('Real API not wired yet — flip USE_MOCKS to false once backend is live.');

  @override
  Future<VerifiedSession> verifyOtp({required String requestId, required String code}) =>
      throw UnimplementedError('Real API not wired yet.');

  @override
  Future<Maker> fetchMe() => throw UnimplementedError('Real API not wired yet.');
}

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;
  @override
  String toString() => 'AuthException: $message';
}

/// Riverpod provider — branches on Env.useMocks at the moment of read.
/// Components consume only the abstract interface, so swapping in tests
/// (or when the real API lands) is a one-line override.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return Env.useMocks ? const MockAuthRepository() : const ApiAuthRepository();
});
