---
folder: pinouts
title: ESP32 DevKit V1
summary: Dual-core Wi-Fi + Bluetooth board, 3.3 V logic (30-pin version)
tags: [esp32, wifi, bluetooth, board, 3v3]
order: 4
---
The 30-pin DOIT DevKit V1, the most common ESP32 board. Use the GPIO numbers in code.

![ESP32 DevKit V1 pinout](images/pinout/esp32-devkit-v1.png)

Tap the diagram to zoom in.

## Good to know
```pins
GPIO34–39: Input only, with no internal pull-up or pull-down
GPIO21 / 22: Default I2C SDA / SCL (any pin can be remapped)
GPIO23/19/18/5: Default SPI (VSPI): MOSI, MISO, SCK, SS
GPIO25 / 26: 8-bit DAC outputs
GPIO0, 2, 5, 12, 15: Strapping pins: affect boot mode, careful with pull resistors
GPIO6–11: Used by the onboard flash: do not use
```

```warning
The ESP32 is a **3.3 V** chip and its pins are **not 5 V tolerant**. Use a level shifter or a voltage divider for 5 V signals (for example the HC-SR04 echo pin).
```

```note
**ADC2** pins (GPIO0, 2, 4, 12–15, 25–27) can't be read while Wi-Fi is on. For analog readings with Wi-Fi, use the ADC1 pins GPIO32–39.
```

```cpp
// PWM on any pin with the LEDC API (Arduino-ESP32 core 3.x)
const int ledPin = 2;

void setup() {
  ledcAttach(ledPin, 5000, 8); // 5 kHz, 8-bit
}

void loop() {
  for (int d = 0; d <= 255; d++) { ledcWrite(ledPin, d); delay(5); }
}
```
