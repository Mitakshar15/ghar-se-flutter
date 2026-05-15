/// HttpResponse — what every adapter returns. JSON body decoded into a
/// `Map<String, dynamic>` or `List<dynamic>` (caller picks via the
/// generic). Status code preserved so adapters can throw typed
/// AppFailures based on it.
class HttpResponse<T> {
  const HttpResponse({
    required this.statusCode,
    required this.body,
  });

  final int statusCode;
  final T body;
}

/// HttpClient — minimal surface our repositories need.
///
/// Pure interface. The Dio implementation lives in
/// `data/adapters/dio_http_client.dart`. Swap to `chopper`, `http`, or
/// retrofit by writing a new adapter; repositories are untouched.
abstract interface class HttpClient {
  Future<HttpResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  });

  Future<HttpResponse<T>> post<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  });

  Future<HttpResponse<T>> put<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  });

  Future<HttpResponse<T>> delete<T>(
    String path, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  });
}
