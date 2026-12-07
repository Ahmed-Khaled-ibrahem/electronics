# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

`electronics` is a Flutter app (Android, iOS, web, macOS, Windows, Linux): a toolkit for electronics makers. `README.md` is the product roadmap: calculators, reference (pinouts, ICs, sensors, protocols), learning, hardware tools (BLE/serial/MQTT), AI features, inventory, community. The cross-cutting requirements are Arabic + English with RTL, dark mode, offline use for calculators and reference pages (keep their logic and data local), and favorites + search.

## Commands

```sh
flutter pub get                                  # also regenerates l10n (generate: true)
flutter run
flutter analyze
dart format .
flutter gen-l10n                                 # after editing ARB files
dart run flutter_native_splash:create            # after editing flutter_native_splash.yaml
```

## Working rules (from the user)

- Restrained, professional color: one accent (the theme primary) plus neutral surfaces. No per-item rainbow colors, gradient fills or colored glows.
- Prefer combo-box/dropdown selectors over horizontally scrolling chip or pill bars.

- Lots of animation: entrance/stagger presets, hero transitions, animated selected states, press feedback.
- Performance first: `const` widgets, slivers/builders for lists, continuous animations repaint through `CustomPainter(repaint:)` inside a `RepaintBoundary` instead of calling `setState`, and expensive geometry is cached.
- Modular files: one widget per file, small focused files.
- **No tests**: don't add or maintain test files.
- Keep the architecture simple, not strict clean architecture: no data/domain/repository layers unless there is a real need.

## Architecture

`lib/core/` holds app-wide infrastructure. Each feature is a flat folder, `lib/features/<name>/`, containing `<name>_screen.dart`, `<name>_providers.dart` when needed, `widgets/` (one widget per file) and `models/` when needed. Features import from `core/`, never from each other (shared fonts live in `core/theme/app_text_styles.dart`).

Startup flow: `main.dart` holds the native splash, loads `SharedPreferences`, and injects it with `sharedPreferencesProvider.overrideWithValue`. `app.dart` (`ElectronicsApp`) removes the splash once the first frame's Google Fonts have loaded (600 ms cap), re-resolves the locale when the device language changes, and composes `ScreenUtilInit → MaterialApp.router → AppSkeletonConfig`.

- **Home** (`features/home/`): pinned app bar with a settings button, `WelcomeCard` (gradient, animated chip art), and `FeaturesGrid`. **To add a feature to the grid, add an `AppFeature` to `features/home/app_features.dart`** (icon, localized title, route name). An empty list shows `FeaturesEmptyState`.
- **Settings** (`features/settings/`): theme and language via the shared `OptionSelector` (both include "System"), the version from `package_info_plus` (comes from `pubspec.yaml`), links to the developer's store page and email (`core/utils/launcher.dart`), and an animated `DeveloperSignature`. The developer name, contact email and store URLs live in `AppConstants`.
- **Calculators** (`features/calculators/`, route `/calculators`): `CalculatorsScreen` = `CalculatorSelector` (combo-box field opening a `MenuAnchor` dropdown list of `CalculatorMenuItem`s) + `CalculatorStack`. The stack builds pages lazily, keeps visited ones alive (inputs persist), and turns off tickers on hidden pages. To add a calculator:
  1. Add a value to `CalculatorType` (icon, title and description strings).
  2. Write its page in `pages/` using `CalculatorPage`.
  3. Map it in `pages/calculator_pages.dart`.

  Pure math lives in `logic/`: `si.dart` parses and formats SI values ("4k7", "100n", `formatSi`), plus E-series, resistor bands, SMD/capacitor codes and AWG. Shared UI is in `widgets/common/`:
  - `ValueField` + `SiController`: numeric input with an SI-prefix picker; `setValue` writes a computed value without firing `onChanged`.
  - `ResultPanel` (main glowing result), `ResultTile`/`ResultGrid`.
  - `ModeSwitch`, `ChoiceRow`, `CalcSection`, `CodeField`.
  - `ScopeFrame` (oscilloscope screen).
  - `CalcAccent.of(context)`: the single accent (theme primary) used by every calculator. Don't give calculators their own colors; only realistic part colors (resistor bands, LED, copper) differ.

  Part drawings and animated painters are in `widgets/visuals/`. Numbers use the Orbitron font and codes use Share Tech Mono (`core/theme/app_text_styles.dart`: `digitalStyle`, `monoStyle`). Symbols, formulas and codes are wrapped in LTR `Directionality` so they read correctly in Arabic.
- **Reference** (`features/reference/`, route `/reference` with children `folder/:folderId` and `item/:itemId`): content-driven, **no content in Dart**. All of it lives in `assets/reference/` (authoring guide: `assets/reference/README.md`).
  - `folders.yaml` lists the folders (id, icon key from `widgets/ref_icons.dart`, order, `{en, ar}` title/description).
  - Each item is `items/<id>.<lang>.md`: YAML frontmatter (`folder`, `title`, `summary`, `tags`, `order`) plus a Markdown body. English is required; Arabic falls back to English. Items are discovered at runtime from the `AssetManifest`, so adding or removing a file needs no code or pubspec change (only a rebuild).
  - Bodies use GFM plus typed fenced blocks: `pinout` (YAML, `dip`/`board`), `pins`, `truth`, `note`/`tip`/`warning`, and any other language → code card. `data/block_parser.dart` turns a body into `RefBlock`s; a broken block becomes an `InvalidBlock` card instead of failing the page.
  - Markdown is rendered by our own `widgets/markdown_view.dart` on top of `package:markdown`. Don't add `flutter_markdown`: it is legacy `flutter/material`. Images are `images/x.svg` (tinted for dark mode via `flutter_svg`).
  - Providers (`reference_providers.dart`): `referenceIndexProvider` (folders plus all frontmatter, loaded once), `referenceItemProvider(id)` (body in the current language), search and persisted favorites.
- **State**: Riverpod 3 (`flutter_riverpod`, hand-written providers, no codegen). Persisted settings are `Notifier`s that read prefs synchronously in `build()` (see `core/theme/theme_mode_provider.dart` and `core/localization/locale_provider.dart`).
- **Routing**: go_router via `appRouterProvider` in `core/router/app_router.dart`. Names and paths are in `AppRoutes`. Home is `/`; every other screen is a child route of home (so back navigation works) built with `pageBuilder: (c, s) => fadeSlidePage(s, const X())`. Navigate with `context.pushNamed(AppRoutes.x)`. `rootNavigatorKey` is exported for toasts.
- **Language**: `appLanguageProvider` stores `AppLanguage.system/english/arabic`. `localeProvider` resolves it to the `Locale` actually used.
- **Shared visuals**: `ElectronicPartArt` (the animated chip, shared as a `Hero` with tag `HeroTags.appLogo` between home and settings), `PressableScale` (shrink-on-press), and `SectionHeader`, all in `core/widgets/`. Use `pageHorizontalPadding(context)` from `core/utils/responsive.dart` so content is centered with a max width on wide screens.
- **Theme**: `AppTheme.light/dark(languageCode)` in `core/theme/app_theme.dart`. Material 3 is seeded from `AppPalette.seed`. Extra semantic colors (success/warning/info, skeleton colors) live in the `AppColors` `ThemeExtension`. Fonts come from Google Fonts per language (`AppTypography`: Cairo for Arabic, Inter for English), so the theme is rebuilt when the language changes.
- **Responsive**: flutter_screenutil. The design size switches by width breakpoint (`ScreenType` in `core/utils/responsive.dart`: 375 / 834 / 1440 wide), so scaling stays sane on tablets and desktop. Spacing and radius tokens are raw numbers in `AppSizes`, scaled at the call site (`AppSizes.lg.w`, `AppSizes.radiusMd.r`, `AppSizes.md.verticalSpace`). Use `responsiveValue(context, mobile:, tablet:, desktop:)` for layout changes such as grid column counts.
- **Localization**: ARB files in `lib/core/localization/arb/` (`app_en.arb` is the template). Generated code goes to `lib/core/localization/generated/` (excluded from analysis). Access strings with `context.l10n.key`. Use directional APIs (`EdgeInsetsDirectional`, `BorderDirectional`, `AlignmentDirectional`) so RTL works.
- **Toasts**: `AppToast.success/error/warning/info(message, title:)` in `core/widgets/app_toast.dart`. It needs no `BuildContext`, draws into the root overlay, and shows one toast at a time. Don't use `SnackBar` or toast packages.
- **Loading/error**: for `AsyncValue`, use `AsyncValueView` (`core/widgets/async_value_view.dart`). While loading it renders the real `builder` with `skeletonData` under Skeletonizer, so give each model a static `placeholders` value for that. Errors go to `ErrorView` with a retry. The shimmer colors are set app-wide by `AppSkeletonConfig`.
- **Animations**: flutter_animate. Use the presets in `core/animations/app_animations.dart` (`.slideIn(index:)` for staggered entrances, `.popIn()`). Entrances must never start invisible: no fade-from-transparent, content is visible from the first frame and only slides or scales into place and the `AppDurations`/`AppCurves` tokens rather than ad-hoc values.
- **Icons**: `material_symbols_icons` (`Symbols.*_rounded`; pass `fill: 1` for the selected or filled state). Symbols don't mirror automatically in RTL: pick the left or right variant with `context.isRtl`.
- **Context shortcuts**: `core/extensions/context_extensions.dart` provides `context.l10n`, `.colors` (ColorScheme), `.textTheme`, `.appColors`, `.isDark`, `.isRtl`.

## Gotchas

- Material comes from the standalone **`material_ui`** package. Import `package:material_ui/material_ui.dart`, never `package:flutter/material.dart` (deprecated, and its `ThemeData` is a separate type). For localization delegates, use material_ui's `GlobalMaterialLocalizations.delegates`, not the ones from `flutter_localizations`. Before adding a UI package, check whether it still depends on `flutter/material`: such packages won't see our theme (this is why `toastification` was dropped).
- The code uses Dart dot-shorthands (`.fromSeed(...)`, `.center`). The SDK constraint is `^3.14.0`.
- Google Fonts are fetched at runtime and then cached. To support the first launch while offline, bundle the font files under `google_fonts/` as assets.
- `AppConstants.contactEmail` and the store developer URLs are placeholders that must be filled in before release.
- Native splash colors in `flutter_native_splash.yaml` must match `AppPalette.splashLight/splashDark`. The splash logos in `assets/splash/` are placeholders.
