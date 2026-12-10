---
folder: displays
title: OLED display SSD1306 (0.96" and 0.91")
summary: Small, sharp graphic display, 128×64 or 128×32 pixels, over I2C or SPI
tags: [display, oled, ssd1306, i2c, spi, graphics]
order: 2
image: images/parts/oled-ssd1306.jpg
---
## What it is
An OLED has pixels that make their own light: no backlight, deep black and readable from any angle. You draw text, shapes and bitmaps.

## Versions
| Size | Pixels | Interface | Notes |
|---|---|---|---|
| **0.96"** | 128 × 64 | I2C (4 pins) or SPI (7 pins) | The most common |
| **0.91"** | 128 × 32 | I2C | Long and thin |
| 1.3" | 128 × 64 | I2C or SPI | Often an **SH1106** chip: use a SH1106 library |

```note
"Two-color" modules are not really two-color: the **top 16 rows are yellow** and the rest blue, fixed by the glass.
```

## Specs
| Item | Value |
|---|---|
| Supply | 3.3–5 V (modules have a regulator) |
| I2C address | **0x3C** (some 0x3D, set by a resistor on the back) |
| Current | about 10–20 mA, depends on how many pixels are on |

## Wiring (I2C)
```pins
GND: GND
VCC: 3.3 V or 5 V
SCL: SCL (A5 on Uno, GPIO 22 on ESP32)
SDA: SDA (A4 on Uno, GPIO 21 on ESP32)
```

## Code (Arduino)
Install **Adafruit SSD1306** and **Adafruit GFX Library** from the Library Manager.

```cpp
#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>

#define WIDTH 128
#define HEIGHT 64   // 32 for the 0.91" display

Adafruit_SSD1306 display(WIDTH, HEIGHT, &Wire, -1);

void setup() {
  Serial.begin(9600);
  if (!display.begin(SSD1306_SWITCHCAPVCC, 0x3C)) {
    Serial.println("SSD1306 not found");
    while (true) delay(10);
  }
  display.clearDisplay();
  display.setTextColor(SSD1306_WHITE);
  display.setTextSize(2);
  display.setCursor(0, 0);
  display.println("Hello!");
  display.setTextSize(1);
  display.println("OLED 128x64");
  display.drawRect(0, 40, 128, 24, SSD1306_WHITE);
  display.display(); // nothing appears until you call this
}

void loop() {
  display.fillRect(2, 42, 124, 20, SSD1306_BLACK);
  display.fillRect(2, 42, (millis() / 50) % 124, 20, SSD1306_WHITE);
  display.display();
  delay(30);
}
```

```warning
The library keeps a 1 KB copy of the screen in RAM. On an Arduino Uno (2 KB RAM) that leaves little for your program: if it crashes or the display stays blank, use a board with more RAM or the lighter **U8g2** library in page mode.
```

```tip
Static images left on for months fade those pixels (burn-in). Turn the display off or move the content when idle.
```
