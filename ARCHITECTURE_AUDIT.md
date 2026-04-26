# Al Ameed Coffee — Flutter Architecture Audit

**Reviewer:** Senior Flutter Architect
**Scope:** Full `/lib`, `pubspec.yaml`, `analysis_options.yaml`, `build.yaml`, `l10n.yaml`, `test/`
**Target scale:** 100k+ users, multi-year lifespan
**Verdict (TL;DR):** **This is a B+ setup.** The bones are genuinely good — feature-first Clean Architecture, Riverpod + freezed + retrofit wired correctly, sealed `Failure` + `Either` at the boundary, design tokens scaffolded. But there are ~10 real issues that will bite at scale, one of which is a latent production bug. Fix the critical list and this becomes an A-grade foundation.

---

## 1. What the project gets right (credit where it's due)

These are not generic compliments — these are decisions a lot of Flutter teams get wrong:

- **Feature-first + data/domain/presentation per feature.** `features/auth/{data,domain,presentation}` is the right default for scale.
- **Abstract repository in domain, concrete in data.** `AuthRepository` (interface) vs `AuthRepositoryImpl`. DTO → entity mapping via `UserDto.toDomain()`. Textbook.
- **Sealed `Failure` hierarchy + `Either<Failure, T>` return type.** No `try/catch` in the UI, exhaustive pattern matching, typed failures. Excellent.
- **Retrofit-generated Dio client.** Compile-time-safe endpoint contracts instead of hand-written Dio calls scattered everywhere.
- **`GoRouter` exposed as a Riverpod provider.** Testable, overridable, lazy. This is the right pattern — most codebases wire the router as a global.
- **Sealed `AuthState` with freezed, not `isLoading/hasError` booleans.** The compiler prevents impossible states.
- **Notifier API (`@riverpod class AuthController extends _$AuthController`)**, not legacy `StateNotifier`. Correct for riverpod_generator 2.x.
- **Secure storage for tokens**, not `shared_preferences`.
- **Design token system** — `AppColors`, `AppSpacing`, `AppRadius`, `AppTextStyles` — all `abstract final class`. This is the modern pattern.
- **`ProviderObserver` wired once in `ProviderScope`**, with swap-out logger. Right place for crash breadcrumbs later.
- **`custom_lint` + `riverpod_lint`** in dev deps. Most teams don't bother.
- **`build.yaml` with `field_rename: snake` globally.** Saves dozens of `@JsonKey` annotations.

Keep doing all of this.

---

## 2. Critical issues (fix before shipping)

### 🔴 C-1. Duplicated token-key string — latent production bug

You have **the same secure-storage key hardcoded in two places** that don't know about each other.

| Location | Key |
|---|---|
| `lib/core/network/dio_provider.dart` | `ApiConstants._tokenKey = 'auth_access_token'` (private) |
| `lib/features/auth/data/repositories/auth_repository_impl.dart` | `_tokenKey = 'auth_access_token'`, `_refreshKey = 'auth_refresh_token'` (private) |

The Dio interceptor reads `_tokenKey`. The repository writes `_tokenKey` and `_refreshKey`. If anyone renames one string (during a migration, a brand change, a storage-version bump), the app silently fails to auth on the next cold-start because the interceptor is reading a key that no longer has a value.

**Fix:** one owner of the token, exposed as a provider.

```dart
// lib/features/auth/data/local/auth_token_storage.dart
@Riverpod(keepAlive: true)
class AuthTokenStorage extends _$AuthTokenStorage {
  static const _access = 'auth_access_token';
  static const _refresh = 'auth_refresh_token';
  FlutterSecureStorage get _s => ref.read(secureStorageProvider);

  @override
  Future<String?> build() => _s.read(key: _access);

  Future<void> save({required String access, required String refresh}) async {
    await Future.wait([
      _s.write(key: _access, value: access),
      _s.write(key: _refresh, value: refresh),
    ]);
    state = AsyncData(access);
  }

  Future<void> clear() async {
    await Future.wait([
      _s.delete(key: _access),
      _s.delete(key: _refresh),
    ]);
    state = const AsyncData(null);
  }
}
```

Then `dio_provider` and `auth_repository_impl` both read from `authTokenStorageProvider`. Single source of truth.

### 🔴 C-2. `core/` knows about `auth` — Clean Architecture violation

`core/network/dio_provider.dart` hardcodes the auth-token key and the 401-on-delete behaviour. Core should know **nothing** about auth — it's supposed to be the bottom-most layer that features depend on, not vice versa.

**Fix:** invert the dependency. Move the auth interceptor out of core:

```
lib/core/network/dio_provider.dart           → only creates a "naked" Dio
lib/features/auth/data/interceptors/
   auth_interceptor.dart                     → reads authTokenStorageProvider
```

Then in `auth_repository_impl` (or a feature-level `di.dart`), attach the interceptor:

```dart
@Riverpod(keepAlive: true)
Dio authedDio(Ref ref) {
  final dio = ref.watch(dioProvider);
  dio.interceptors.add(AuthInterceptor(ref));
  return dio;
}
```

`AuthRemoteDataSource(ref.read(authedDioProvider))`. Core stays pure.

### 🔴 C-3. No route guard — unauthenticated users can reach `/`

- `AppRoutes.home = '/'` and `initialLocation = '/'`.
- The `redirect:` callback is commented out.
- `HomePage` has a sign-out button but nothing prevents landing there without a token.

For a loyalty/commerce app this is a P0 gap. Wire `refreshListenable` + `redirect`:

```dart
final listenable = ValueNotifier(false);
ref.listen(authControllerProvider, (_, next) {
  listenable.value = next is AuthAuthenticated;
});

return GoRouter(
  refreshListenable: listenable,
  initialLocation: AppRoutes.login, // NOT /
  redirect: (ctx, state) {
    final loggedIn = ref.read(authControllerProvider) is AuthAuthenticated;
    final goingToAuth = state.matchedLocation == AppRoutes.login
                     || state.matchedLocation == AppRoutes.otp;
    if (!loggedIn && !goingToAuth) return AppRoutes.login;
    if (loggedIn && goingToAuth) return AppRoutes.home;
    return null;
  },
  routes: [...],
);
```

### 🔴 C-4. Brand-color drift — tokens bypassed in widgets

You defined `AppColors.primary = 0xFFCE0E2D` and wrote in the file: *"Every colour in the app must come from here. Features never hardcode hex values."*

Then in `shared/widgets/buttons/alameed_button.dart`:

```dart
AlamedButtonVariant.primary => const Color(0xFFCC202D),  // ← different red!
```

And in `shared/widgets/navigation/alameed_bottom_nav_bar.dart`:

```dart
static const Color _selected = Color(0xFFCC202D); // Primary red
```

**`0xFFCE0E2D` ≠ `0xFFCC202D`.** Your own brand is inconsistent. This is exactly the class of bug design tokens exist to prevent — and it's happening in the widgets that define your design system.

**Fix:** replace every hex literal in `shared/widgets/` with `AppColors.*`. Add a lint (or just `grep -r '0xFF' lib/shared`) to CI.

### 🔴 C-5. Project-wide brand spelling inconsistency

- Package name: `alameed_coffee_mobile_new` (double `e`)
- Folder: `assets/`, `lib/` — `Alameed` (double `e`)
- Widget classes: **`AlamedButton`, `AlamedBadge`, `AlamedStepper`, `AlamedBottomNavBar`, `AlamedNavItem`, `AlamedTextField`, `AlamedPhoneField`, `kDefaultNavItems`** (single `e`)

This is a search-and-replace landmine. New team members will spend weeks asking which one is right. Pick one — I'd strongly suggest the brand-accurate `Alameed` (double e) — and rename everything in one commit before the widget count grows past 30.

---

## 3. High-impact issues (fix this sprint)

### 🟠 H-1. Orphan / redundant typedefs file

`lib/core/utils/typedefs.dart` contains:
- A stale comment: *"Either types are defined after fpdart is installed"* — they already are, in `core/error/either_typedefs.dart`.
- `SimpleCallback = void Function()` — duplicates Flutter's built-in `VoidCallback`.
- `Mapper<A,B>` — unused.
- `JsonMap = Map<String, dynamic>` — actually useful.

**Fix:** delete the file, move `JsonMap` into `core/utils/json.dart` or into `either_typedefs.dart`. Remove `SimpleCallback` from existence.

### 🟠 H-2. Dead dependencies in `pubspec.yaml`

| Dep | Status | Action |
|---|---|---|
| `equatable` | Unused — freezed already provides value equality | Remove |
| `hooks_riverpod` + `flutter_hooks` | Declared but no `HookConsumerWidget` anywhere | Pick one paradigm. Either use hooks consistently or remove |
| `shared_preferences` | Declared but unused (you're using `flutter_secure_storage` for tokens) | Keep only if you have a concrete plan for non-secret settings; otherwise remove |

Every unused dep is an attack-surface, a build-time cost, and future confusion. 100k-user apps cannot afford "I think we use this somewhere."

### 🟠 H-3. Use-cases are empty pass-throughs

```dart
final class RequestOtpUseCase {
  const RequestOtpUseCase(this._repository);
  final AuthRepository _repository;
  Future<EitherVoid> call(String phoneNumber) =>
      _repository.requestOtp(phoneNumber);
}
```

Three use-cases in `auth_usecases.dart`, zero of them do anything the repo doesn't already do. This is **Clean Architecture ceremony tax** — you pay the boilerplate cost without getting any value.

**Two valid responses (pick one — team decision):**

**Option A (recommended at your stage):** Drop the use-case layer for pure CRUD. Let the controller call the repository directly. Re-introduce use-cases only when a feature needs business logic that composes multiple repos or does non-trivial validation.

**Option B (keep the layer, use it):** Make them actually do work. Example:

```dart
final class RequestOtpUseCase {
  const RequestOtpUseCase(this._repository, this._validator);
  final AuthRepository _repository;
  final PhoneValidator _validator;

  Future<EitherVoid> call(String raw) {
    final normalized = _validator.normalize(raw); // E.164
    if (!_validator.isValid(normalized)) {
      return Future.value(Left(Failure.validation(
        message: 'Invalid phone number',
      )));
    }
    return _repository.requestOtp(normalized);
  }
}
```

Choose, commit, document in a `README.md` under `features/`.

### 🟠 H-4. Use-case providers live in the data layer

```dart
// lib/features/auth/data/repositories/auth_repository_impl.dart
@riverpod
RequestOtpUseCase requestOtpUseCase(Ref ref) =>
    RequestOtpUseCase(ref.read(authRepositoryProvider));
```

Use-cases are **domain**. Defining their DI in `data/` is a layer violation, and it means a future domain-layer test can't be run without pulling in the data layer. Move to:

```
lib/features/auth/domain/usecases/auth_usecases.dart         (interfaces/classes)
lib/features/auth/data/di.dart                               (authRepositoryProvider only)
lib/features/auth/presentation/providers/auth_providers.dart (use-case providers)
```

Or — my preferred convention — one file per feature: `features/auth/auth_providers.dart` that wires **all** providers for the feature. Then:

```dart
// auth_providers.dart
@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepositoryImpl(...);

@riverpod RequestOtpUseCase requestOtpUseCase(Ref ref) => ...;
// etc
```

### 🟠 H-5. Spacing tokens exist but pages bypass them

`LoginPage`:

```dart
padding: const EdgeInsets.symmetric(horizontal: 24),
...
const Gap(16), const Gap(40), const Gap(24), const Gap(8)
```

You have `AppSpacing.screenH = 16`, `AppSpacing.lg = 24`, `AppSpacing.xl = 32`. The page uses raw `24`, `16`, `40`, `8` — none referencing the token system.

This is the "tokens exist but aren't enforced" anti-pattern. Solutions, in order of discipline:
1. Code review rule: PRs touching `features/*/presentation/` that introduce raw numeric spacing are rejected.
2. Add a custom_lint rule to flag `EdgeInsets.all(<int>)` / `EdgeInsets.symmetric(...: <int>)` / `SizedBox(width: <int>)` / `Gap(<int>)`.

### 🟠 H-6. Deprecated analyzer flags

```yaml
# analysis_options.yaml
analyzer:
  strong-mode:
    implicit-casts: false
    implicit-dynamic: false
```

`strong-mode.implicit-casts` and `implicit-dynamic` were **deprecated in Dart 2.12+**. The modern form is:

```yaml
analyzer:
  language:
    strict-casts: true
    strict-inference: true
    strict-raw-types: true
  exclude:
    - "**/*.g.dart"
    - "**/*.freezed.dart"
    - "lib/l10n/app_localizations*.dart"   # ← also add this
```

Also `missing_return: error` is obsolete since non-nullable return types enforce this natively.

### 🟠 H-7. `initialLocation` + protected default

Combined with C-3: if you fix the guard, also change `initialLocation: AppRoutes.home` → `initialLocation: AppRoutes.login`. Or better: add a `/splash` route that decides based on token presence.

### 🟠 H-8. `debugLogDiagnostics: true` is unconditional

```dart
return GoRouter(
  initialLocation: AppRoutes.home,
  debugLogDiagnostics: true,  // ← ships to release
```

Wrap in `kDebugMode`. Same applies to `PrettyDioLogger` — already gated (good), keep it that way.

### 🟠 H-9. `ComponentGalleryPage` lives in `shared/` and is unconditionally routed

- It's under `lib/shared/gallery/` — but it's a **dev-only** tool.
- Its route is registered on the production router.
- It hardcodes colors and text styles (ironic given its purpose).

**Fix:**
```
lib/dev/gallery/component_gallery_page.dart   ← move
```

And register the route conditionally:

```dart
if (kDebugMode)
  GoRoute(path: AppRoutes.gallery, name: 'gallery', builder: ...),
```

Alternatively, put it behind a build flavor.

### 🟠 H-10. No environment / flavor configuration

```dart
abstract final class ApiConstants {
  static const String baseUrl = 'https://api.alameedcoffee.com/v1';
```

Hardcoded URL. There is no dev vs staging vs prod. For 100k-user scale this is non-negotiable:

```
lib/core/config/
   app_env.dart             enum AppEnv { dev, staging, prod }
   app_config.dart          class AppConfig { final String apiBaseUrl; ... }
   config_provider.dart     provider that resolves from --dart-define
```

Run with:
```
flutter run --dart-define=ENV=staging
flutter build apk --dart-define=ENV=prod --dart-define=API_BASE_URL=...
```

---

## 4. Medium issues (next milestone)

### 🟡 M-1. Interceptor reads token from disk on every request

```dart
onRequest: (options, handler) async {
  final token = await storage.read(key: ApiConstants._tokenKey);
  ...
}
```

This hits secure storage on **every** HTTP call. Secure storage is not cheap on iOS (Keychain) or Android (KeyStore/encrypted prefs). At 100k users you'll see this in telemetry.

**Fix:** cache the token in memory inside the `AuthTokenStorage` provider (C-1 fix already does this via `AsyncNotifier`). The interceptor reads `ref.read(authTokenStorageProvider).value`.

### 🟡 M-2. No token refresh

401 → clear token → bubble `UnauthorizedFailure`. No refresh-token retry. Add a queue-based refresh interceptor before public launch.

### 🟡 M-3. Route names are duplicated magic strings

```dart
GoRoute(
  path: AppRoutes.login,
  name: 'login',      // ← magic string, not in AppRoutes
  ...
```

Consolidate:

```dart
abstract final class AppRoutes {
  static const ({String path, String name}) login =
      (path: '/login', name: 'login');
  ...
}
```

Or adopt `go_router_builder` for fully typed routes. At 3 routes it's overkill; at 30 it's mandatory.

### 🟡 M-4. `Failure` messages are English strings, not codes

```dart
const factory Failure.network({
  @Default('No internet connection') String message,
}) = NetworkFailure;
```

With `flutter_localizations` in your deps, failures must carry a **code** (or be codeless types) and the UI maps to a localized string. Otherwise Arabic users see English errors.

```dart
Failure.network()  // no message
...
context.l10n.fromFailure(state.failure)
```

### 🟡 M-5. `error: AppColors.primary` in ColorScheme

```dart
error: AppColors.primary,  // brand red doubles as error
```

Brand red and error red are coincident *today*, but Material 3 applies `error` in dozens of places (form validation, error snackbar tint, destructive buttons). When marketing changes the primary next year, every error state goes with it. Keep `error` semantic.

### 🟡 M-6. Dead `BottomNavigationBarTheme` config

`AppTheme.light` configures `bottomNavigationBarTheme` at length — but your app uses the custom `AlamedBottomNavBar`, which doesn't read `Theme.of`. Dead config. Either delete it or rewire `AlamedBottomNavBar` to consume the theme.

### 🟡 M-7. `depend_on_referenced_packages` ignore in `context_extensions.dart`

```dart
// ignore: depend_on_referenced_packages
import 'package:go_router/go_router.dart';
```

`go_router` **is** a direct dep. This ignore is stale — probably left from an earlier iteration. Remove it.

### 🟡 M-8. No tests beyond the smoke test

`test/widget_test.dart` has one placeholder test. At 100k users you want:

```
test/
  features/auth/
    data/repositories/auth_repository_impl_test.dart
    domain/usecases/request_otp_use_case_test.dart
    presentation/controllers/auth_controller_test.dart
  core/network/dio_exception_mapper_test.dart
```

Add `mocktail` to dev_deps. CI must run `flutter test` on every PR. Without this your Clean Architecture investment is unjustified — the whole point of the layers is testability.

### 🟡 M-9. `AppRadius.full = 999`

Using `999` as a "fully round" radius is a common hack, but:
- On very large surfaces (fullscreen sheets, hero banners) you can hit rasterization quirks.
- It's not semantically "infinite".

Use `StadiumBorder()` where possible, or `BorderRadius.circular(double.infinity)`.

### 🟡 M-10. No connectivity awareness

Dio errors detect "request failed" but not "user has no signal". For a commerce app you want `connectivity_plus` + a banner. Wire via a provider.

---

## 5. Low-priority / hygiene

- **L-1.** `features/home/` has only `presentation/pages/home_page.dart` — that's fine as a placeholder, but enforce the rule that when home grows beyond a placeholder it gets the full `data/domain/presentation` split.
- **L-2.** Per-widget enums (`AlamedButtonVariant`, etc.) colocated with the widget is fine today; when a widget file crosses ~400 LOC, extract variants to `_variants.dart`.
- **L-3.** Barrel files (`buttons.dart`, `inputs.dart`) are used inconsistently — `login_page.dart` imports `auth_state.dart` directly, not through a barrel. Either commit to barrels everywhere (including per-feature `auth.dart`) or don't. Half-and-half is worse than either.
- **L-4.** `AppProviderObserver` uses pretty-printed emoji logs. Fine in dev; in prod the `Logger` level switches to `warning` so it's a no-op. But consider piping `providerDidFail` directly to Crashlytics/Sentry with `breadcrumb` metadata — currently it only prints.
- **L-5.** `build.yaml` uses `copy_with_field_overrides: true` — fine, but verify you actually need it. Default is sufficient for 95% of cases.
- **L-6.** Platform folders: `linux/`, `windows/`, `web/`, `macos/` all present. If this app only ships to iOS + Android, delete them — they pollute CI build matrices and generate noise.
- **L-7.** `.DS_Store` is tracked in the repo root. Add it to `.gitignore` (it's already excluded via the default template, but the committed one slipped through — `git rm --cached .DS_Store`).
- **L-8.** `README.md` is the default Flutter template. Replace with real project docs: env setup, code-gen command, architecture overview, release process.

---

## 6. Proposed final folder structure

This is the structure I'd ship to a 100k-user production codebase. Minimal invention, maximum convention:

```
lib/
├── main.dart
├── app/
│   ├── app_root.dart                    ← extracted from main.dart
│   └── bootstrap.dart                   ← async init: Firebase, storage, env
│
├── core/
│   ├── config/
│   │   ├── app_env.dart                 ← enum AppEnv { dev, staging, prod }
│   │   ├── app_config.dart              ← baseUrl, timeouts, flags
│   │   └── config_provider.dart
│   ├── network/
│   │   ├── dio_provider.dart            ← "naked" Dio only; no auth
│   │   ├── dio_exception_mapper.dart
│   │   └── interceptors/
│   │       ├── logging_interceptor.dart
│   │       └── retry_interceptor.dart
│   ├── storage/
│   │   └── secure_storage_provider.dart
│   ├── error/
│   │   ├── failures.dart
│   │   └── result.dart                  ← renamed from either_typedefs.dart
│   ├── routing/
│   │   ├── app_router.dart
│   │   ├── app_routes.dart              ← route constants extracted
│   │   └── router_refresh.dart          ← Listenable bridge for redirect
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   ├── app_spacing.dart
│   │   └── app_radius.dart
│   ├── extensions/
│   │   ├── context_theme_x.dart
│   │   ├── context_media_x.dart
│   │   ├── context_nav_x.dart
│   │   └── context_snackbar_x.dart
│   ├── observers/
│   │   └── app_provider_observer.dart
│   ├── logging/
│   │   └── app_logger.dart              ← swappable: dev Logger / prod Crashlytics
│   └── utils/
│       ├── json.dart                    ← JsonMap typedef
│       └── validators/
│           ├── phone_validator.dart
│           └── email_validator.dart
│
├── features/
│   └── auth/
│       ├── auth_providers.dart          ← ALL DI for this feature lives here
│       ├── data/
│       │   ├── datasources/
│       │   │   └── auth_remote_datasource.dart
│       │   ├── models/
│       │   │   ├── user_dto.dart
│       │   │   └── auth_response_dto.dart
│       │   ├── interceptors/
│       │   │   └── auth_interceptor.dart
│       │   ├── local/
│       │   │   └── auth_token_storage.dart
│       │   └── repositories/
│       │       └── auth_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── user_entity.dart
│       │   ├── repositories/
│       │   │   └── auth_repository.dart
│       │   └── usecases/
│       │       ├── request_otp_use_case.dart
│       │       ├── verify_otp_use_case.dart
│       │       └── sign_out_use_case.dart
│       └── presentation/
│           ├── controllers/
│           │   └── auth_controller.dart
│           ├── state/
│           │   └── auth_state.dart
│           ├── pages/
│           │   ├── login_page.dart
│           │   └── otp_page.dart
│           └── widgets/
│               └── (feature-private widgets)
│
├── shared/                              ← reusable across features
│   ├── widgets/
│   │   ├── buttons/
│   │   ├── inputs/
│   │   ├── controls/
│   │   ├── navigation/
│   │   └── badges/
│   └── widgets.dart                     ← single mega-barrel
│
├── dev/                                 ← debug-only, excluded from prod
│   └── gallery/
│       └── component_gallery_page.dart
│
└── l10n/
    ├── app_en.arb
    ├── app_ar.arb
    └── app_localizations.dart           (generated)

test/
├── core/
├── features/
│   └── auth/
│       ├── data/
│       ├── domain/
│       └── presentation/
└── shared/
```

**Key differences from today:**
1. `app/` split out — keeps `main.dart` trivial, moves async bootstrap to its own file.
2. `core/config/` for env/flavors — today missing.
3. `core/network/interceptors/` separates reusable interceptors from the Dio factory.
4. `core/storage/` — secure storage provider moved out of `core/network/`.
5. `auth_providers.dart` per-feature as the single DI entry — no more providers sprinkled across data layer.
6. `auth/data/local/auth_token_storage.dart` — the fix for C-1.
7. `auth/data/interceptors/auth_interceptor.dart` — the fix for C-2.
8. Use-cases one file each (or drop the layer — see H-3).
9. `lib/dev/` for the gallery, gated by `kDebugMode` in the router.
10. `core/logging/` and `core/utils/validators/` scaffolded.

---

## 7. Step-by-step refactor plan

Ordered by priority. Each step is a single PR.

### PR 1 — Stop the bleeding (Critical, ~1 day)
1. Rename every `Alamed*` → `Alameed*` (C-5). One search-replace commit.
2. Replace every hex literal in `lib/shared/widgets/` with `AppColors.*` (C-4).
3. Add modern analyzer strict flags + l10n exclude (H-6).
4. Wrap `debugLogDiagnostics: true` in `kDebugMode` (H-8).
5. Remove dead deps: `equatable`. Decide on hooks vs notifier (H-2).
6. Delete `core/utils/typedefs.dart`, move `JsonMap` to `core/utils/json.dart` (H-1).

### PR 2 — Token storage consolidation (Critical, ~1 day)
1. Create `features/auth/data/local/auth_token_storage.dart` (C-1).
2. Rewrite `auth_repository_impl.dart` to use it — remove local `_tokenKey`/`_refreshKey` constants.
3. Move auth interceptor out of `core/network/dio_provider.dart` into `features/auth/data/interceptors/auth_interceptor.dart` (C-2).
4. Introduce `authedDioProvider` in auth feature that wraps `dioProvider` + interceptor.
5. Update `authRepositoryProvider` to inject `authedDioProvider`.

### PR 3 — Route guard + env config (Critical, ~1 day)
1. Create `core/config/app_env.dart`, `app_config.dart`, `config_provider.dart` (H-10).
2. Replace `ApiConstants.baseUrl` with `ref.read(appConfigProvider).apiBaseUrl`.
3. Wire `--dart-define=ENV=...` and document in README.
4. Implement route guard via `refreshListenable` + `redirect` (C-3).
5. Change `initialLocation` to `/login` (or add `/splash`).

### PR 4 — DI layout + use-case decision (~½ day)
1. Create `features/auth/auth_providers.dart`. Move `authRepositoryProvider` and use-case providers from `auth_repository_impl.dart` into it (H-4).
2. Decision meeting on H-3 (drop use-cases OR make them real). Document in `features/README.md`.

### PR 5 — Dev-only gallery + design system enforcement (~½ day)
1. Move `shared/gallery/` → `dev/gallery/` (H-9).
2. Gate the `/gallery` route in `kDebugMode`.
3. Replace raw numeric spacing in `login_page.dart` / `otp_page.dart` with `AppSpacing.*` (H-5).
4. Add a custom_lint rule or CI grep for `EdgeInsets.symmetric(.*: [0-9]` outside of `core/theme/`.

### PR 6 — Localization + error codes (~1 day)
1. Remove English strings from `Failure.*` factories (M-4).
2. Add `context.l10n.fromFailure(failure)` extension.
3. Uncomment the `localizationsDelegates` lines in `main.dart` once `flutter gen-l10n` is in the build.
4. Translate auth_* strings to Arabic in `app_ar.arb`.

### PR 7 — Testing foundation (~2 days)
1. Add `mocktail` to dev_deps.
2. Write tests for `auth_repository_impl`, `auth_controller`, `dio_exception_mapper`. Aim for >80% coverage on those three files (M-8).
3. Add a CI workflow: `flutter analyze && flutter test --coverage`.
4. Block merges on red CI.

### PR 8 — Production hardening (~2-3 days)
1. Token cache in memory (M-1).
2. Token-refresh interceptor with request queue (M-2).
3. `connectivity_plus` offline banner (M-10).
4. `AppLogger` abstraction + Crashlytics/Sentry wire-up (L-4 upgrade).
5. Separate `error` token from `primary` (M-5).
6. Clean dead `bottomNavigationBarTheme` from `AppTheme` (M-6).

---

## 8. Final verdict

**Grade:** B+ → A- after PRs 1–3, A after PR 8.

You have done the hard architectural work correctly — feature-first Clean Architecture, Riverpod code-gen, freezed sealed states, DTO/entity split, Either-based error flow. That is the hardest part, and most teams at this stage have none of it.

What you have **not** yet done is enforce the architecture against drift (design-token bypass, spelling inconsistency, duplicate constants) and prepare for production-grade concerns (env flavors, auth guards, localization of errors, test coverage, telemetry).

Fix the critical list (C-1 through C-5) this week. Plan H-1 through H-10 for this sprint. The rest can go on a 3-month hardening roadmap.

Nothing in this codebase is fundamentally broken. It just needs the discipline that separates a well-started project from a well-shipped one.
