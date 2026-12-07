---
folder: protocols
title: I2C
summary: Two wires, many devices, each with its own address
tags: [protocol, i2c, twi, bus]
order: 1
---
## In one sentence
A **controller** (your microcontroller) talks to many **target** devices over two shared wires, calling each one by a 7-bit **address**.

## Wires
```pins
SDA: Serial data, bidirectional
SCL: Serial clock, driven by the controller
GND: A common ground is required
```

## How a transfer looks
1. **Start**: SDA goes LOW while SCL is HIGH.
2. The controller sends the **address** plus a read/write bit.
3. The addressed device answers with **ACK** (pulls SDA LOW).
4. Data bytes follow, each one acknowledged.
5. **Stop**: SDA goes HIGH while SCL is HIGH.

## Speeds
| Mode | Clock |
|---|---|
| Standard | 100 kHz |
| Fast | 400 kHz |
| Fast-mode Plus | 1 MHz |

```note
Both lines are **open-drain** and need pull-up resistors (2.2–10 kΩ) to VCC. Most breakout modules already have them. With many modules, the combined pull-ups can get too strong, so remove some.
```

## Find connected devices
```cpp
#include <Wire.h>

void setup() {
  Serial.begin(115200);
  Wire.begin();
  for (uint8_t addr = 1; addr < 127; addr++) {
    Wire.beginTransmission(addr);
    if (Wire.endTransmission() == 0) {
      Serial.print("Found device at 0x");
      Serial.println(addr, HEX);
    }
  }
}

void loop() {}
```

## Common addresses
| Device | Address |
|---|---|
| SSD1306 OLED | 0x3C / 0x3D |
| MPU6050 | 0x68 / 0x69 |
| BME280 / BMP280 | 0x76 / 0x77 |
| PCF8574 LCD backpack | 0x27 / 0x3F |
| DS3231 RTC | 0x68 |
