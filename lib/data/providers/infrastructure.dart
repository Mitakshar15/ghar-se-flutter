import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/env.dart';
import 'package:gharse_mobile/data/adapters/connectivity_plus_adapter.dart';
import 'package:gharse_mobile/data/adapters/console_logger.dart';
import 'package:gharse_mobile/data/adapters/dio_http_client.dart';
import 'package:gharse_mobile/data/adapters/geolocator_location_probe.dart';
import 'package:gharse_mobile/data/adapters/google_geocoder.dart';
import 'package:gharse_mobile/data/adapters/nominatim_geocoder.dart';
import 'package:gharse_mobile/data/adapters/noop_crash_reporter.dart';
import 'package:gharse_mobile/data/adapters/secure_storage_key_store.dart';
import 'package:gharse_mobile/domain/ports/analytics.dart';
import 'package:gharse_mobile/domain/ports/connectivity.dart';
import 'package:gharse_mobile/domain/ports/crash_reporter.dart';
import 'package:gharse_mobile/domain/ports/geocoder.dart';
import 'package:gharse_mobile/domain/ports/http_client.dart';
import 'package:gharse_mobile/domain/ports/key_store.dart';
import 'package:gharse_mobile/domain/ports/location_probe.dart';
import 'package:gharse_mobile/domain/ports/logger.dart';

/// Infrastructure providers — adapters for every cross-cutting port.
///
/// Each provider is typed as the *port interface*, not the adapter
/// class, so swapping providers in tests or for new SDKs is a single
/// `Provider.overrideWithValue` call.
///
/// Conventions:
///   - Providers return the abstract type.
///   - Adapters live in `data/adapters/`.
///   - Repositories depend on providers, not adapters.

// ── Geocoding ───────────────────────────────────────────────────────────

final geocoderProvider = Provider<Geocoder>((ref) {
  return Env.hasGoogleGeocoding ? GoogleGeocoder() : NominatimGeocoder();
});

// ── Location (GPS) ──────────────────────────────────────────────────────

final locationProbeProvider = Provider<LocationProbe>((ref) {
  return const GeolocatorLocationProbe();
});

// ── Secure key/value store ──────────────────────────────────────────────

final keyStoreProvider = Provider<KeyStore>((ref) {
  return SecureStorageKeyStore();
});

// ── Logger / crash reporter / analytics ─────────────────────────────────

final loggerProvider = Provider<Logger>((ref) {
  // Dev builds get the console logger; release builds and tests get the
  // no-op until Sentry/Crashlytics adapters are wired.
  return const ConsoleLogger();
});

final crashReporterProvider = Provider<CrashReporter>((ref) {
  return const NoopCrashReporter();
});

final analyticsProvider = Provider<Analytics>((ref) {
  return const NoopAnalytics();
});

// ── HTTP client ─────────────────────────────────────────────────────────

final httpClientProvider = Provider<HttpClient>((ref) {
  return DioHttpClient(
    baseUrl: Env.apiBaseUrl,
    keyStore: ref.watch(keyStoreProvider),
    logger: ref.watch(loggerProvider),
  );
});

// ── Connectivity ────────────────────────────────────────────────────────

final connectivityProvider = Provider<Connectivity>((ref) {
  return ConnectivityPlusAdapter();
});

/// Stream → `AsyncValue&lt;ConnectivityStatus&gt;` so widgets can `ref.watch`
/// the status directly without bringing StreamProvider boilerplate.
final connectivityStatusProvider =
    StreamProvider<ConnectivityStatus>((ref) async* {
  final probe = ref.watch(connectivityProvider);
  // Emit the current value first, then every change. Avoids the
  // "Loading…" flash when the screen first renders.
  yield await probe.current();
  yield* probe.changes();
});
