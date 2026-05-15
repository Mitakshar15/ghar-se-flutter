import 'dart:async';

import 'package:dio/dio.dart';
import 'package:gharse_mobile/domain/failure.dart';
import 'package:gharse_mobile/domain/ports/http_client.dart';
import 'package:gharse_mobile/domain/ports/key_store.dart';
import 'package:gharse_mobile/domain/ports/logger.dart' as gs;

/// DioHttpClient — adapter that fulfils the `HttpClient` port using Dio.
///
/// Responsibilities concentrated here so screens stay clean:
///   - Bearer token attached from the KeyStore on every request
///   - Retry with exponential backoff on transient 5xx / network errors
///   - Slow-request logging (>800ms) in dev
///   - Central HTTP status → AppFailure mapping
///
/// Swap to chopper / retrofit / http_plus by writing a new HttpClient
/// adapter; repository code is untouched.
class DioHttpClient implements HttpClient {
  DioHttpClient({
    required String baseUrl,
    required KeyStore keyStore,
    required gs.Logger logger,
    Dio? dio,
    Duration connectTimeout = const Duration(seconds: 10),
    Duration receiveTimeout = const Duration(seconds: 15),
    int maxRetries = 2,
  })  : _logger = logger,
        _maxRetries = maxRetries,
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl,
                connectTimeout: connectTimeout,
                receiveTimeout: receiveTimeout,
                headers: const <String, String>{
                  'Accept': 'application/json',
                  'Content-Type': 'application/json',
                },
              ),
            ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await keyStore.read(SecureKeys.accessToken);
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.extra['_started'] = DateTime.now();
          handler.next(options);
        },
        onResponse: (response, handler) {
          final started =
              response.requestOptions.extra['_started'] as DateTime?;
          if (started != null) {
            final ms = DateTime.now().difference(started).inMilliseconds;
            if (ms > 800) {
              _logger.warn(
                'Slow request: ${response.requestOptions.method} '
                '${response.requestOptions.path} took ${ms}ms',
              );
            }
          }
          handler.next(response);
        },
      ),
    );
  }

  final Dio _dio;
  final gs.Logger _logger;
  final int _maxRetries;

  @override
  Future<HttpResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) =>
      _send<T>('GET', path, query: query, headers: headers);

  @override
  Future<HttpResponse<T>> post<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) =>
      _send<T>('POST', path, body: body, query: query, headers: headers);

  @override
  Future<HttpResponse<T>> put<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) =>
      _send<T>('PUT', path, body: body, query: query, headers: headers);

  @override
  Future<HttpResponse<T>> delete<T>(
    String path, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) =>
      _send<T>('DELETE', path, query: query, headers: headers);

  Future<HttpResponse<T>> _send<T>(
    String method,
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) async {
    var attempt = 0;
    while (true) {
      try {
        final res = await _dio.request<T>(
          path,
          data: body,
          queryParameters: query,
          options: Options(method: method, headers: headers),
        );
        return HttpResponse<T>(
          statusCode: res.statusCode ?? 0,
          body: res.data as T,
        );
      } on DioException catch (e) {
        if (_isTransient(e) && attempt < _maxRetries) {
          attempt += 1;
          await Future<void>.delayed(_backoff(attempt));
          continue;
        }
        throw _mapDio(e);
      }
    }
  }

  bool _isTransient(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionError) {
      return true;
    }
    final code = e.response?.statusCode ?? 0;
    return code >= 500 && code < 600;
  }

  Duration _backoff(int attempt) =>
      Duration(milliseconds: 250 * (1 << (attempt - 1)));

  AppFailure _mapDio(DioException e) {
    final code = e.response?.statusCode;
    final msg = e.message ?? e.type.name;
    switch (code) {
      case 400:
      case 422:
        return ValidationFailure(
          'Request rejected: $msg',
          cause: e,
          fields: _extractFieldErrors(e.response?.data),
        );
      case 401:
      case 403:
        return AuthFailure('Not authorised: $msg', cause: e);
      case 404:
        return NotFoundFailure('Not found: $msg', cause: e);
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionError) {
      return NetworkFailure('Network: $msg', cause: e);
    }
    return UnknownFailure('HTTP $code: $msg', cause: e);
  }

  Map<String, String> _extractFieldErrors(Object? body) {
    if (body is! Map<String, dynamic>) return const {};
    final raw = body['errors'];
    if (raw is! Map<String, dynamic>) return const {};
    return raw.map((k, v) => MapEntry(k, v?.toString() ?? ''));
  }
}
