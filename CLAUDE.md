# Ghar Se Mobile — Project Context for Claude

> Read this file end-to-end before touching code. It encodes the working
> agreement, conventions, and architectural choices for the Flutter app.
> Skipping it means re-litigating settled decisions.
>
> When you need the deeper "why" behind the ports/adapters pattern or the
> dependency-swap matrix, read `docs/ARCHITECTURE.md` next.

This file is scoped to **`gharse_mobile/`** only. The sibling
`../gharse-web/CLAUDE.md` covers the React web app — many decisions here
mirror those.

## What this project is

**`gharse_mobile/`** is the production Flutter app for **Ghar Se** — the
buyer + maker mobile experience for the hyperlocal home-cook marketplace
launching in **Sirsi, Karnataka**.

Two modes, one codebase, mode-switched from the Account tab:

1. **Buyer mode** (default after sign-in) — Home, Search, Cart, Orders,
   Account; deep destinations for Maker / Item / Hamper / Festival /
   Plus / Checkout / Order Success / Order Tracking / Addresses.
2. **Maker mode** — Dashboard, Orders queue, Menu editor, Capacity
   calendar, More (Earnings, Reviews, Maker profile, Help, Sign out).

The reference design is `../gharse_mobile.html` (rendered prototype).
When in doubt, render it and match.

## Aim & theme

- **Audience reality:** tier-2/3 Indian users, often on cheap Android
  (₹10–15K phones), often with Kannada as the comfort language. Older
  users, bigger thumbs, weak data networks. Suspicious of online
  payments. WhatsApp-fluent.
- **Performance budget:** APK ≤ 30 MB after split-per-abi. Min Android
  API 24 (Google Maps requires it), iOS 14+. Cold-start < 2s on a
  mid-tier Android.
- **Tone:** Swiggy/Zomato density with cultural warmth. Real Sirsi
  neighbourhoods (Hosakeri, Marikamba Nagar), real Havyaka dishes
  (karanji, holige, kayi modaka). Hindi `घर से` and Kannada `ಮನೆಯಿಂದ`
  used ornamentally, never as primary copy.
- **Trust system:** "Sirsi Suraksha" = KYC + escrow + hygiene grade +
  24h refund + tamper-evident packaging. Surface trust signals
  everywhere.

## Locked decisions

Settled. Don't reopen without an explicit ask.

- **SDK:** Flutter stable channel. Material 3 throughout. Impeller on
  Android. `minSdk 24`, Java/Kotlin target 17.
- **State:** `flutter_riverpod` (v3+). No BLoC, no Provider 6 directly,
  no Redux.
- **Routing:** `go_router` with two parallel `StatefulShellRoute`s —
  one for the buyer bottom-nav shell, one for the maker bottom-nav
  shell. Route constants in `lib/config/routes.dart` — never inline
  path strings. **Back button must use `context.canPop() ? context.pop()
  : context.go(<fallback>)`** to survive `context.go` flows that clear
  the stack.
- **Architecture:** ports + adapters. Domain code never imports a
  third-party SDK. See `docs/ARCHITECTURE.md` for the swap-ability
  matrix and patterns.
- **Models:** `@freezed` on every domain class. Generated `.freezed.dart`
  / `.g.dart` are committed (Flutter convention).
- **Errors:** sealed `AppFailure` (`domain/failure.dart`) with
  `Network`/`Auth`/`NotFound`/`Validation`/`Permission`/`Unknown`
  variants. Adapters map their native errors to this; repositories
  throw it; UI catches `on AppFailure`.
- **HTTP:** `HttpClient` port → `DioHttpClient` adapter. Auth interceptor,
  retry with exponential backoff on transient 5xx/network, slow-request
  log (>800ms), central status→AppFailure mapping. Never import `Dio`
  directly outside the adapter.
- **Maps:** `google_maps_flutter` for tiles, behind the `GsMapPreview`
  widget. `LatLng` is our own pure-Dart type in `domain/geo/lat_lng.dart`;
  convert to `gmaps.LatLng` only at the widget edge via
  `widgets/map/lat_lng_x.dart`.
- **Geocoding:** `Geocoder` port; `GoogleGeocoder` when key configured,
  `NominatimGeocoder` (OSM, no key) as fallback.
- **Mock toggle:** `Env.useMocks` reads the `USE_MOCKS` `--dart-define`
  (default true). Repository providers branch on it. Same pattern as
  the web's `VITE_USE_MOCKS`.
- **Auth/session:** access token in the `KeyStore` port (default
  adapter = `flutter_secure_storage`). **Never** SharedPreferences for
  tokens. Cold-launch tries `fetchMe()`; if it succeeds the user skips
  OTP. If it fails, tokens get wiped and the user goes to `/login`.
- **Secrets:** `.env` (gitignored) + `flutter_dotenv` at startup.
  `Env.googleMapsApiKey` reads `--dart-define` → `.env` → hardcoded
  fallback. The native Maps SDK key lives separately in
  `android/local.properties` (also gitignored), surfaced via the
  `${MAPS_API_KEY}` manifest placeholder. The hardcoded fallback in
  `env.dart` is **intentional** during prototype phase — restrict the
  key by Android package + SHA-1 in Google Cloud Console.
- **i18n:** `flutter_localizations` + ARB files (`lib/l10n/app_*.arb`)
  generated into `AppLocalizations` via `flutter gen-l10n`. Ship en +
  kn + hi. English authored; Kannada/Hindi filled in incrementally.
  Strings tied to business terms (commission %, payout window) come
  from `content/business/terms.dart` helpers, not ARB.
- **Lints:** `very_good_analysis` + a small override file
  (`analysis_options.yaml`). `flutter analyze` MUST be clean before
  commit.
- **Tests:** `flutter_test` (unit + widget), `mocktail` for mocking.
  `flutter test` MUST pass before commit.
- **Persistence:** `shared_preferences` for non-secret prefs, the
  `KeyStore` port for tokens. Nothing else.
- **Images:** `cached_network_image`. Disk cache survives reboots —
  important on patchy networks.
- **CI:** `.github/workflows/mobile-ci.yml` runs `flutter analyze` +
  `flutter test` on PRs touching `gharse_mobile/**`. Auto-runs
  `build_runner` + `gen-l10n` before checks.

## Project structure

```
gharse_mobile/
├── lib/
│   ├── main.dart                       # ensureInitialized + dotenv.load + ProviderScope + GharSeApp
│   ├── app.dart                        # MaterialApp.router + router + l10n + OfflineBanner wrap
│   ├── config/
│   │   ├── env.dart                    # Env — dart-define → .env → fallback
│   │   ├── router_refresh.dart         # AuthRouterRefresh — bridges Riverpod to go_router refresh
│   │   ├── routes.dart                 # GsRoutes — every route path lives here
│   │   ├── theme.dart                  # ThemeData from design tokens
│   │   └── tokens.dart                 # GsColors / GsType / GsRadius / GsSpacing
│   ├── content/                        # editorial / static content
│   │   ├── business/terms.dart         # BusinessTerms — commission %, deposit, plus price
│   │   └── primitives/                 # LocalizedString, DateWindow, pickActive
│   ├── domain/                         # PURE DART — no Flutter, no third-party SDKs
│   │   ├── *.dart                      # every domain class is @freezed
│   │   ├── failure.dart                # sealed AppFailure hierarchy
│   │   ├── geo/lat_lng.dart            # our own LatLng (not google_maps_flutter's)
│   │   ├── home_pill_address.dart      # value type used by HomeFeed
│   │   └── ports/                      # abstract interfaces (Geocoder, HttpClient, KeyStore, …)
│   ├── data/
│   │   ├── api/
│   │   │   ├── api_client.dart         # legacy dioProvider — being retired in favour of httpClientProvider
│   │   │   └── endpoints.dart          # ApiPaths — /api/v1/* mirrors gharse-web
│   │   ├── adapters/                   # concrete impls of every port. Third-party SDKs live here only.
│   │   ├── providers/infrastructure.dart  # single Riverpod wiring point for every port
│   │   ├── mock/fixtures.dart          # canonical mock data (Sushma, Lakshmi, etc.)
│   │   ├── repositories/               # XxxRepository abstract + Mock/Api impls + provider
│   │   └── secure_storage.dart         # legacy shim re-exporting keyStoreProvider
│   ├── features/                       # vertical slices
│   │   ├── account/, addresses/, app_mode/, auth/, cart/, checkout/
│   │   ├── home/, item/, maker/, maker_calendar/, maker_dashboard/
│   │   ├── maker_earnings/, maker_menu/, maker_more/, maker_orders/
│   │   ├── maker_profile/, orders/, plus/, search/
│   ├── widgets/                        # shared UI primitives
│   │   ├── branding/                   # GsAppIcon, GsWordmark
│   │   ├── decoration/                 # DotPattern
│   │   ├── feedback/                   # ComingSoonScreen, OfflineBanner, Skeleton
│   │   ├── layout/                     # AppShell (buyer), MakerShell
│   │   └── map/                        # GsMapPreview + LatLng conversion shims
│   ├── services/                       # high-level orchestrators
│   │   └── location_service.dart       # thin wrapper over Geocoder + LocationProbe ports
│   ├── l10n/                           # ARB files + generated AppLocalizations
│   └── utils/                          # format.dart
├── test/
│   ├── content/                        # business terms + temporal helper tests
│   └── widget_test.dart                # splash smoke test
├── android/                            # platform shell
│   ├── app/build.gradle.kts            # reads maps.api.key from local.properties → manifest placeholder
│   └── local.properties                # gitignored. Holds maps.api.key=...
├── ios/                                # default Flutter scaffolding (key wiring not yet done)
├── .env                                # gitignored. Holds GOOGLE_MAPS_API_KEY, SENTRY_DSN
├── .env.example                        # committed template
├── pubspec.yaml                        # deps grouped by purpose, not alphabetically
├── analysis_options.yaml               # very_good_analysis + small overrides
├── l10n.yaml                           # ARB → AppLocalizations config
├── CLAUDE.md                           # this file
├── docs/
│   └── ARCHITECTURE.md                 # ports/adapters deep dive + swap matrix
└── README.md
```

## Rules

### Architecture

- **Ports + adapters.** Domain code talks to interfaces in
  `domain/ports/`. Concrete implementations live in `data/adapters/`.
  Riverpod providers in `data/providers/infrastructure.dart` register
  the port type, not the adapter class. **`domain/` must not import
  Flutter or any third-party SDK** (other than `package:meta` for
  `@immutable`).
- **One file per third-party SDK.** Each external dep — Google Maps,
  Dio, geolocator, flutter_secure_storage, connectivity_plus — has
  exactly one adapter file that knows about it. Swapping the dep =
  rewriting that one file.
- **Vertical slices.** New features go in `lib/features/<feature>/`.
  Shared widgets in `lib/widgets/`. No giant `pages/` or `screens/`
  bag.
- **Centralise paths.** Route strings in `lib/config/routes.dart`. API
  paths in `lib/data/api/endpoints.dart`. **Never** inline `/api/v1/...`
  or `/sign-in` in feature code.
- **Centralise tokens.** Colours / type / spacing / radii in
  `lib/config/tokens.dart`. Components reference `GsColors.green`,
  never a hex.
- **Two-layer data contract.** Operational data flows through
  repositories (mock vs api, swapped by `Env.useMocks`). Editorial /
  marketing content lives in `lib/content/*`. Business terms live in
  `lib/content/business/terms.dart`.
- **No circular feature imports.** Features may import `widgets/`,
  `config/`, `content/`, `domain/`, `data/`, `services/`, `utils/`.
  Features must not import from each other. If two features need to
  share, lift it.

### Working with `@freezed`

- Every domain class is `@freezed` with named-arg constructors.
- For classes with custom getters/methods, add a `const X._();` private
  constructor AFTER the factory: required for instance methods to
  attach to generated code.
- Use `@Default(...)` for optional fields. Leave nullable fields with
  `?` and no default.
- `fromJson` factory if the class crosses the network. `toJson` is
  generated automatically.
- After editing a `@freezed` class, run
  `dart run build_runner build` (or keep `--watch` running) to refresh
  generated files. CI runs build_runner too.

### Working with `AppFailure`

- Repositories should throw `AppFailure` subtypes, not raw exceptions.
- Adapters map third-party errors → `AppFailure`. Example: `DioHttpClient`
  maps `DioException` to `NetworkFailure` / `AuthFailure` / etc.
- UI catches `on AppFailure catch (f)` and `switch`es on the kind. The
  base type implements `Exception`, so legacy `try { ... } on Object catch (e)`
  blocks keep working — tighten them as you touch each screen.

### Dart / Flutter

- **`flutter analyze` MUST be clean before commit.** No info, warnings,
  or errors.
- **`flutter test` MUST pass before commit.**
- **`package:gharse_mobile/...` imports**, never relative `../../`.
  `dart fix --apply` fixes this for free.
- **No `print()`** — use the `Logger` port (`loggerProvider`) or
  `debugPrint` for one-offs.
- **No `late` unless you can justify it.** Prefer nullable +
  null-coalescing.
- **Single-purpose widgets.** A widget file exports one public widget;
  private helpers are file-local.
- **`const` aggressively.** Every constructor that can be `const`
  should be.
- **No global state.** Everything goes through Riverpod providers.

### State & data

- **Server state:** `AsyncNotifier` / `FutureProvider` calling
  repositories. Use `ref.invalidate(provider)` to re-fetch.
- **Auth/session:** Riverpod `AsyncNotifier<AuthState>` in
  `features/auth/auth_controller.dart`. Reads the token via the
  `KeyStore` port. Session persists across cold starts — token survives
  unless `fetchMe()` fails.
- **App mode:** `Notifier<AppMode>` in
  `features/app_mode/app_mode_controller.dart`. Always starts in buyer
  mode on cold launch.
- **Selected address:** `selectedAddressIdProvider` +
  `currentAddressProvider` in `data/repositories/address_repository.dart`.
- **Local UI state:** `StatefulWidget` or scoped Riverpod `Notifier`.
  Reach for Riverpod only when state crosses widgets.
- **Toasts / snackbars:** `ScaffoldMessenger.of(context)` for now.
  A Riverpod-backed `ToastController` will land later.

### Security (non-negotiable)

- **Tokens never touch `SharedPreferences`.** They live in the
  `KeyStore` port — adapter is `flutter_secure_storage` (Android
  Keystore / iOS Keychain).
- **Buyer phone numbers are never exposed to makers** and vice versa.
  Same rule as the web maker portal. In-app chat is the channel;
  **Call buttons are forbidden**. `MakerCard` / `MakerProfile`
  deliberately omit PII; `MakerOrder` carries only buyer display name
  + initials, never phone.
- **No real secrets in `--dart-define`.** Anything `--dart-define`'d
  ships in the APK and can be reverse-engineered. API base URL is
  fine; signing secrets aren't. The Google Maps key is restricted by
  package + SHA-1 server-side, so it's safe to bake in.
- **Validate at API boundaries.** Adapters parse JSON via
  freezed-generated factories — if the contract drifts, parsing throws
  here, not in the UI.
- **No `dangerouslySetInnerHTML` equivalent.** Don't use `RichText` to
  render untrusted markup; pass plain text.

### Tier-3 audience defaults

These are NOT optional — they're the product:

- **Tap targets ≥ 48px** (Material default). Primary CTAs **≥ 56px**
  via `GsSpacing.primaryTap`.
- **Type scale +1 step.** Body 15px (not 14px). Captions 11px (not
  10px). See `GsType`.
- **Skeleton over spinner.** `widgets/feedback/skeleton.dart`
  (`Skeleton`, `SkeletonCard`). Replace `CircularProgressIndicator` as
  you touch screens.
- **Offline banner** is global via `OfflineBanner.wrap` in
  `MaterialApp.builder`. Connectivity comes from the `Connectivity`
  port (`connectivity_plus` adapter).
- **Kannada toggle from Settings**, schema-ready from day one.
- **Audio chip (`🔊`) on every primary screen** via `flutter_tts`
  (port pending).
- **`cached_network_image` everywhere** — never raw `Image.network`.
- **WhatsApp share intents** on order receipt, profile, payout. Use
  `share_plus`.

### i18n

- Authoring language is English. All ARB keys carry an English value.
- Kannada / Hindi filled in incrementally. Missing translations fall
  back to English; the UI never blanks.
- Strings tied to **business terms** (commission %, payout window)
  come from `content/business/terms.dart` helpers, **not** ARB.

## Build & dev commands

```bash
# Install deps
flutter pub get

# Run on a connected device or emulator (mocks on, no backend needed)
flutter run --dart-define=USE_MOCKS=true

# Run against the real backend
flutter run --dart-define=USE_MOCKS=false \
            --dart-define=API_BASE_URL=https://api.gharse.com

# Lint
flutter analyze

# Test (unit + widget)
flutter test

# Codegen (after editing @freezed / @JsonSerializable annotated files).
# Run once or keep --watch running while editing.
dart run build_runner build
dart run build_runner watch

# ARB → AppLocalizations
flutter gen-l10n

# Release APK (split-per-abi keeps download size small for tier-3)
flutter build apk --release --split-per-abi \
  --dart-define=USE_MOCKS=false \
  --dart-define=API_BASE_URL=https://api.gharse.com
```

### First-time setup on a fresh clone

1. `flutter pub get`
2. Copy `.env.example` → `.env` and fill in the Google Maps key
3. Copy `android/local.properties` template (auto-created on first
   `flutter pub get`) and add `maps.api.key=...`
4. `dart run build_runner build` to generate freezed files (also done
   by CI; missing files mean a fresh clone won't compile until this
   runs)
5. `flutter gen-l10n` to generate `AppLocalizations`
6. `flutter run --dart-define=USE_MOCKS=true`

## Adding things — recipes

### A new screen
1. New folder in `lib/features/<name>/`.
2. Route constant in `lib/config/routes.dart`.
3. New `GoRoute` under the right shell branch (or top-level if it
   covers the bottom nav) in `lib/app.dart`.
4. Back button uses the `canPop()` fallback pattern.

### A new repository
1. Interface in `lib/data/repositories/xxx_repository.dart`.
2. `MockXxxRepository` + `ApiXxxRepository` impls in the same file.
3. Provider that branches on `Env.useMocks`.
4. `FutureProvider` (or `family`) for the UI to watch.
5. Throw `AppFailure` subtypes (not raw exceptions).

### A new third-party dep
1. Define a `Port` in `domain/ports/` (no Flutter / no SDK imports).
2. Write a `XxxAdapter` in `data/adapters/` that implements the port.
3. Register the port in `data/providers/infrastructure.dart`.
4. The rest of the app uses the port — the dep stays invisible.

### A new ARB string
1. Add the key to `lib/l10n/app_en.arb` (+ `app_kn.arb` / `app_hi.arb`
   if you have the translation).
2. `flutter gen-l10n`.
3. Use via `AppLocalizations.of(context).yourKey`.

## When the founder says X, do Y

| Founder says | What it usually means |
|---|---|
| "Add a screen" | New folder + route constant + route registration. Don't shove into an existing file. |
| "Change copy" | Edit `lib/content/<area>/<file>.dart` or the relevant ARB key. Don't grep through widgets. |
| "Wire up real API" | Flip `USE_MOCKS=false`. Implement the `ApiXxxRepository` for the relevant slice. Other slices keep using mocks. |
| "Add a dependency / library X" | Port + adapter pattern. **Don't** import the dep directly in a feature/screen. |
| "Make it work on Sushma aunty's phone" | Tier-3 audit. Bigger tap targets, skeleton states, audio assist, WhatsApp share. |
| "Match the web" | Mirror `../gharse-web/CLAUDE.md`. Same brand tokens, business terms, `/api/v1/*` paths. |
| "Refine X" | Spacing, hierarchy, polish. NOT a redesign. |
| "Back button broken" | Almost always: a screen was reached via `context.go`. Add `canPop()` fallback. |
| "That's not what I wanted" | Re-read the instruction literally. Redo with less interpretation. |

## Things explicitly NOT in scope

- Real push notifications (FCM). Phase 7+, after real backend.
- Real payment SDK (Razorpay/PhonePe). Stubbed at checkout for now.
- Offline-first sync. We rely on online-with-graceful-degradation.
- iOS notarisation / App Store assets. Release engineering, later.
- Native platform channels (Swift/Kotlin code). Vanilla Flutter only.
- A separate "maker app". Buyer + maker share this codebase,
  mode-switched.
- Crash reporting / analytics SDKs **wired**. Ports + no-op adapters
  exist; Sentry/Mixpanel adapters land later.

## Iteration playbook

1. **Read this file.** Then `docs/ARCHITECTURE.md` if your task touches
   ports/adapters. Then the file you're about to change. Then change
   it.
2. **Stay in your slice.** Touching the home tab? Don't also "improve"
   the maker dashboard.
3. **Match the locked decisions.** No new colour, no new font, no new
   state library, no new SDK — unless explicitly opened.
4. **Validate at API boundaries.** Add the freezed model + JSON
   factory; never push `Map<String, dynamic>` into the UI.
5. **Run `flutter analyze` + `flutter test`** before reporting done.
   Both must be clean.
6. **If you added/changed a `@freezed` class**, run `dart run
   build_runner build` and verify the `.freezed.dart` / `.g.dart`
   regenerated.
7. **Mirror the web where applicable.** Brand tokens, business terms,
   API contract — these are shared.

## Reference: real entities used in mock data

Keep consistent with `../gharse-web/src/mocks/fixtures.ts` and
`../CLAUDE.md`:

- **Primary maker:** Sushma Bhat · "Sushma's Kitchen" · Hosakeri,
  Sirsi · 8 years · FSSAI 12345600002345 · hygiene grade A+ ·
  Canara Bank ••• 4521
- **Other makers:** Lakshmi Hegde (pickles), Vidya Joshi (ghee),
  Anita Naik (snacks)
- **Customers:** Pradeep K., Anjali R., Suresh M., Lakshmi B.,
  Mitakshar, Vidya J., Anita N., Ramesh H., Geetha S., Vinay G.
- **Sirsi neighbourhoods:** Hosakeri, Marikamba Nagar, Bisalakoppa,
  Banavasi Road
- **Phase 2 cities:** Kumta, Honnavar, Yellapur, Karwar, Dandeli
- **Dishes:** Karanji (₹35/piece, 4d lead), Holige (₹40/piece, 3d
  lead), Chakli (₹450/kg, 3d lead), Kayi Modaka (₹45/piece, 5d lead),
  Mysore Pak (₹380/250g)
- **Festivals:** Ganesh Chaturthi (Sept 6), Krishna Janmashtami,
  Diwali, Ugadi
- **Trust brand:** "Sirsi Suraksha"
- **Subscription:** "Ghar Se Plus" — ₹199/yr

## Closing note

This is a real product. Sushma aunty will use this app to make her
family's income. The buyer her son orders for will use it to feed his
Ganesh Chaturthi guests. The bar is: would they both trust this enough
to put rupees through it? If a change makes the answer more "yes",
ship it. If it makes the app feel more like a Bay Area SaaS, push back.
