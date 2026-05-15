/// CrashReporter — captures exceptions + non-fatals.
///
/// The default impl is a no-op (used in tests + when Env.sentryDsn is
/// empty). A `SentryCrashReporter` adapter lands once `sentry_flutter`
/// is added.
abstract interface class CrashReporter {
  Future<void> captureException(
    Object exception, {
    StackTrace? stackTrace,
    Map<String, Object?>? extra,
  });

  /// Tag the current session with user-level metadata. Buyer phone
  /// numbers and addresses MUST NEVER be set as user identifiers —
  /// only opaque server-issued ids.
  Future<void> setUser({String? id, String? username});

  /// Free-form breadcrumb. Use sparingly — Sentry/Crashlytics cap the
  /// breadcrumb buffer at ~100 entries.
  Future<void> addBreadcrumb(String message, {Map<String, Object?>? data});
}
