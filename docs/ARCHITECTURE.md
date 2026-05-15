# Architecture — Ports & Adapters

This doc explains the layering inside `gharse_mobile/lib/` and why it
exists. The short version is in CLAUDE.md; this is the deeper "why" you
should read once before touching the boundary between `domain/`,
`data/`, and `features/`.

## Why we built it this way

The single biggest concern with this codebase: **dependencies will
change**. We don't yet know which payment SDK we'll use in production.
The Spring Boot backend doesn't exist. Google Maps may get replaced
with MapMyIndia for cost or regional accuracy. Crash reporting is
unwired. Analytics will arrive later.

If those choices leak into widgets and repositories, swapping any one
of them later means touching dozens of files. Instead, **every
external dependency is wrapped behind a single interface** ("port")
that the rest of the app talks to. The wrapping happens in exactly one
file per dep ("adapter"). Swapping the dep is rewriting that one file.

This is the classic **hexagonal / ports-and-adapters** pattern, lightly
applied — we don't insist on use-case classes between repositories and
the UI; Riverpod controllers already act as orchestrators. But the
boundary between the inside (pure Dart) and the outside (Flutter +
SDKs) is strict.

## Layer map

```
┌────────────────────────────────────────────────────────┐
│  presentation / features  (lib/features/, lib/widgets/)│
│  Riverpod controllers, screens, navigation             │
└───────────────────────┬────────────────────────────────┘
                        │ depends on
                        ▼
┌────────────────────────────────────────────────────────┐
│  application                                            │
│  (lib/services/ — orchestrators that compose ports.    │
│   Today: LocationService. As needed.)                  │
└───────────────────────┬────────────────────────────────┘
                        │ depends on
                        ▼
┌────────────────────────────────────────────────────────┐
│  domain  (lib/domain/)         PURE DART · NO FLUTTER  │
│  — entities (Address, Order, Item …)                   │
│  — value types (LatLng, GeocodedAddress)               │
│  — sealed errors (AppFailure)                          │
│  — ports (Geocoder, HttpClient, KeyStore, Logger …)    │
└─────────▲──────────────────────────────────────────────┘
          │ implemented by
          │
┌─────────┴──────────────────────────────────────────────┐
│  data  (lib/data/)              CAN IMPORT THIRD-PARTY │
│  — adapters/    third-party SDKs live here, one file   │
│                 per dep. Each implements a port.       │
│  — repositories/ XxxRepository abstract + Mock/Api     │
│  — providers/infrastructure.dart  Riverpod wiring,     │
│                 typed as ports, not adapters.          │
│  — mock/fixtures.dart  canonical mock data             │
└────────────────────────────────────────────────────────┘
```

Rules:
- `domain/` imports nothing from `data/`, `features/`, `widgets/`, or
  any third-party SDK other than `package:meta`.
- `data/` imports `domain/` freely. Adapters import their SDK
  (`package:dio`, `package:google_maps_flutter`, etc.).
- `features/` and `widgets/` import `domain/`, `data/`, `services/`,
  `config/`, `content/`, `utils/`. **They do not import third-party
  SDKs directly** (except UI-only ones like `flutter_riverpod`,
  `go_router`).

## Ports inventory

Every port is in `lib/domain/ports/`. Each is an `abstract interface
class` with no Flutter / no SDK imports.

| Port | What it does | Default adapter |
|---|---|---|
| `Geocoder` | reverse/forward lat-lng ↔ address | `GoogleGeocoder` if key set, else `NominatimGeocoder` |
| `LocationProbe` | permission + current GPS | `GeolocatorLocationProbe` |
| `HttpClient` | get/post/put/delete with auth + retry | `DioHttpClient` |
| `KeyStore` | secure key/value (tokens, etc.) | `SecureStorageKeyStore` (+ `InMemoryKeyStore` for tests) |
| `Logger` | structured logs | `ConsoleLogger` (+ `NoopLogger`) |
| `CrashReporter` | exception capture + breadcrumbs | `NoopCrashReporter` (Sentry adapter pending) |
| `Analytics` | typed event sink | `NoopAnalytics` |
| `Connectivity` | online/offline stream | `ConnectivityPlusAdapter` |

## Adapter inventory

`lib/data/adapters/`. **One adapter per third-party SDK.** If you find
yourself reaching for `import 'package:foo/...'` outside this folder,
stop and write an adapter.

```
data/adapters/
├── connectivity_plus_adapter.dart  ← package:connectivity_plus
├── console_logger.dart             ← package:flutter/foundation (debugPrint)
├── dio_http_client.dart            ← package:dio
├── geolocator_location_probe.dart  ← package:geolocator
├── google_geocoder.dart            ← package:dio (HTTP to Google Maps Geocoding)
├── nominatim_geocoder.dart         ← package:dio (HTTP to OSM Nominatim)
├── noop_crash_reporter.dart        ← nothing (placeholder)
└── secure_storage_key_store.dart   ← package:flutter_secure_storage
```

## How wiring happens

`lib/data/providers/infrastructure.dart` is the single file that knows
which adapter implements which port. It's typed against the *port
interface*, never the adapter class:

```dart
final geocoderProvider = Provider<Geocoder>((ref) {
  return Env.hasGoogleGeocoding ? GoogleGeocoder() : NominatimGeocoder();
});

final keyStoreProvider = Provider<KeyStore>((ref) {
  return SecureStorageKeyStore();
});
```

Repositories and screens consume `ref.watch(geocoderProvider)` and get
back a `Geocoder` — not a `GoogleGeocoder`. Swapping = changing one
line in this file. Mocking in tests = `geocoderProvider.overrideWithValue(...)`.

## The swap-ability matrix

| Want to swap | Files to edit |
|---|---|
| Google Maps tiles → MapBox / Mapmyindia | `widgets/map/gs_map_preview.dart` + `widgets/map/lat_lng_x.dart` + `widgets/map/pick_on_map_screen.dart` |
| Dio → http / chopper / retrofit | New `XxxHttpClient` in `data/adapters/` + one line in `infrastructure.dart` |
| Geolocator → location plugin | New `LocationProbe` adapter + one line in `infrastructure.dart` |
| Google Geocoder → MapMyIndia | New `Geocoder` adapter + one line in `infrastructure.dart` |
| flutter_secure_storage → flutter_keychain | New `KeyStore` adapter + one line in `infrastructure.dart` |
| Wire Sentry | Implement `CrashReporter` + override the provider |
| Wire Mixpanel / Firebase Analytics | Implement `Analytics` + override the provider |
| connectivity_plus → internet_connection_checker | New `Connectivity` adapter + one line in `infrastructure.dart` |

**No changes in `domain/`, `features/`, or `widgets/` for any of
these.**

## How errors flow

```
DioException                              (third-party error)
   │  caught in DioHttpClient
   ▼
AppFailure (Network / Auth / NotFound …)   (domain sealed type)
   │  thrown out of repository
   ▼
on AppFailure catch (f)                    (UI handles)
   switch (f) { case NetworkFailure(): … }
```

Every adapter is responsible for catching its native exceptions
(`DioException`, `PlatformException`, `GeocoderException`, …) and
re-throwing as the right `AppFailure` subtype. The UI never sees the
underlying SDK's error class — that's the whole point.

`AppFailure` extends `Exception`, so legacy `try { … } on Object catch
(e) { … }` blocks keep working while we migrate. Tighten them to `on
AppFailure catch (f)` + `switch` as you touch each screen.

## How to add a new port

1. **Define the interface** in `lib/domain/ports/<name>.dart`. Pure
   Dart, no Flutter imports. Methods take and return domain types only
   — no SDK types in the signature.
2. **Write the default adapter** in `lib/data/adapters/<name>_<sdk>.dart`.
   This file imports the SDK and translates SDK types ↔ domain types.
   Catch native exceptions and re-throw as `AppFailure`.
3. **Register the provider** in
   `lib/data/providers/infrastructure.dart`. Type the provider as the
   port:
   ```dart
   final fooProvider = Provider<FooPort>((ref) => FooAdapter());
   ```
4. **Use the port from features** via `ref.watch(fooProvider)`. Never
   import the SDK from a feature file.

## Anti-patterns to avoid

- **Domain importing a third-party type.** If `Address` had a
  `package:google_maps_flutter` `LatLng` field, swapping maps would
  touch every callsite. Use the domain `LatLng` from
  `domain/geo/lat_lng.dart`.
- **Feature importing an adapter directly.** Screens consume
  providers, not concrete adapters. `import 'package:.../dio_http_client.dart'`
  in a feature is a smell.
- **Catching `DioException` in a feature.** That's an SDK type leaking
  upward. The adapter is responsible for mapping it to `AppFailure`.
- **Putting logic in adapters.** Adapters are translators only —
  port-call in, SDK-call out, error mapping. Business logic goes in
  repositories or use-case classes.
- **Two adapters for one port wired at once.** Only one is registered
  in `infrastructure.dart` at a time. Provider overrides for tests are
  fine; runtime conditional branching (`if Env.useGoogle then …`) is
  fine and already done for Geocoder.

## File-by-file: what gets typed against what

```
features/auth/auth_controller.dart
  ├── ref.read(authRepositoryProvider)     → AuthRepository (interface)
  └── ref.read(keyStoreProvider)           → KeyStore (port)

data/repositories/auth_repository.dart
  ├── implements: AuthRepository (interface)
  ├── MockAuthRepository    reads from data/mock/fixtures.dart
  └── ApiAuthRepository     calls ref.watch(httpClientProvider) → HttpClient (port)

data/adapters/dio_http_client.dart
  └── implements: HttpClient (port). Imports package:dio.
                  Maps DioException → AppFailure.

domain/ports/http_client.dart
  └── abstract interface class HttpClient (no imports beyond domain)
```

The arrow goes: domain ← data/repositories ← features. Never the
other direction.

## When to break the rules

You don't. If you're tempted, the answer is almost always "add a
port". The exceptions:

- **Flutter framework imports** (`flutter/material.dart`,
  `flutter_riverpod`, `go_router`) — these are the platform. Treat
  them like Dart core.
- **UI-only third-party deps** (`google_maps_flutter` *widget*,
  `cached_network_image`, `share_plus`) — these belong in
  `widgets/` directly, but try to keep them in a single widget per
  dep so the rest of the app calls our widget, not the dep's.
- **Tests** — Provider overrides + concrete fakes are fine and
  encouraged.

## Reading order for new contributors

1. `CLAUDE.md` (always)
2. This file (when touching boundaries)
3. `lib/data/providers/infrastructure.dart` (single source of wiring)
4. One adapter file to see the translation pattern
   (`google_geocoder.dart` is a good example)
5. One repository to see how repositories consume ports
   (`order_repository.dart`)
6. The feature you're actually working on

## Where this might evolve

- **Use-case classes** between repositories and controllers for the
  more orchestrated flows (place-order, sign-out-and-clear-caches).
  Add when a controller starts juggling 3+ repositories.
- **Result/Either** instead of throwing `AppFailure`. Keep watching
  whether the current "throw + sealed type" approach causes pain — if
  yes, `Result<T, AppFailure>` is a one-day migration.
- **Riverpod codegen** (`@riverpod`) for type-safer providers and to
  avoid the `AutoDisposeFutureProviderFamily` not-exported issue. Not
  urgent.
- **Architecture decision records** (`docs/adr/`) when we make
  irreversible choices. Not needed yet.
