# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Install dependencies
flutter pub get

# Regenerate all code-gen files (Riverpod, Freezed, Hive adapters, json_serializable)
dart run build_runner build --delete-conflicting-outputs

# Watch mode during development
dart run build_runner watch --delete-conflicting-outputs

# Regenerate localization ARB → Dart
flutter gen-l10n

# Run app
flutter run

# Run all tests
flutter test

# Run a single test file
flutter test test/core/utils/app_logger_test.dart

# Build release APK
flutter build apk --release
```

## Architecture

**Clean Architecture per feature.** Each feature under `lib/features/<name>/` has three layers:
```
data/
  datasources/      # Local cache access (Hive)
  models/           # DTOs (Freezed + json_serializable) + Hive models
  repositories/     # Implements domain interface; orchestrates remote + local
domain/
  entities/         # Pure Dart objects (no JSON, no Hive)
  repositories/     # Abstract interface (IXxxRepository)
presentation/
  controller/       # Riverpod @riverpod class; bridges domain → UI state
  screens/          # Stateless UI
  widgets/          # Extracted widget components
```

**Data flow (Stale-While-Revalidate):**
1. Repository emits cached Hive data immediately (no loading spinner).
2. Background network fetch via `NetworkService` (Dio).
3. On success: save to Hive, emit fresh data.
4. On session expiry: call `onSessionExpired()` callback → auto-logout.

**State management:** Riverpod code generation (`@riverpod`). Never use `StateProvider` for complex state — use `@riverpod class` with `AsyncValue`. Watch providers with `ref.watch` in build, read in callbacks with `ref.read`.

**Offline storage:** 17 Hive boxes, all opened in parallel in `main.dart` via `Future.wait`. All box names are in `StorageConstants`. Never call `Hive.openBox()` inside a repository — by the time any repository runs, all boxes are already open; use sync `Hive.box()`.

**Networking:** All HTTP calls go through `NetworkService` (Dio). Base URL comes from `tenantConfig.institution.obsBaseUrl`. Every request body must include `ApiConstants.action` and `ApiConstants.cookies`. Never construct raw Dio calls outside a repository.

## Adding a New Feature Module

1. Create `lib/features/<name>/` with the three-layer structure above.
2. Add Hive box constant to `core/constants/storage_constants.dart`.
3. Open the new box in `main.dart`'s `Future.wait` block.
4. Add action constant to `core/constants/api_constants.dart`.
5. Add localization strings to both `lib/l10n/app_tr.arb` and `app_en.arb`, then run `flutter gen-l10n`.
6. Register the Hive adapter in `main.dart` if using a typed box.

## Critical Rules

**No hardcoded colors.** Use `Theme.of(context).colorScheme.*` tokens. Never `Colors.red`, `Color(0xFF...)`, or numeric opacity via `Opacity` widget (use `.withValues(alpha: ...)` on Color instead).

**No hardcoded strings in UI.** Every user-facing string must go through `AppLocalizations.of(context)!`. Add to both `.arb` files and run `flutter gen-l10n` before using.

**Logging.** Use `AppLogger` from `core/utils/app_logger.dart` with the appropriate `LogTag`. Never `print()` or `debugPrint()`.

**Error handling.** Repositories throw typed `Failure` subclasses (`NetworkFailure`, `AuthFailure`, `CacheFailure`, etc.) from `core/error/failure.dart`. Controllers catch these and set `AsyncValue.error`.

**Tenant config.** Access via `ref.watch(tenantConfigProvider)`. Never read `assets/config/tenant.json` directly — the provider handles loading, caching, and fallback.

**Session cookies in requests:**
```dart
// Cookies go in the JSON body, NOT in HTTP headers
final response = await _dio.post('', data: {
  ApiConstants.action: ApiConstants.actionGetGrades,
  ApiConstants.cookies: cookies,
});
```

## Theme Engine

Theme is generated from `tenant.json`'s `theme_config.palette`. Only `primary` is required; the other 4 colors are auto-derived via HSL. Theme generation: `ThemeGenerator` → `appThemeProvider(Brightness)`. Accessibility settings (dark mode, text scale, dyslexic font, high contrast) are persisted in `settingsBox` via `themeSettingsControllerProvider`.
