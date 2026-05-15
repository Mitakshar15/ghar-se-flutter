import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/data/secure_storage.dart';

/// Singleton-ish Dio instance with the auth interceptor wired up. Created
/// via Riverpod so swapping it out in tests is one override.
///
/// Mirrors the web's `lib/api/client.ts` discipline:
///   - Centralised auth header (token getter, no localStorage equivalent)
///   - Timeouts (15s read, 10s connect)
///   - JSON throughout
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      headers: const <String, String>{
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Attach bearer token if available. Token lives in secure storage
        // (Android Keystore / iOS Keychain) — never SharedPreferences.
        final storage = ref.read(secureStorageProvider);
        final token = await storage.read(SecureKeys.accessToken);
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) {
        // TODO(refresh): wire up refresh-cookie based token rotation when
        // the backend lands. For now, surface the error to the caller.
        handler.next(error);
      },
    ),
  );

  return dio;
});

/// Structured error type so repositories return useful failures.
class ApiException implements Exception {
  ApiException(this.message, {this.statusCode, this.body});

  final String message;
  final int? statusCode;
  final Object? body;

  @override
  String toString() => 'ApiException(${statusCode ?? '-'}): $message';
}
