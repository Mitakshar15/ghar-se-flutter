import 'package:gharse_mobile/domain/ports/crash_reporter.dart';

/// NoopCrashReporter — default impl when no real reporter is wired.
///
/// Tests use this so we don't have to mock Sentry. A future
/// `SentryCrashReporter` adapter takes over when `Env.sentryDsn` is set.
class NoopCrashReporter implements CrashReporter {
  const NoopCrashReporter();

  @override
  Future<void> captureException(
    Object exception, {
    StackTrace? stackTrace,
    Map<String, Object?>? extra,
  }) async {}

  @override
  Future<void> setUser({String? id, String? username}) async {}

  @override
  Future<void> addBreadcrumb(
    String message, {
    Map<String, Object?>? data,
  }) async {}
}
