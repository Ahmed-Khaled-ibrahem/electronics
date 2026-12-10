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

- iOS look and feel everywhere (Cupertino widgets, SF-style icons, grouped lists, large titles).
- Restrained, professional color: one accent (the theme primary, iOS systemBlue) plus neutral surfaces. No per-item rainbow colors, gradient fills or colored glows.
- Prefer combo-box/dropdown selectors over horizontally scrolling chip or pill bars.

- Lots of animation: entrance/stagger presets, hero transitions, animated selected states, press feedback.
- Performance first: `const` widgets, slivers/builders for lists, continuous animations repaint through `CustomPainter(repaint:)` inside a `RepaintBoundary` instead of calling `setState`, and expensive geometry is cached.
- Modular files: one widget per file, small focused files.
- **No tests**: don't add or maintain test files.
- Keep the architecture simple, not strict clean architecture: no data/domain/repository layers unless there is a real need.

## Architecture

`lib/core/` holds app-wide infrastructure. Each feature is a flat folder, `lib/features/<name>/`, containing `<name>_screen.dart`, `<name>_providers.dart` when needed, `widgets/` (one widget per file) and `models/` when needed. Features import from `core/`, never from each other (shared fonts live in `core/theme/app_text_styles.dart`).

Startup flow: `main.dart` holds the native splash, loads `SharedPreferences`, and injects it with `sharedPreferencesProvider.overrideWithValue`. `app.dart` (`ElectronicsApp`) removes the splash once the first frame's Google Fonts have loaded (600 ms cap), re-resolves the locale when the device language changes, and composes `ScreenUtilInit → CupertinoApp.router`. Its `builder` resolves the brightness (`AppThemeMode`, or the platform brightness for System) and installs `AppTheme → AppSkeletonConfig` above the navigator.

- **Home** (`features/home/`): pinned app bar with a settings button, `WelcomeCard` (gradient, animated chip art), `FeaturesGrid`, and `EnjoyAppCard` at the end (Rate via `Launcher.openRateApp`, Share via `AppSharer.shareApp`, the same actions as the Settings rows). **To add a feature to the grid, add an `AppFeature` to `features/home/app_features.dart`** (icon, localized title, route name). An empty list shows `FeaturesEmptyState`.
- **Settings** (`features/settings/`): theme and language via the shared `OptionSelector` (both include "System"), the version from `package_info_plus` (comes from `pubspec.yaml`), "Rate the app" (`Launcher.openRateApp`: Play Store app on Android, App Store review sheet on Apple), "Share the app" (`core/utils/app_sharer.dart`, native share sheet via `share_plus`, which renders no Material UI; falls back to copying), links to the developer's store page and email (`core/utils/launcher.dart`), and an animated `DeveloperSignature`. The developer name, contact email and store URLs live in `AppConstants`.
- **Calculators** (`features/calculators/`, route `/calculators`): `CalculatorsScreen` = `CalculatorSelector` (combo-box field opening a `MenuAnchor` dropdown list of `CalculatorMenuItem`s) + `CalculatorStack`. The stack builds pages lazily, keeps visited ones alive (inputs persist), and turns off tickers on hidden pages. To add a calculator:
  1. Add a value to `CalculatorType` (icon, title and description strings).
  2. Write its page in `pages/` using `CalculatorPage`.
  3. Map it in `pages/calculator_pages.dart`.

  Pure math lives in `logic/`: `si.dart` parses and formats SI values ("4k7", "100n", `formatSi`), plus E-series, resistor bands, SMD/capacitor codes and AWG. Shared UI is in `widgets/common/`:
  - `ValueField` + `SiController`: numeric input with an SI-prefix picker; `setValue` writes a computed value without firing `onChanged`.
  - `ResultPanel` (main glowing result), `ResultTile`/`ResultGrid`.
  - `ModeSwitch`, `ChoiceRow`, `CalcSection`, `CodeField`, `CountStepper` (− n + for whole counts).
  - `ScopeFrame` (oscilloscope screen).
  - `CalcAccent.of(context)`: the single accent (theme primary) used by every calculator. Don't give calculators their own colors; only realistic part colors (resistor bands, LED, copper) differ.

  Part drawings and animated painters are in `widgets/visuals/`. Numbers use the Orbitron font and codes use Share Tech Mono (`core/theme/app_text_styles.dart`: `digitalStyle`, `monoStyle`). Symbols, formulas and codes are wrapped in LTR `Directionality` so they read correctly in Arabic.
- **Content engine** (`core/content/`): shared by Reference and Learn, both content-driven with **no content in Dart**. All content lives in `assets/reference/` (authoring guide: `assets/reference/README.md`). It holds the loader (`data/`), models, `content_providers.dart`, `FolderScreen`/`ItemScreen` (routes `/folder/:folderId` and `/article/:itemId`, `AppRoutes.contentFolder`/`contentItem`), `ContentHomeView` (a section's home: search, favorites, folder grid, credit) and the widgets.
- **Reference** (`features/reference/`, route `/reference`) and **Learn** (`features/learn/`, route `/learn`) are each a `ContentHomeView` for one section: a folder's `section:` in `folders.yaml` (`reference` by default, or `learn`) decides where it appears. Search (`contentQueryProvider(section)`/`contentSearchProvider(section)`) and the favorites strip are per section; favorites are stored in one list.
  - `folders.yaml` lists the folders (id, icon key from `core/content/widgets/ref_icons.dart`, order, `section`, optional `credit`, `{en, ar}` title/description).
  - Each item is `items/<id>.<lang>.md`: YAML frontmatter (`folder`, `title`, `summary`, `tags`, `order`, optional `image`) plus a Markdown body. `image: images/parts/<id>.jpg` is the part photo: `PartPhoto` at the top of the article (Hero from the list's `PartThumbnail`), or a "Photo coming soon" placeholder while the file is missing (`RefItemMeta.imageExists`, checked against the AssetManifest). Quote a `summary`/`title` that contains ": ". English is required; Arabic falls back to English. Items are discovered at runtime from the `AssetManifest`, so adding or removing a file needs no code or pubspec change (only a rebuild).
  - Board pinouts (folder `pinouts`) are images in `assets/reference/images/pinout/` (JPEG, or a 256-color PNG for flat diagrams, ≤ 1600 px so labels stay readable when zoomed), not `pinout` blocks; the drawn `pinout` block remains for ICs such as the 74HC595.
  - Bodies use GFM plus typed fenced blocks: `pinout` (YAML, `dip`/`board`), `pins`, `truth`, `note`/`tip`/`warning`, and any other language → code card. `data/block_parser.dart` turns a body into `RefBlock`s; a broken block becomes an `InvalidBlock` card instead of failing the page.
  - Markdown is rendered by our own `widgets/markdown_view.dart` on top of `package:markdown`. Don't add `flutter_markdown`: it renders Material widgets. Images are `images/x.svg` (tinted for dark mode via `flutter_svg`); raster images (JPEG/PNG/GIF) render full width on white and open `ImageViewerPage` (pinch zoom) on tap. Links `[text](ref:<item-id>)` open another article.
  - Learn content: the `learn-*` folders. Their articles (`arduino-*`, `ex-*`, `prog-*`, `mcu-*`, `elec-*`, `cloud-*`, `esp32-*`) are shortened, author-free adaptations of github.com/arduino/docs-content (CC BY-SA 4.0), with images in `assets/reference/images/learn/`. The license requires the folders' `credit` line (`CreditNote`: Learn home footer, folder list, end of each article): keep it.
  - Providers (`content_providers.dart`): `referenceIndexProvider` (folders plus all frontmatter, loaded once), `referenceItemProvider(id)` (body in the current language), per-section search and persisted favorites.
- **Terminals** (`core/terminal/`): the shared chat-style serial terminal, transport-agnostic so BLE, Bluetooth Classic and future USB/MQTT terminals reuse it. `TerminalLog` turns raw byte chunks into lines (split on `\n`, partial lines flushed after 120 ms idle), caps the log at 1000 messages and throttles `onChanged` to one call per 50 ms; keep those limits, since a chatty device must not flood rebuilds or memory. `TerminalView` (message list + composer) takes `messages`, `connected` and `onSend(bytes) → Future<bool>`. Per-terminal settings (line ending, text/hex, timestamps) persist via `terminalSettingsProvider(id)`. Also here: `TerminalOptionsMenu` (nav-bar "…" menu, features add `leadingItems`), `TerminalTitle`, `ReconnectBanner`, `SetupStepsCard` (links to a Reference article) and `BluetoothStateView`. Session notifiers localize status lines with `lookupAppLocalizations(ref.read(localeProvider))`.
- **BLE core** (`core/ble/`), shared by every BLE feature. It uses `universal_ble` (BSD). Don't switch to `flutter_blue_plus`: since 2.x it needs a paid license for commercial use and phones home at build time.
  - `ble_providers.dart`: `bleAvailabilityProvider`, `bleScanProvider` (autoDispose, 20 s scan, list published every 400 ms) and `describeBleError`.
  - `BleUartLink` (`ble_uart_link.dart`): plain Dart. It connects, requests MTU 247, discovers services, picks the channel, subscribes and writes in MTU − 3 chunks. It reports `onBytes` and `onLost`.
  - `logic/uart_profiles.dart` auto-detects Nordic UART, HM-10 (FFE0/FFE1) and Microchip UART, else the first notify + write pair. The user can override it with `showChannelPicker` (Options → Data channel).
  - `BleDevicePickerScreen` is a feature's home screen: scan list, Bluetooth problem views and `SetupStepsCard`. It takes `title`, `steps`, `guideItemId` and `onOpen`.
  - A new BLE feature = a picker screen + its own autoDispose session notifier that owns a `BleUartLink`.
- **BLE Terminal** (`features/ble_terminal/`, routes `/ble` and `/ble/device/:deviceId?name=`): `bleSessionProvider(deviceId)` is autoDispose. Opening the screen connects; leaving it disconnects. Hidden on web.
- **Gamepad** (`features/gamepad/`, routes `/gamepad` and `/gamepad/device/:deviceId?name=`): a general-purpose BLE remote, BLE only, hidden on web.
  - Layouts (`GamepadLayout`, persisted in `gamepadLayoutProvider`): joystick + ABXY, D-pad + ABXY, or two joysticks. Every layout has Select/Start.
  - The pad is always LTR and sized by `LayoutBuilder`.
  - The text protocol is in `logic/gamepad_protocol.dart`: `BA1`/`BA0` for buttons and `JL:x,y`/`JR:x,y` for sticks (−100…100, up positive). It must stay in sync with the sketch in `ble-gamepad-esp32.*`.
  - `gamepadSessionProvider` queues writes one at a time: button lines are never dropped; stick lines are coalesced (latest wins, at most every 50 ms, duplicates skipped).
  - `Joystick` repaints through a `ValueNotifier` + `JoystickPainter(repaint:)`. `PadButton` uses raw pointer events so several fingers work at once.
- **Bluetooth Classic** (`features/classic_terminal/`, routes `/classic` and `/classic/device/:address?name=`), **Android only** (iOS forbids SPP): there is no Flutter package; it is our own platform channel. `android/.../BluetoothClassicHandler.kt` (method channel `electronics/bt_classic`, event channel `electronics/bt_classic/events`) lists bonded devices and opens an RFCOMM socket with the SPP UUID, falling back to channel 1 for HC-05/HC-06 firmwares that fail the SDP lookup. `MainActivity` forwards permission and activity results to it. Dart side: `classic_bluetooth.dart`. Users pair in Android settings (PIN 1234/0000); the list refreshes on app resume.
- **MQTT Terminal** (`features/mqtt_terminal/`, routes `/mqtt` and `/mqtt/device/:mac?name=`): chat with an ESP32 over the internet through an MQTT broker, using `mqtt_client`. `logic/client/mqtt_client_factory.dart` picks TCP (`MqttServerClient`, port 1883) on devices and secure WebSockets (`MqttBrowserClient`, `wss://host:8884/mqtt`) on web. The board's MAC address is its id: topics are `electronics-app/<MAC without colons>/rx` (phone → board), `/tx` (board → phone) and `/status` (retained `online`/`offline`, the board's last will); `logic/mac_address.dart` must stay in sync with the sketch in `mqtt-esp32.*`. Saved boards (`mqttDevicesProvider`) and the broker (`mqttBrokerProvider`, default public `broker.hivemq.com`, editable with the nav-bar gear) persist in prefs. The traffic is public and unencrypted; the screen and article say so (`PublicDataNote`).
- Setup guides for the terminals are Reference articles (`assets/reference/items/ble-uart-esp32.*`, `ble-gamepad-esp32.*`, `hc05-hc06.*`, `mqtt-esp32.*`, folder `bluetooth`), opened from `SetupStepsCard` and the options menu.
- **State**: Riverpod 3 (`flutter_riverpod`, hand-written providers, no codegen). Persisted settings are `Notifier`s that read prefs synchronously in `build()` (see `core/theme/theme_mode_provider.dart` and `core/localization/locale_provider.dart`).
- **Routing**: go_router via `appRouterProvider` in `core/router/app_router.dart`. Names and paths are in `AppRoutes`. Home is `/`; every other screen is a child route of home (so back navigation works) built with `pageBuilder: (c, s) => iosPage(s, const X())` (a `CupertinoPage`: native slide transition and edge swipe-back). Navigate with `context.pushNamed(AppRoutes.x)`. `rootNavigatorKey` is exported for toasts.
- **Language**: `appLanguageProvider` stores `AppLanguage.system/english/arabic`. `localeProvider` resolves it to the `Locale` actually used.
- **Shared visuals**: `ElectronicPartArt` (the animated chip, shared as a `Hero` with tag `HeroTags.appLogo` between home and settings), `PressableScale` (shrink-on-press), and `SectionHeader`, all in `core/widgets/`. Use `pageHorizontalPadding(context)` from `core/utils/responsive.dart` so content is centered with a max width on wide screens.
- **Design language: iOS (Cupertino) on every platform.** Screens are `CupertinoPageScaffold` with `AppSliverNavBar` (`core/widgets/app_sliver_nav_bar.dart`: large title that wraps onto up to 3 lines and collapses into the pinned bar; use it instead of `CupertinoSliverNavigationBar`, which is single-line and cuts long or Arabic titles) or a `CupertinoNavigationBar`. Use the native controls: `CupertinoListSection.insetGrouped`/`CupertinoListTile` (settings rows), `CupertinoSlidingSegmentedControl` (via `ModeSwitch`), `CupertinoSlider`, `CupertinoTextField`/`CupertinoSearchTextField`, `CupertinoMenuAnchor` + `CupertinoMenuItem` (pull-down menus: calculator picker, SI prefix), and `CupertinoButton(.filled/.tinted)`. Shared iOS pieces in `core/widgets/`: `AppCard` (grouped card), `AppIconButton` (44 pt icon button, optional gray circle), `AppDivider` (hairline). A nav bar already wraps its title in a `Hero`, so never put a `Hero` inside a nav bar.
- **Theme**: `AppThemeData.build(brightness, languageCode)` in `core/theme/app_theme.dart`, installed by the `AppTheme` widget (which also sets `CupertinoTheme`, `DefaultTextStyle` and `IconTheme`).
  - Colors: `AppScheme` (`core/theme/app_colors.dart`) holds iOS system colors under Material-style role names, so `context.colors.primary` is systemBlue, `surface` is the grouped background, `surfaceContainerLow` is a card, `onSurfaceVariant` is secondary label, and `outlineVariant` is the separator. `AppColors` holds the semantic extras (success/warning/info, skeleton, signal).
  - Text: `AppTextTheme` (`core/theme/app_typography.dart`) follows the iOS type scale under Material role names (`titleMedium` = Headline 17 semibold, `bodyLarge` = Body 17, …). Styles are non-null. Fonts: the system SF font on iOS/macOS, Inter (English) or Cairo (Arabic) from Google Fonts elsewhere.
  - Theme mode is `AppThemeMode` (`theme_mode_provider.dart`).
- **Responsive**: flutter_screenutil. The design size switches by width breakpoint (`ScreenType` in `core/utils/responsive.dart`: 375 / 834 / 1440 wide), so scaling stays sane on tablets and desktop. Spacing and radius tokens are raw numbers in `AppSizes`, scaled at the call site (`AppSizes.lg.w`, `AppSizes.radiusMd.r`, `AppSizes.md.verticalSpace`). Use `responsiveValue(context, mobile:, tablet:, desktop:)` for layout changes such as grid column counts. Never give cards a fixed height (`mainAxisExtent`, `childAspectRatio`, fixed `SizedBox` heights around text): text size varies with language, font and the user's text scale. For card grids use `SliverAutoGrid` (`core/widgets/sliver_auto_grid.dart`), whose rows grow to the tallest card. Text uses the iOS point sizes (never enlarged on big screens), and the system text scale is capped at 1.3 in `app.dart`.
- **Localization**: ARB files in `lib/core/localization/arb/` (`app_en.arb` is the template). Generated code goes to `lib/core/localization/generated/` (excluded from analysis). Access strings with `context.l10n.key`. Use directional APIs (`EdgeInsetsDirectional`, `BorderDirectional`, `AlignmentDirectional`) so RTL works.
- **Toasts**: `AppToast.success/error/warning/info(message, title:)` in `core/widgets/app_toast.dart`. It needs no `BuildContext`, draws into the root overlay, and shows one toast at a time. Don't use `SnackBar` or toast packages.
- **Loading/error**: for `AsyncValue`, use `AsyncValueView` (`core/widgets/async_value_view.dart`). While loading it renders the real `builder` with `skeletonData` under Skeletonizer, so give each model a static `placeholders` value for that. Errors go to `ErrorView` with a retry. The shimmer colors are set app-wide by `AppSkeletonConfig`.
- **Animations**: flutter_animate. Use the presets in `core/animations/app_animations.dart` (`.slideIn(index:)` for staggered entrances, `.popIn()`). Entrances must never start invisible: no fade-from-transparent, content is visible from the first frame and only slides or scales into place and the `AppDurations`/`AppCurves` tokens rather than ad-hoc values.
- **Icons**: `CupertinoIcons` (SF Symbols style). Use the `_fill` variant for selected/filled states (`star` / `star_fill`). Chevrons don't mirror automatically in RTL: pick left or right with `context.isRtl`.
- **Context shortcuts**: `core/extensions/context_extensions.dart` provides `context.l10n`, `.colors` (`AppScheme`), `.textTheme`, `.appColors`, `.isDark`, `.isRtl`.

## Gotchas

- UI comes from the standalone **`cupertino_ui`** package. Import `package:cupertino_ui/cupertino_ui.dart`; never import `package:flutter/material.dart`, `package:flutter/cupertino.dart` (both deprecated) or `material_ui`. There are no `Colors`/`Icons`/`Theme.of`/`Scaffold`: use `CupertinoColors`, `CupertinoIcons` and `context.colors`. For localization delegates use `GlobalCupertinoLocalizations.delegates`. Before adding a UI package, check that it doesn't render Material widgets (this is why `toastification` and `flutter_markdown` aren't used).
- The code uses Dart dot-shorthands (`.center`) and null-aware elements (`?child`). The SDK constraint is `^3.14.0`.
- Google Fonts are fetched at runtime and then cached. To support the first launch while offline, bundle the font files under `google_fonts/` as assets.
- `AppConstants.appStoreId` (used by Rate and Share) and the App Store developer URL are placeholders that must be filled in once the app is listed. `AppConstants.androidPackageId` must match the `applicationId`.
- Native splash colors in `flutter_native_splash.yaml` must match `AppPalette.splashLight/splashDark`. The splash logos in `assets/splash/` are placeholders.
