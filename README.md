# Electronics

A pocket toolkit for electronics makers, students and hobbyists: calculators, a parts and pinout reference, Arduino lessons, and wireless tools for talking to your own boards.

Built with Flutter, in English and Arabic, with an iOS look on every platform.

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

Developed by **Ahmed Khaled**.
