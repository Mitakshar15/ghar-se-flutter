/// AppFailure — single sealed type every repository throws on error.
///
/// Why sealed: callers can `on AppFailure catch (f)` and exhaustively
/// `switch (f)` over the variants without scattering one-off Exception
/// subclasses through the data layer.
///
/// Why implements Exception: existing `on Object catch (e)` and broad
/// try/catch sites keep compiling. We tighten them feature-by-feature
/// as we touch each screen.
sealed class AppFailure implements Exception {
  const AppFailure(this.message, {this.cause});

  final String message;

  /// Original error if this failure was mapped from a lower layer
  /// (DioException, PlatformException, etc.). Useful for logs.
  final Object? cause;

  /// Short tag for logs — `network`, `auth`, etc. Each subtype overrides.
  String get kind;

  @override
  String toString() => 'AppFailure.$kind: $message';
}

/// Network unreachable, timeout, DNS, TLS, or 5xx.
class NetworkFailure extends AppFailure {
  const NetworkFailure(super.message, {super.cause});
  @override
  String get kind => 'network';
}

/// 401/403 — token expired, missing, or insufficient.
class AuthFailure extends AppFailure {
  const AuthFailure(super.message, {super.cause});
  @override
  String get kind => 'auth';
}

/// 404 — the resource does not exist (or the caller can't see it).
class NotFoundFailure extends AppFailure {
  const NotFoundFailure(super.message, {super.cause});
  @override
  String get kind => 'not_found';
}

/// 400/422 — request was syntactically valid but semantically rejected.
/// `fields` carries per-field error keys when the server returns them
/// (e.g. {'pin': 'must be 6 digits'}).
class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message, {this.fields = const {}, super.cause});
  final Map<String, String> fields;
  @override
  String get kind => 'validation';
}

/// Permission denied — typically location/notification permission, or
/// the platform service is off (GPS disabled).
class PermissionFailure extends AppFailure {
  const PermissionFailure(super.message, {super.cause});
  @override
  String get kind => 'permission';
}

/// Anything we couldn't bucket. Bug or a brand-new error path.
class UnknownFailure extends AppFailure {
  const UnknownFailure(super.message, {super.cause});
  @override
  String get kind => 'unknown';
}
