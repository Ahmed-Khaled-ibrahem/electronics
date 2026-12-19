<p align="center">
  <img src="docs/screenshots/header-en.jpg" width="100%" alt="Electronics: the electronics toolkit for makers, shown on iPhone, iPad and a foldable">
</p>

<h1 align="center">Electronics</h1>

<p align="center">
  A pocket lab for electronics makers: calculators, pinouts, Arduino lessons and wireless tools.<br>
  Designed and built with Flutter by <b>Ahmed Khaled</b>.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-3.14+-0175C2?logo=dart&logoColor=white" alt="Dart 3.14 or newer">
  <img src="https://img.shields.io/badge/State-Riverpod_3-0A6CF0" alt="State management: Riverpod 3">
  <img src="https://img.shields.io/badge/Languages-English_%7C_Arabic-0A6CF0" alt="Languages: English and Arabic">
</p>

<p align="center">
  <a href="https://apps.apple.com/app/id6847585817"><img src="https://img.shields.io/badge/Download_on_the-App_Store-000000?style=for-the-badge&logo=apple&logoColor=white" alt="Download on the App Store"></a>
  <a href="https://github.com/Ahmed-Khaled-ibrahem/electronics/releases/latest"><img src="https://img.shields.io/badge/Download-Android_APK-34A853?style=for-the-badge&logo=android&logoColor=white" alt="Download the Android APK"></a>
</p>

<p align="center">
  <a href="#screenshots">Screenshots</a> ·
  <a href="#features">Features</a> ·
  <a href="#engineering-highlights">Engineering</a> ·
  <a href="#getting-started">Getting started</a> ·
  <a href="#contact">Contact</a>
</p>

| 23 | 107 | 4 | 2 |
|:---:|:---:|:---:|:---:|
| calculators | articles and lessons | wireless tools | languages, with full RTL |

## Screenshots

### iPhone

<p align="center">
  <img src="docs/screenshots/iphone-en-01_home.jpg" width="32%" alt="Home screen">
  <img src="docs/screenshots/iphone-en-02_calc.jpg" width="32%" alt="Resistor color calculator">
  <img src="docs/screenshots/iphone-en-04_learn.jpg" width="32%" alt="Arduino lessons">
</p>

<p align="center">
  <img src="docs/screenshots/iphone-en-05_refs.jpg" width="32%" alt="Arduino Uno pinout">
  <img src="docs/screenshots/iphone-en-06_code.jpg" width="32%" alt="Arduino code example">
  <img src="docs/screenshots/iphone-en-07_mqtt.jpg" width="32%" alt="Adding a board to the MQTT terminal">
</p>

<p align="center">
  <img src="docs/screenshots/iphone-en-03_calc_dark.jpg" width="32%" alt="RC time constant calculator in dark mode">
  <img src="docs/screenshots/iphone-en-08_refs_dark.jpg" width="32%" alt="Reference library in dark mode">
  <img src="docs/screenshots/iphone-en-09_home_dark.jpg" width="32%" alt="Home screen in dark mode">
</p>

### iPad

<p align="center">
  <img src="docs/screenshots/ipad-en-02_calc.jpg" width="32%" alt="SMD resistor calculator on iPad">
  <img src="docs/screenshots/ipad-en-05_refs.jpg" width="32%" alt="Arduino Uno pinout on iPad">
  <img src="docs/screenshots/ipad-en-09_home_dark.jpg" width="32%" alt="Home screen in dark mode on iPad">
</p>

### Foldable

<p align="center">
  <img src="docs/screenshots/duo-en-02_calc.jpg" width="32%" alt="Current divider calculator on a foldable">
  <img src="docs/screenshots/duo-en-06_code.jpg" width="32%" alt="MPU6050 code example on a foldable">
  <img src="docs/screenshots/duo-en-08_learn_dark.jpg" width="32%" alt="Lessons in dark mode on a foldable">
</p>

### Arabic and right-to-left

The whole interface mirrors for Arabic, while formulas, symbols and code stay left-to-right.

<p align="center">
  <img src="docs/screenshots/header-ar.jpg" width="100%" alt="The app in Arabic">
</p>

<p align="center">
  <img src="docs/screenshots/iphone-ar-01_home.jpg" width="24%" alt="Home screen in Arabic">
  <img src="docs/screenshots/iphone-ar-02_calc.jpg" width="24%" alt="Calculator in Arabic">
  <img src="docs/screenshots/iphone-ar-05_refs.jpg" width="24%" alt="Pinout article in Arabic">
  <img src="docs/screenshots/iphone-ar-09_home_dark.jpg" width="24%" alt="Home screen in Arabic, dark mode">
</p>

## Features

### 🧮 Calculators

23 calculators that accept values the way you write them (`4k7`, `100n`) and work offline.

| Group | Calculators |
|---|---|
| Basics | Ohm's law, resistor power, series & parallel, voltage divider, current divider, LED resistor |
| Part codes | Resistor colors, SMD resistor, capacitor code |
| Circuits | RC / RL time constant, RC / RL filter, LC resonance, 555 timer, op-amp gain, Zener regulator |
| Power and wiring | Battery life, battery pack, wire gauge, wire size |
| Signals and conversion | Decibels, wavelength, unit converter, number base |

### 📖 Reference

60 articles with search and favorites:

- **Boards:** pinouts for Arduino Uno, Nano and Mega, ESP32, ESP8266 and Raspberry Pi
- **Parts:** components, common ICs, logic gates and schematic symbols
- **Hardware:** sensors, displays, motor drivers, relays and servos, with wiring and code
- **Communication:** I2C, SPI and UART, plus setup guides for the wireless tools below

### 💡 Learn

47 short lessons adapted from the Arduino documentation: first sketches, programming basics, analog and sensors, electronics basics, Arduino Cloud and the Nano ESP32.

### 📡 Wireless tools

| Tool | What it does | Platforms |
|---|---|---|
| **BLE Terminal** | Chat with ESP32, HM-10 and other BLE serial devices, as text or hex | All except web |
| **Gamepad** | Joystick, D-pad and button remote over BLE for robots, cars and other projects | All except web |
| **Bluetooth Classic** | Serial terminal for HC-05 / HC-06 modules | Android only |
| **MQTT Terminal** | Reach an ESP32 over the internet through an MQTT broker | All |

> [!WARNING]
> The MQTT Terminal uses a public broker by default, so anyone can read its messages. Don't send passwords or private data. You can set your own broker in the app.

### Across the app

- English and Arabic, with full right-to-left support
- Light, dark and system themes
- Calculators and articles are stored on the device; fonts are downloaded on first launch
- Layouts for phones, tablets and desktop

## Engineering highlights

- **Native Bluetooth Classic:** a custom Kotlin platform channel opens the RFCOMM socket, with a fallback for HC-05 / HC-06 modules that fail the service lookup.
- **One terminal, several transports:** BLE, Bluetooth Classic and MQTT share the same terminal UI and log. Updates are throttled and the log is capped, so a chatty device can't flood the app.
- **Responsive gamepad:** multi-touch controls, with writes sent one at a time. Button presses are never dropped, and only the latest joystick position is sent.
- **Content without code:** articles are Markdown files found at runtime and drawn by a custom renderer with pinouts, truth tables and code cards.
- **Smooth animation:** continuous animations repaint through `CustomPainter` inside a `RepaintBoundary`, without rebuilding widgets.
- **Adaptive layout:** card grids grow with their text, so long translations and larger font sizes fit on phones, foldables, tablets and desktop.
- **Simple architecture:** feature-first folders, Riverpod for state, `go_router` for navigation, and no layers without a purpose.

## Getting started

You need a Flutter SDK that includes **Dart 3.14 or newer**. Flutter 3.50.1 (stable) works.

```sh
flutter pub get
flutter run
```

To test Bluetooth, use a real device. The BLE, gamepad, HC-05 / HC-06 and MQTT guides in **Reference → Bluetooth & internet** explain how to set up the hardware.

### Useful commands

| Command | When to use it |
|---|---|
| `flutter analyze` | Check the code |
| `dart format .` | Format the code |
| `flutter gen-l10n` | After editing the translation (ARB) files |
| `dart run tool/build_content_index.dart` | After adding or removing articles, or editing their frontmatter |
| `dart run flutter_native_splash:create` | After editing `flutter_native_splash.yaml` |

## Project structure

```
lib/
  core/            Shared code: theme, routing, localization, content engine,
                   BLE, terminal UI, error reporting, common widgets
  features/        One folder per feature
    home/  calculators/  reference/  learn/  settings/
    ble_terminal/  classic_terminal/  mqtt_terminal/  gamepad/
assets/reference/  All Reference and Learn content (Markdown and images)
tool/              Content index generator
```

Features import from `core/`, never from each other.

### Main packages

| Purpose | Package |
|---|---|
| UI | `cupertino_ui`, `flutter_animate`, `flutter_screenutil` |
| State and routing | `flutter_riverpod`, `go_router` |
| Storage | `shared_preferences` |
| Connectivity | `universal_ble`, `mqtt_client`, and our own Android channel for Bluetooth Classic |
| Content | `markdown`, `yaml`, `flutter_svg` |
| Error reporting | `sentry_flutter` |

## Adding content

Articles are Markdown files in `assets/reference/items/`, named `<id>.en.md` and `<id>.ar.md`. English is required, and Arabic falls back to it. New articles need no Dart changes. The [authoring guide](assets/reference/README.md) covers the format.

## Error reporting

Release and profile builds send crash reports to Sentry, without personal data or screenshots. Debug builds send nothing by default. If you build your own copy, use your own Sentry project:

```sh
flutter build apk --dart-define=SENTRY_DSN=<your-dsn>
```

## Privacy

See the Privacy Policy in [English](docs/privacy.md) or [Arabic](docs/privacy-ar.md).

## Credits

The Learn lessons are shortened and edited from the [Arduino Documentation](https://github.com/arduino/docs-content), licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). The adapted lessons remain under the same license.

## Contact

I'm **Ahmed Khaled**, the Flutter developer behind this app. Want to talk about a project?

- Email: [Ahmedkhaledibrahem@gmail.com](mailto:Ahmedkhaledibrahem@gmail.com)
- App Store: [developer page](https://apps.apple.com/developer/id6847585819)
- GitHub: [Ahmed-Khaled-ibrahem](https://github.com/Ahmed-Khaled-ibrahem)
