import 'package:flutter/foundation.dart';
import 'package:gharse_mobile/domain/ports/logger.dart';

/// ConsoleLogger — `debugPrint`-backed adapter for dev builds.
///
/// Release builds should swap in `NoopLogger` (no console noise) or
/// chain into Sentry once that lands.
class ConsoleLogger implements Logger {
  const ConsoleLogger({this.minLevel = LogLevel.debug});
  final LogLevel minLevel;

  @override
  void log(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (level.index < minLevel.index) return;
    final tag = switch (level) {
      LogLevel.trace => 'TRACE',
      LogLevel.debug => 'DEBUG',
      LogLevel.info => 'INFO ',
      LogLevel.warn => 'WARN ',
      LogLevel.error => 'ERROR',
    };
    debugPrint('[$tag] $message');
    if (error != null) debugPrint('  err: $error');
    if (stackTrace != null) debugPrintStack(stackTrace: stackTrace);
  }

  @override
  void trace(String message) => log(LogLevel.trace, message);
  @override
  void debug(String message) => log(LogLevel.debug, message);
  @override
  void info(String message) => log(LogLevel.info, message);
  @override
  void warn(String message, {Object? error, StackTrace? stackTrace}) =>
      log(LogLevel.warn, message, error: error, stackTrace: stackTrace);
  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) =>
      log(LogLevel.error, message, error: error, stackTrace: stackTrace);
}

/// No-op — for tests and release builds.
class NoopLogger implements Logger {
  const NoopLogger();
  @override
  void log(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {}
  @override
  void trace(String message) {}
  @override
  void debug(String message) {}
  @override
  void info(String message) {}
  @override
  void warn(String message, {Object? error, StackTrace? stackTrace}) {}
  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {}
}
