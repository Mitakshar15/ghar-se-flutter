/// LogLevel — how serious a log line is.
enum LogLevel { trace, debug, info, warn, error }

/// Logger — single sink for structured logs across the app.
///
/// Adapters live in `data/adapters/`:
///   - `DebugLogger` for dev (prints with timestamps + levels)
///   - `NoopLogger` for tests and release builds where we don't want
///     console noise
///   - `SentryLogger` once crash reporting is wired
///
/// Avoid `print` / `debugPrint` directly anywhere in the app.
abstract interface class Logger {
  void log(LogLevel level, String message, {Object? error, StackTrace? stackTrace});

  void trace(String message) => log(LogLevel.trace, message);
  void debug(String message) => log(LogLevel.debug, message);
  void info(String message) => log(LogLevel.info, message);
  void warn(String message, {Object? error, StackTrace? stackTrace}) =>
      log(LogLevel.warn, message, error: error, stackTrace: stackTrace);
  void error(String message, {Object? error, StackTrace? stackTrace}) =>
      log(LogLevel.error, message, error: error, stackTrace: stackTrace);
}
