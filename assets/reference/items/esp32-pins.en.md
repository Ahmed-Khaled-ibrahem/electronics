---
folder: learn-esp32
title: Nano ESP32 pins
summary: Pin numbering, the GPIO map, analog and PWM
tags: [esp32, nano esp32, pins, gpio, pinout, adc, pwm]
order: 2
---
The Nano ESP32 has the same pin layout as every Nano board, so your old Nano projects fit. But the ESP32-S3 chip numbers its pins differently (**GPIO** numbers), so there are two ways to name a pin.

![Nano ESP32 pinout](images/learn/esp32-pinout.jpg)

## Pin numbering
In **Tools > Pin Numbering** choose:
- **By Arduino pin (default)**: use the number printed on the board. `pinMode(2, OUTPUT)` is D2. Best for Arduino examples and code from other Nano boards.
- **By GPIO number (legacy)**: use the chip's numbers. D2 is then `5`. Some ESP32 libraries (FastLED, OneWire, ESP32Servo) need this mode.

![Changing the pin numbering](images/learn/esp32-pin-config.jpg)

```tip
Write `D2`, `D13`, `A0` instead of bare numbers: these labels point to the right pin in **both** modes.
```

## Pin map
| Nano | GPIO | Nano | GPIO |
|---|---|---|---|
| D0 (TX) | 44 | A0 | 1 |
| D1 (RX) | 43 | A1 | 2 |
| D2 | 5 | A2 | 3 |
| D3 | 6 | A3 | 4 |
| D4 | 7 | A4 (SDA) | 11 |
| D5 | 8 | A5 (SCL) | 12 |
| D6 | 9 | A6 | 13 |
| D7 | 10 | A7 | 14 |
| D8 | 17 | BOOT0 | 46 |
| D9 | 18 | BOOT1 | 0 |
| D10 | 21 | | |
| D11 (COPI) | 38 | | |
| D12 (CIPO) | 47 | | |
| D13 (SCK, LED) | 48 | | |

## Buses
- **I2C**: A4 = SDA, A5 = SCL
- **SPI**: D11 = COPI, D12 = CIPO, D13 = SCK, D10 = CS
- **UART**: D0 = TX, D1 = RX (`Serial0`). `Serial` is the USB connection.

## Analog
8 analog inputs (A0–A7) with **12-bit** resolution: `analogRead()` returns **0–4095** for 0–3.3 V.

```warning
A4–A7 use the chip's ADC2, which Wi-Fi also uses. When Wi-Fi is on, read analog sensors on **A0–A3**.
```

## PWM
`analogWrite()` works on **every** digital and analog pin, but at most **5** PWM outputs can run at the same time.
