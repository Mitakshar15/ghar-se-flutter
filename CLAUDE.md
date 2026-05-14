# Ghar Se Mobile — Project Context for Claude

> Read this file end-to-end before touching code. It encodes the working agreement, conventions, and architectural choices for the Flutter app. Skipping this means re-litigating settled decisions.

This file is scoped to **`gharse_mobile/`** only. The parent directory's `../CLAUDE.md` is the prototype-era doc. The sibling `../gharse-web/CLAUDE.md` covers the React web app — many decisions here mirror those.

## What this project is

**`gharse_mobile/`** is the production Flutter app for **Ghar Se** — the buyer + maker mobile experience for the hyperlocal home-cook marketplace launching in **Sirsi, Karnataka**.

The app serves **two modes in one codebase**:

1. **Buyer mode** (default after sign-in) — Home, browse, festivals, hampers, cart, checkout, orders, account.
2. **Maker mode** (toggled from Account) — dashboard, orders queue, menu editor, capacity calendar, earnings.

The reference design lives in `../gharse_mobile.html` (rendered prototype). When in doubt, render it and match.

## Aim & theme

- **Audience reality:** tier-2/3 Indian users, often on cheap Android (₹10–15K phones), often with Kannada as the comfort language. Older users, bigger thumbs, weak data networks. Suspicious of online payments. WhatsApp-fluent.
- **Performance budget:** APK ≤ 30 MB after split-per-abi. Min Android API 24, iOS 14+. Cold-start < 2s on a mid-tier Android.
- **Tone:** Swiggy/Zomato density with cultural warmth. Real Sirsi neighbourhoods (Hosakeri, Marikamba Nagar), real Havyaka dishes (karanji, holige, kayi modaka). Hindi `घर से` and Kannada `ಮನೆಯಿಂದ` used ornamentally, never as primary copy.
- **Trust system:** "Sirsi Suraksha" = KYC + escrow + hygiene grade + 24h refund + tamper-evident packaging. Surface trust signals everywhere.

## Locked decisions

Settled. Don't reopen without an explicit ask.

- **SDK:** Flutter stable channel (currently 3.41.x, Dart 3.11+). Material 3 throughout. Impeller on Android.
- **State:** `flutter_riverpod` (v3+). No BLoC, no Provider 6 directly, no Redux.
- **Routing:** `go_router` with `StatefulShellRoute` for the bottom-nav buyer shell. Route constants in `lib/config/routes.dart` — never inline path strings.
- **HTTP:** `dio` with a single interceptor for auth (bearer token from `flutter_secure_storage`) + timeouts (10s connect, 15s read).
- **Models:** `freezed` + `json_serializable` via `build_runner`. Immutable, sealed where the type is a union (e.g. `OrderStatus`).
- **Mock toggle:** `Env.useMocks` reads the `USE_MOCKS` `--dart-define`. Repository providers branch on it: `MockOrdersRepository()` vs `ApiOrdersRepository(dio)`. Same pattern as the web's `VITE_USE_MOCKS`.
- **Auth/session:** access token in `flutter_secure_storage` (Android Keystore / iOS Keychain) — **never** SharedPreferences. Refresh via httpOnly cookie once the backend lands.
- **i18n:** `flutter_localizations` + ARB files. Ship en + kn + hi from day one (English authored; Kannada/Hindi filled in via the content layer's `LocalizedString` pattern + Flutter's intl pipeline). The Kannada-comfortable user is who we are building for.
- **Lints:** `very_good_analysis` + a small override file (`analysis_options.yaml`). `flutter analyze` MUST be clean before commit.
- **Tests:** `flutter_test` (unit + widget), `mocktail` for mocking. `flutter test` MUST pass before commit.
- **Persistence:** `shared_preferences` for non-secret prefs, `flutter_secure_storage` for tokens. Nothing else.
- **Images:** `cached_network_image`. Disk cache survives reboots — important on patchy networks.

## Project structure

```
gharse_mobile/
├── lib/
│   ├── main.dart                       # entry: portrait lock + ProviderScope + GharSeApp
│   ├── app.dart                        # MaterialApp.router + router config
│   ├── config/
│   │   ├── env.dart                    # build-flavour env (USE_MOCKS, API_BASE_URL, flags)
│   │   ├── theme.dart                  # ThemeData from design tokens
│   │   ├── tokens.dart                 # GsColors, GsType, GsRadius, GsSpacing
│   │   └── routes.dart                 # GsRoutes — single source of route paths
│   ├── content/                        # mirror of gharse-web/src/content/
│   │   ├── primitives/                 # LocalizedString, DateWindow, pickActive, daysUntil
│   │   ├── schema/                     # freezed types for content blocks
│   │   ├── home/, browse/, …           # per-section content modules
│   │   └── business/terms.dart         # BusinessTerms — single source for commission %,
│   │                                   # deposit, payout window, Plus price
│   ├── domain/                         # operational domain types (Order, Maker, Item)
│   ├── data/
│   │   ├── api/
│   │   │   ├── api_client.dart         # Dio + interceptor + dioProvider
│   │   │   ├── endpoints.dart          # ApiPaths — /api/v1/* mirrors gharse-web
│   │   │   └── errors.dart             # ApiException
│   │   ├── mock/                       # MockXxxRepository — fixtures with simulated lag
│   │   └── repositories/               # Real impls calling Dio
│   ├── features/                       # feature-first vertical slices
│   │   ├── auth/                       # splash_screen, onboarding, login, otp, location
│   │   ├── home/                       # buyer home tab
│   │   ├── browse/, category/, …
│   │   ├── maker_dashboard/, …
│   │   └── account/, addresses/, wallet/, plus/, help/
│   ├── widgets/                        # shared UI primitives
│   │   ├── ui/                         # GsButton, GsCard, GsPill, GsInput, GsStatTile
│   │   ├── layout/                     # AppShell (bottom-nav), ScreenHeader
│   │   └── feedback/                   # Snackbar, BottomSheet, Skeleton
│   ├── services/                       # tts, share, push (later phases)
│   ├── l10n/                           # app_en.arb, app_kn.arb, app_hi.arb
│   └── utils/                          # format.dart, result.dart
├── test/
│   ├── content/                        # tests for content selectors + business terms
│   ├── widget_test.dart                # smoke test
│   └── ...
├── android/, ios/                      # platform shells (default Flutter scaffolding)
├── pubspec.yaml                        # deps grouped by purpose, not alphabetically
├── analysis_options.yaml               # strict lints via very_good_analysis
├── CLAUDE.md                           # this file
└── README.md                           # quick-start commands
```

## Rules

### Architecture

- **Vertical slices.** New features go in `lib/features/<feature>/`. Shared widgets live in `lib/widgets/`. No giant `pages/` or `screens/` bag.
- **Centralise paths.** Route strings in `lib/config/routes.dart`. API paths in `lib/data/api/endpoints.dart`. **Never** inline `/api/v1/...` or `/sign-in` in feature code.
- **Centralise tokens.** Colours, type, spacing, radii in `lib/config/tokens.dart`. Components reference `GsColors.green`, never a hex.
- **Two-layer data contract.** Operational data flows through repositories (mock vs api impl, swappable via Riverpod). Editorial/marketing content lives in `lib/content/*`. Business terms live in `lib/content/business/terms.dart`.
- **No circular feature imports.** Features may import `widgets/`, `config/`, `content/`, `domain/`, `data/`, `services/`, `utils/`. Features must not import from each other. If two features need to share, lift it.

### Dart / Flutter

- **`flutter analyze` MUST be clean before commit.** No info, no warnings, no errors.
- **`flutter test` MUST pass before commit.**
- **`package:gharse_mobile/...` imports**, never relative `../../`. Run `dart fix --apply` to fix this for free.
- **No `print()`** — use `debugPrint` or `developer.log`. The lint enforces this.
- **Immutable models** via `freezed`. Generated `.freezed.dart` and `.g.dart` files are committed (Flutter convention).
- **No `late` unless you can justify it.** Prefer nullable + null-coalescing.
- **Single-purpose widgets.** A widget file should export one public widget; private helpers are file-local.
- **`const` aggressively.** Every constructor that can be `const` should be.
- **No global state.** Everything goes through Riverpod providers.

### State & data

- **Server state:** `AsyncNotifier`-backed providers calling repositories.
- **Auth/session:** Riverpod `Notifier<AuthState>`; access token cached in `flutter_secure_storage`.
- **Local UI state:** `StatefulWidget` or scoped Riverpod `Notifier`. Reach for Riverpod only when state genuinely crosses unrelated widgets.
- **Toasts / snackbars:** Riverpod-backed `ToastController` (later phase); for now `ScaffoldMessenger.of(context)`.

### Security (non-negotiable)

- **Tokens never touch `SharedPreferences`.** They live in `flutter_secure_storage` only. XSS doesn't exist on mobile but theft via device exfiltration absolutely does.
- **Buyer phone numbers are never exposed to makers** and vice versa. Same rule as the web maker portal. In-app chat is the channel; Call buttons are forbidden.
- **No secrets in `--dart-define` for client builds.** Anything you `--dart-define` ships in the APK and can be reverse-engineered. API base URL is fine; signing secrets aren't.
- **Validate at API boundaries.** Repository methods parse JSON via freezed-generated factories — if the contract drifts, parsing throws here, not in the UI.
- **No `dangerouslySetInnerHTML` equivalent.** Don't use `RichText` to render untrusted markup; pass plain text. If we ever need server-rendered HTML, sanitise on the server.

### Tier-3 audience defaults

These are NOT optional — they're the product:

- **Tap targets ≥ 48px** (Material default). Primary CTAs **≥ 56px** via `GsSpacing.primaryTap`.
- **Type scale +1 step.** Body is 15px, not 14px. Captions 11px, not 10px. See `GsType`.
- **Kannada toggle from Settings**, schema-ready from day one. English authored, Kannada filled in via ARB.
- **Audio chip (`🔊`) on every primary screen** — reads main copy via `flutter_tts`. Plumbing lives in `lib/services/tts_service.dart` (Phase 1+).
- **Skeleton loaders, not spinners.** UI feels alive on slow networks. `widgets/feedback/Skeleton.dart` (Phase 1+).
- **`cached_network_image` everywhere** — never raw `Image.network`. Disk cache survives reboots.
- **WhatsApp share intents** on order receipt, profile, payout. Use `share_plus`.

### i18n

- **Authoring language is English.** All ARB keys carry an English value.
- **Kannada and Hindi are filled in incrementally.** A missing translation falls back to English; the UI never blanks.
- **Strings tied to business terms** (commission %, payout window) come from `content/business/terms.dart` helpers, not ARB. Same rule as the web.

## Build & dev commands

```bash
# Install deps
flutter pub get

# Run on a connected device or emulator (mocks on, no backend needed)
flutter run --dart-define=USE_MOCKS=true

# Run against the real backend
flutter run --dart-define=USE_MOCKS=false --dart-define=API_BASE_URL=https://api.gharse.com

# Lint
flutter analyze

# Test (unit + widget)
flutter test

# Codegen (after editing freezed/jsonSerializable annotated files)
dart run build_runner build --delete-conflicting-outputs

# Release APK (split-per-abi keeps download size small for tier-3)
flutter build apk --release --split-per-abi --dart-define=USE_MOCKS=false --dart-define=API_BASE_URL=https://api.gharse.com
```

## When the founder says X, do Y

| Founder says | What it usually means |
|---|---|
| "Add a screen" | New folder in `lib/features/<name>/`, new entry in `GsRoutes`, new route under the right branch in `lib/app.dart`. Don't shove it into an existing file. |
| "Change copy" | Edit `lib/content/<area>/<file>.dart` or the relevant ARB key. Don't grep through widgets. |
| "Wire up real API" | Set `USE_MOCKS=false` and `API_BASE_URL=...`. Verify each endpoint in `lib/data/mock/*` is implemented server-side with the same shape. |
| "Make it work on Sushma aunty's phone" | Audit against the tier-3 audience defaults above. Bigger tap targets, audio assist, skeleton states, WhatsApp share. |
| "Match the web" | Mirror the corresponding rule in `../gharse-web/CLAUDE.md`. Same brand tokens, same business terms, same `/api/v1/*` contract. |
| "Refine X" | Spacing, hierarchy, polish. NOT a redesign. |
| "That's not what I wanted" | Re-read the instruction literally, redo with less interpretation. |

## Iteration playbook

1. **Read this file.** Then read the file you're about to change. Then change it.
2. **Stay in your slice.** Touching the home tab? Don't also "improve" the maker dashboard.
3. **Match the locked decisions.** No new colour, no new font, no new state library, no new SDK — unless explicitly opened.
4. **Validate at API boundaries.** Add the freezed model + JSON factory; never `Map<String, dynamic>` into the UI.
5. **Run `flutter analyze` + `flutter test`** before commit. Both must be clean.
6. **Mirror the web where applicable.** Brand tokens, business terms, API contract — these are shared.

## Things that are explicitly NOT in scope

- Real push notifications (FCM). Phase 7+, after real backend.
- Real payment SDK (Razorpay/PhonePe). Stubbed at checkout for now.
- Offline-first sync. We rely on online-with-graceful-degradation.
- iOS notarisation / App Store assets. Release engineering, later.
- Native platform channels (Swift/Kotlin code). Vanilla Flutter only.
- A separate "maker app". Buyer + maker share this codebase, mode-switched.

## Reference: real entities used in mock data

Keep consistent with `../gharse-web/src/mocks/fixtures.ts` and `../CLAUDE.md`:

- **Primary maker:** Sushma Bhat · "Sushma's Kitchen" · Hosakeri, Sirsi · 8 years · FSSAI 12345600002345 · hygiene grade A+ · Canara Bank ••• 4521
- **Other makers:** Lakshmi Hegde (pickles), Vidya Joshi (ghee), Anita Naik (snacks)
- **Customers:** Pradeep K., Anjali R., Suresh M., Lakshmi B., Mitakshar, Vidya J., Anita N., Ramesh H., Geetha S., Vinay G.
- **Sirsi neighbourhoods:** Hosakeri, Marikamba Nagar, Bisalakoppa, Banavasi Road
- **Phase 2 cities:** Kumta, Honnavar, Yellapur, Karwar, Dandeli
- **Dishes:** Karanji (₹35/piece, 4d lead), Holige (₹40/piece, 3d lead), Chakli (₹450/kg, 3d lead), Kayi Modaka (₹45/piece, 5d lead), Mysore Pak (₹380/250g)
- **Festivals:** Ganesh Chaturthi (Sept 6), Krishna Janmashtami, Diwali, Ugadi
- **Trust brand:** "Sirsi Suraksha"
- **Subscription:** "Ghar Se Plus" — ₹199/yr

## Closing note

This is a real product. Sushma aunty will use this app to make her family's income. The buyer her son orders for will use it to feed his Ganesh Chaturthi guests. The bar is: would they both trust this enough to put rupees through it? If a change makes the answer more "yes", ship it. If it makes the app feel more like a Bay Area SaaS, push back.
