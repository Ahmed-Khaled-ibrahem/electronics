---
folder: pinouts
title: ESP32-S (38-pin DevKitC)
summary: ESP-WROOM-32 board with all 38 pins broken out, Wi-Fi + Bluetooth, 3.3 V logic
tags: [esp32, esp32-s, devkitc, wroom, wifi, bluetooth, board, 3v3]
order: 5
---
The 38-pin board, sold as **ESP32-S**, ESP32 DevKitC or NodeMCU-32S. It has the same ESP-WROOM-32 chip as the 30-pin [ESP32 DevKit V1](ref:esp32), with every pin brought out, including the flash pins you must not use.

![ESP32-S 38-pin pinout](images/pinout/esp32-s.jpg)

Tap the diagram to zoom in. The diagram writes "GIOP": read it as **GPIO**.

## Specifications
| Item | Value |
|---|---|
| Chip | ESP32 (ESP-WROOM-32), dual-core, 240 MHz |
| Memory | 520 KB RAM, 4 MB flash |
| Wireless | Wi-Fi 802.11 b/g/n, Bluetooth 4.2 + BLE |
| Logic level | **3.3 V** (pins are not 5 V tolerant) |
| Power | 5 V over micro-USB or Vin, or 3.3 V on the 3.3V pin |
| Analog | 18 ADC channels (12-bit), 2 DAC outputs |
| Touch | 10 capacitive touch pins |
| USB chip | CP2102 or CH340 (install its driver if no port appears) |

In the Arduino IDE choose the board **ESP32 Dev Module**.

## Good to know
```pins
GPIO6–11: Connected to the onboard flash (FLASH D0–D3, CK, CMD): never use them
GPIO34, 35, 36, 39: Input only, with no internal pull-up or pull-down
GPIO21 / 22: Default I2C SDA / SCL
GPIO23/19/18/5: Default SPI (VSPI): MOSI, MISO, SCK, SS
GPIO1 / 3: TX0 / RX0, used by USB upload and the Serial Monitor
GPIO16 / 17: RX2 / TX2: a free hardware serial port (Serial2)
GPIO25 / 26: 8-bit DAC outputs
GPIO0, 2, 5, 12, 15: Strapping pins: they affect boot, avoid pull resistors on them
```

```note
**ADC2** pins (GPIO0, 2, 4, 12–15, 25–27) can't be read while Wi-Fi is on. With Wi-Fi, use the ADC1 pins GPIO32–39.
```

```warning
If uploading fails with "Failed to connect", hold the **IO0 (BOOT)** button while the upload starts, then release it.
```

## Code (Arduino): touch sensor
Touch a wire connected to GPIO4 (TOUCH0) and the reading drops.

```cpp
const int TOUCH_PIN = 4;     // TOUCH0
const int THRESHOLD = 30;    // tune: print the values first

void setup() {
  Serial.begin(115200);
}

void loop() {
  int value = touchRead(TOUCH_PIN);
  Serial.print(value);
  Serial.println(value < THRESHOLD ? "  touched" : "");
  delay(200);
}
```

```tip
The 38-pin board is wider than the 30-pin one and covers both rows of a single breadboard. Use two breadboards side by side, or a breakout base.
```
