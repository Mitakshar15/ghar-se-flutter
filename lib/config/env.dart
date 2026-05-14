/// Runtime configuration — read from `--dart-define` build flags.
///
///   flutter run --dart-define=USE_MOCKS=true
///   flutter build apk --dart-define=USE_MOCKS=false \
///                     --dart-define=API_BASE_URL=https://api.gharse.com
///
/// Mirrors the web's `src/config/env.ts`. Keep keys in sync where possible
/// so the Spring Boot backend's CORS config and API contracts can be the
/// same surface for both clients.
abstract final class Env {
  /// When true, repositories return mock fixtures with simulated latency.
  /// When false, they hit the real backend at [apiBaseUrl].
  /// Default true so a fresh `flutter run` works without backend.
  static const useMocks = bool.fromEnvironment('USE_MOCKS', defaultValue: true);

  /// Spring Boot backend base URL. Required when [useMocks] is false.
  static const apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  /// App branding.
  static const appName = String.fromEnvironment('APP_NAME', defaultValue: 'Ghar Se');
  static const defaultCity = String.fromEnvironment('DEFAULT_CITY', defaultValue: 'Sirsi');

  /// Feature flags.
  static const featureKannadaUi = bool.fromEnvironment('FEATURE_KANNADA_UI');
  static const featureVoiceAssist = bool.fromEnvironment('FEATURE_VOICE_ASSIST');

  /// Sentry DSN (empty = disabled). Wire in Phase 6+.
  static const sentryDsn = String.fromEnvironment('SENTRY_DSN');
}
