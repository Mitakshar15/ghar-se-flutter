import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Runtime configuration.
///
/// Layered sources, picked in this order at read time:
///   1. `--dart-define` build flags (compile-time, baked into APK)
///   2. `.env` file at the project root (gitignored, loaded via
///      `flutter_dotenv` in `main()`)
///   3. Hardcoded fallback (so dev runs work even without `.env`)
///
/// Mirrors the web's `src/config/env.ts`. Keep keys in sync so the
/// Spring Boot backend's CORS config and API contract can be the same
/// surface for both clients.
abstract final class Env {
  // ── Compile-time toggles ─────────────────────────────────────────────

  /// When true, repositories return mock fixtures with simulated latency.
  /// Default true so a fresh `flutter run` works without backend.
  static const useMocks =
      bool.fromEnvironment('USE_MOCKS', defaultValue: true);

  /// Spring Boot backend base URL. Required when [useMocks] is false.
  static const apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  /// App branding.
  static const appName =
      String.fromEnvironment('APP_NAME', defaultValue: 'Ghar Se');
  static const defaultCity =
      String.fromEnvironment('DEFAULT_CITY', defaultValue: 'Sirsi');

  /// Feature flags.
  static const featureKannadaUi = bool.fromEnvironment('FEATURE_KANNADA_UI');
  static const featureVoiceAssist =
      bool.fromEnvironment('FEATURE_VOICE_ASSIST');

  // ── Runtime secrets (.env-backed) ───────────────────────────────────

  /// Google Maps Geocoding API key. Used by the geocoding adapters.
  ///
  /// The *native* Maps SDK key (used by `google_maps_flutter` to render
  /// tiles) is wired separately via the Android manifest placeholder
  /// `${MAPS_API_KEY}` (sourced from `android/local.properties`).
  ///
  /// Read order: `--dart-define` → `.env` → hardcoded fallback.
  /// Empty result = adapters fall back to Nominatim/OSM.
  static String get googleMapsApiKey =>
      _read('GOOGLE_MAPS_API_KEY', fallback: _fallbackMapsKey);

  /// Hardcoded fallback so the prototype still works without a `.env`.
  /// Restrict the key in Google Cloud Console by package + SHA-1.
  static const _fallbackMapsKey = 'AIzaSyDbietGxNbR9coYqtaQDp50hPOSsR3ztIg';

  static bool get hasGoogleGeocoding => googleMapsApiKey.isNotEmpty;

  /// Sentry DSN — empty disables crash reporting.
  static String get sentryDsn => _read('SENTRY_DSN');

  // ── Plumbing ────────────────────────────────────────────────────────

  /// Reads a key from `--dart-define` first, then `.env`, then the
  /// supplied fallback. Returns empty string when nothing's set and no
  /// fallback is given.
  static String _read(String key, {String fallback = ''}) {
    final compileTime = String.fromEnvironment(key);
    if (compileTime.isNotEmpty) return compileTime;
    final envFile = dotenv.maybeGet(key) ?? '';
    if (envFile.isNotEmpty) return envFile;
    return fallback;
  }
}
