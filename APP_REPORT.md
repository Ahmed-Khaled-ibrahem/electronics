# Electronics: App Review and Roadmap Report

*Written on 2026-12-10 from a read of the code (about 190 Dart files, 17k lines), the content and the platform configuration. The app was not run for this report, so items marked **verify** need a quick check on a device.*

---

## 1. Where the app stands today

| Area | What exists | Quality |
|---|---|---|
| **Calculators** | 14 calculators (Ohm's law, LED resistor, divider, series/parallel, resistor colors, SMD and capacitor codes, 555, op-amp, RC time constant, battery life, wire gauge, number bases, unit converter) with animated part drawings | Strong. Pure math is in `logic/`, pages are built lazily and their tickers pause when hidden |
| **Reference** | 38 articles × EN/AR: pinouts, components, sensors, symbols, logic gates, ICs, protocols, Bluetooth setup | Strong. Content-driven, offline, renders its own blocks (pinout, truth table, pins) |
| **Learn** | 47 beginner lessons × EN/AR in 7 chapters, 90 images, offline | New. No progress tracking or lesson-to-lesson navigation yet |
| **BLE terminal** | Scan, auto-detect UART profile, MTU chunking, channel picker | Good. Throttled scan list and log |
| **Bluetooth Classic** | Android SPP through its own platform channel | Good. Android only, as intended |
| **MQTT terminal** | ESP32 by MAC, presence (last will), editable broker, web support | Good. Public broker, QoS 0 |
| **Settings** | Theme, language, version, contact | Done |
| **Cross-cutting** | iOS design everywhere, RTL, dark mode, favorites, search, toasts, skeletons | Consistent and clean |

**Architecture verdict:** the codebase is in good shape. It is modular, has consistent naming and is documented in `CLAUDE.md`. Performance-sensitive spots (terminal log, BLE scan list, calculator stack) are already throttled or cached. `flutter analyze` is clean. The biggest gaps are **release readiness** and **visibility into crashes**, not code quality.

---

## 2. Features you can add, from easiest to hardest

Estimates assume one developer who knows this codebase. **S** ≤ 1 day · **M** 2–5 days · **L** 1–2 weeks · **XL** 3+ weeks.

### 2.1 Easy (S): mostly content or small UI, no new packages

| # | Feature | Why it's worth it | Notes |
|---|---|---|---|
| 1 | **More calculators**: power and resistor wattage (P = VI, I²R), RC/RL filter cutoff, LC resonance, Zener regulator, battery pack series/parallel, wire voltage drop (reuses AWG), dB ⇄ ratio, frequency ⇄ wavelength, current divider | Each is one `CalculatorType` + one page; users come back for calculators | Follow the 3-step recipe in `CLAUDE.md` |
| 2 | **Copy or share a calculator result** | Users paste values into notes or chats | Button in `ResultPanel` |
| 3 | **Recent and favorite calculators** at the top of the selector | Fewer taps for daily use | Store in prefs like reference favorites |
| 4 | **Learn: previous/next lesson buttons** at the end of each article | Turns the folders into a guided course | Use `itemsIn(folder)` order |
| 5 | **Learn: progress tracking** (✓ on read lessons, "4/11" on folder cards) | Motivation, and users see what is left | A `Set<String>` in prefs |
| 6 | **Terminal log actions**: copy all, share as `.txt`, clear | Debugging sessions are lost when the screen closes | `share_plus` (check it renders no Material UI) or the clipboard |
| 7 | **Terminal quick-command buttons** (saved macros such as `LED ON`, `STATUS?`) | Much faster than typing on a phone | Per-terminal list in prefs |
| 8 | **More Reference and Learn content**: more sensors (DS18B20, BMP280, PIR, soil moisture), displays (I2C LCD, OLED SSD1306), motor drivers (L298N, A4988), relays, RTC | No code needed: Markdown files only | The best value per hour |
| 9 | **Haptic feedback** on presses and toggles | Feels more native on iOS | `HapticFeedback.selectionClick()` in `PressableScale` |
| 10 | **"Rate the app" and "Share the app"** rows in Settings | Growth | `url_launcher` already exists |

### 2.2 Medium (M): new screens or modest platform work

| # | Feature | Why | Notes |
|---|---|---|---|
| 11 | **Global search from Home** across calculators, Reference and Learn | One place to find anything | The content search is per section; combine with `CalculatorType` titles |
| 12 | **Serial plotter in the terminals**: numbers received (`23.5` or `t:23.5,h:40`) drawn as live lines | The most-requested Arduino IDE feature, missing on phones | `CustomPainter` + ring buffer; repaint through a `Listenable`, not `setState` |
| 13 | **Bluetooth gamepad / robot remote**: joystick and buttons that send configurable bytes over BLE, Classic or MQTT | Very popular with robot-car builders | Reuses the terminal transports' `send()` |
| 14 | **Learn quizzes** (3–5 questions per chapter, written in Markdown as a new `quiz` fenced block) | Reinforces lessons; gives an "achievement" feel | A new `RefBlock` type + widget |
| 15 | **BLE GATT explorer**: list every service/characteristic, read, write, subscribe | Useful beyond UART devices (sensors, beacons) | `universal_ble` already supports it |
| 16 | **Auto-reconnect** for BLE and MQTT (with backoff and a "Reconnecting…" banner) | Phones drop links when the screen locks | MQTT: `autoReconnect = true` + resubscribe; BLE: retry `connect()` |
| 17 | **Component inventory** (roadmap): parts, quantity, location, low-stock flag | Listed in the README roadmap | A JSON file or `shared_preferences` is enough at first; move to a database later |
| 18 | **Projects + BOM + cost** (roadmap): a project links parts from the inventory and totals the cost | Pairs naturally with the inventory | Builds on #17 |
| 19 | **Shopping list** (roadmap) generated from BOM shortages, with store links | Closes the loop | Builds on #17/#18 |
| 20 | **Code snippet library** (ready sketches: DHT22 → serial, relay with button, MQTT sensor…) with a copy button | Beginners copy and paste | Could be a Reference folder; no code changes |
| 21 | **Tablet and desktop split view** for Reference, Learn and calculators (list on the left, detail on the right) | The app runs on iPad/macOS/Windows but uses phone layouts | `responsiveValue` exists; use a two-pane layout ≥ 834 pt |
| 22 | **LAN terminal** (TCP or WebSocket to an ESP32 on the same Wi-Fi, mDNS discovery of `esp32.local`) | Faster than MQTT and private | `dart:io` sockets; mDNS needs a package |

### 2.3 Hard (L): new platforms, heavier UI or protocols

| # | Feature | Why | Notes |
|---|---|---|---|
| 23 | **USB serial terminal** (Android USB-OTG, desktop serial ports, Web Serial in browsers) | Talk to an Arduino with a cable, no Bluetooth module | Three implementations behind the existing transport-agnostic `TerminalView` |
| 24 | **MQTT dashboard builder**: drag gauges, switches and charts bound to topics | A personal Arduino-Cloud-like screen | The layout editor is the hard part |
| 25 | **Pinout explorer for many boards** with tap-a-pin details and filters (PWM / ADC / I2C) | Extends the existing `pinout` block into a tool | Mostly content + one interactive widget |
| 26 | **Circuit / breadboard checker**: simple DC solver for resistor networks, LEDs and dividers | Teaches Ohm's law visually | A small nodal-analysis solver; the UI is the work |
| 27 | **ESP32 / Arduino firmware flashing from the phone** (esptool protocol over USB) | "Install the sketch" without a PC | Builds on #23; protocol work and risk of bricking |

### 2.4 Very hard (XL): needs a backend, AI or ML

| # | Feature | Why | Notes |
|---|---|---|---|
| 28 | **AI assistant** (roadmap): "Why isn't my LED turning on?" | Biggest differentiator | Needs a **backend proxy** (never ship an API key in the app), usage limits, cost control, and streaming chat UI in Cupertino style. The Reference/Learn Markdown can be passed as grounding context |
| 29 | **AI code generator** (roadmap): describe the project, get an Arduino sketch | Natural follow-up to #28 | Same backend; show the output in the existing `CodeCard` |
| 30 | **Circuit photo debugger** (roadmap): photograph a breadboard and get suggestions | Wow factor | Vision model through the backend; results are uncertain, so phrase them as suggestions |
| 31 | **Datasheet summarizer** (roadmap): upload a PDF, get pinout, limits and a typical circuit | Saves a lot of reading | PDF upload + backend; mind file sizes and costs |
| 32 | **Account and cloud sync** of favorites, progress, inventory and projects | Users switch phones | Auth + database + privacy policy |
| 33 | **Community** (roadmap): share projects, comments | Retention | Moderation, reporting, abuse handling: the most expensive feature to run |
| 34 | **Resistor color scanner** with the camera | Fun and practical | On-device ML or a vision API; lighting makes it unreliable |

**Suggested order:** finish the quick wins (1–10) → serial plotter (12) and gamepad (13), which make the app unique among phone tools → inventory/projects (17–19) from the roadmap → USB serial (23) → AI features (28+) once you have a backend.

---

## 3. What to improve in the current version

### 3.1 Must fix before release (stability and store readiness)

| Priority | Problem | Where | Fix |
|---|---|---|---|
| 🔴 High | **Android release builds are signed with the debug key** | `android/app/build.gradle.kts:36` | Create an upload keystore and a `release` signing config (keep `key.properties` out of git) |
| 🔴 High | **No crash reporting or global error handlers**: crashes in users' hands are invisible | `main.dart` | Set `FlutterError.onError` and `PlatformDispatcher.instance.onError`; add Sentry or Firebase Crashlytics |
| 🔴 High | **Placeholder store URL** `id0000000000` | `core/constants/app_constants.dart` | Fill in after creating the App Store account (`CLAUDE.md` already flags this) |
| 🟠 Medium | **Splash logos are placeholders** | `assets/splash/` | Replace and re-run `flutter_native_splash:create` |
| 🟠 Medium | **Google Fonts are downloaded at runtime**: first launch offline shows fallback fonts, and startup waits up to 600 ms for them | `app.dart`, no `google_fonts/` folder | Bundle Inter and Cairo under `google_fonts/`, and set `GoogleFonts.config.allowRuntimeFetching = false` in release |
| 🟠 Medium | `flutter_launcher_icons` is a build tool but sits in `dependencies` | `pubspec.yaml` | Move it to `dev_dependencies` (keep `flutter_native_splash` in dependencies: `main.dart` uses it at runtime) |
| 🟢 Low | Packages have newer versions available (`flutter pub get` reports outdated) | `pubspec.yaml` | Run `flutter pub outdated` and update in small steps |
| 🟢 Low | Version is still `1.0.0+1` | `pubspec.yaml` | Bump the build number for every store upload |

### 3.2 Connection stability (terminals)

| Problem | Effect | Fix |
|---|---|---|
| **No automatic reconnect** (BLE and MQTT). A lost link shows a banner and waits for the user | Locking the phone or walking away ends the session | Retry with backoff (1 s, 2 s, 5 s, 10 s…), resubscribe on success, and stop after N tries |
| **MQTT uses QoS 0** | Messages sent while the link flickers are silently lost | Offer QoS 1 for commands; keep QoS 0 for high-rate sensor data |
| **MQTT on devices is plain TCP 1883**; the public broker is readable by anyone | Privacy (the screen already warns about this) | Add TLS (port 8883) and optional username/password to the broker sheet |
| **BLE writes without response are sent back to back** | Long messages can be dropped by HM-10-type modules | Add a short delay between chunks, or prefer write-with-response when the characteristic supports it |
| **The terminal log disappears when you leave the screen** (providers are `autoDispose`) | Debug output is lost | Offer export (feature #6) or keep the last session in memory |
| **Permissions denied permanently** (Android 12+ Bluetooth, iOS) | The user is stuck | When permission is permanently denied, show an "Open Settings" button |

### 3.3 Performance

Already done well: the terminal log is capped (1000 lines) and throttled (50 ms), the BLE scan list is throttled (400 ms), hidden calculator pages have their tickers turned off, painters repaint through listenables, and long articles are parsed in an isolate.

| Item | Detail | Suggestion |
|---|---|---|
| **Endless home animations** (`WelcomeLogo`, `ElectronicPartArt` call `repeat()`) | **Verify** with the DevTools performance overlay that they stop while another screen covers Home. If they keep ticking, they cost battery on every screen | Wrap them in `TickerMode(enabled: ModalRoute.of(context)?.isCurrent ?? true)` |
| **Content index reads every Markdown file at first open** (85 EN + 85 AR today) | Fine now; first-open time grows with every article | Generate a small `index.json` (frontmatter only) with a script before build, or load only the English frontmatter first |
| **Learn images decoded at full size** (up to 900 px each) | Memory spikes on long articles on low-end Android phones | Pass `cacheWidth` (layout width × device pixel ratio) to `Image.asset` in `RefImage` |
| **Calculator pages rebuild the whole page with `setState` per keystroke** | Acceptable today; the largest pages are about 300–350 lines | If a page grows, move results into small widgets that listen to a `ValueNotifier` |
| **Root rebuild on window resize** (`ScreenUtilInit` keyed on screen size) | Only noticeable when resizing desktop windows | Acceptable; document it |

### 3.4 Error handling and code health

| Item | Suggestion |
|---|---|
| Errors are handled locally (try/catch in providers, `ErrorView` with retry, `InvalidBlock` for broken content), but nothing is reported | Route caught errors to the crash reporter too (non-fatal events) |
| There are no tests (by project rule) | Compensate with **stricter lints** (for example `prefer_final_locals`, `unawaited_futures`, `avoid_dynamic_calls`, `always_declare_return_types`) and a **content check script** (`tool/check_content.dart`). The script would validate frontmatter, that every `ref:` link and image exists, and that EN/AR pairs are complete. It is not a test, just a linter for the `assets/` folder, and the same checks were run by hand for the Learn content |
| Content and Dart can drift (for example a renamed item id breaks `ref:` links and terminal "setup guide" links) | Run the content check above in CI or as a pre-commit hook |
| A CI pipeline does not exist | GitHub Actions: `flutter analyze`, `dart format --set-exit-if-changed`, the content check, and debug builds for Android/iOS/web |

### 3.5 Design and UX

| Area | Suggestion |
|---|---|
| **Home** | With 6 tiles (Calculators, Learn, Reference, BLE, Classic, MQTT), group them into sections such as **Tools**, **Learn & Reference** and **Connect** before adding more |
| **Learn** | Progress, next/previous and quizzes (features #4, #5, #14); a "Start here" call to action for first-time users; estimated reading time on lesson rows |
| **Articles** | A table of contents for long articles (multimeter, quick reference), a text-size control, and "Copy code" always visible on code cards |
| **Images in dark mode** | Circuit images sit on bright white cards. Slightly dimming them (about 90 % brightness) or using an off-white background in dark mode is easier on the eyes |
| **Terminals** | A first-time explanation screen (what to upload to the board, linking to the setup article), plus macros (#7) and a plotter (#12) |
| **Accessibility** | Add `Semantics` labels to the animated painters (resistor bands, scope, divider schematic); check contrast of secondary text in dark mode. Text scale is capped at 1.3: consider allowing more on article screens, which reflow well |
| **Large screens** | Two-pane layouts on iPad/macOS (feature #21); today wide screens show a centered phone column |
| **Feedback** | Haptics (#9); a confirmation toast when a favorite is added |
| **Onboarding** | Two or three intro cards on first launch (pick language, explain sections), then never again |

---

## 4. Release checklist (short version)

- [ ] Android release keystore + signing config
- [ ] Crash reporting + global error handlers
- [ ] Real App Store developer URL and contact details
- [ ] Final app icon and splash logos (light and dark)
- [ ] Bundled Google Fonts (offline first launch)
- [ ] Privacy policy (needed for Bluetooth permissions and any future analytics/AI)
- [ ] Store listing texts in English and Arabic, screenshots in both languages and both themes
- [ ] Test on a low-end Android phone (BLE, Classic, MQTT, Learn images) and an iPhone (BLE, RTL)
- [ ] Bump the version/build number in `pubspec.yaml`

---

## 5. Summary

The app's foundation is solid: a clean architecture, a consistent iOS design, full Arabic/RTL support and offline content. The next steps, in order:

1. **Release readiness** (section 3.1): about 1–2 days.
2. **Quick wins** (features 1–10): a week of small, visible improvements.
3. **Stability of connections** (section 3.2) together with the **serial plotter** and **gamepad**, which set the app apart from other electronics apps.
4. The **roadmap items** (inventory, projects, then AI with a proper backend).
