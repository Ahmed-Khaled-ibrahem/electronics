---
folder: displays
title: I2C character LCD (16×2, 20×4 and other sizes)
summary: "HD44780 text LCD with a PCF8574 backpack: four wires, any size"
tags: [display, lcd, i2c, 1602, 2004, hd44780, pcf8574]
order: 1
image: images/parts/lcd-i2c.jpg
---
## What it is
A character LCD shows fixed blocks of 5×8 pixels, each holding one letter. The **I2C backpack** (PCF8574 chip) soldered on the back reduces its 16 pins to **4 wires** and has a **contrast pot**.

## Sizes
| Size | Characters | Typical module | Notes |
|---|---|---|---|
| **16×2** (1602) | 32 | 80 × 36 mm | The most common |
| **20×4** (2004) | 80 | 98 × 60 mm | Room for menus and several readings |
| 16×1 | 16 | 80 × 36 mm | Some are wired as 8×2 internally |
| 16×4 | 64 | 87 × 60 mm | |
| 20×2 | 40 | 116 × 37 mm | |
| 8×2 | 16 | 58 × 32 mm | Small |
| 40×2 | 80 | 182 × 33 mm | Wide |

Colors are usually **blue with white text** or **green with black text**. Code is the same for all sizes; only the numbers in the constructor change.

## Wiring
```pins
GND: GND
VCC: 5 V
SDA: SDA (A4 on Uno, GPIO 21 on ESP32)
SCL: SCL (A5 on Uno, GPIO 22 on ESP32)
```

```note
These LCDs need **5 V** for good contrast. With an ESP32 you can still power them from 5 V (VIN/USB): the I2C lines usually work at 3.3 V, or use a level shifter.
```

## Address
| Backpack chip | Address |
|---|---|
| PCF8574T | **0x27** |
| PCF8574AT | **0x3F** |

If nothing shows, run an I2C scanner sketch (see [I2C](ref:i2c)) to find the address.

## Code (Arduino)
Install **LiquidCrystal I2C** (by Frank de Brabander) from the Library Manager.

```cpp
#include <Wire.h>
#include <LiquidCrystal_I2C.h>

// address, columns, rows → change to (0x27, 20, 4) for a 20×4
LiquidCrystal_I2C lcd(0x27, 16, 2);

void setup() {
  lcd.init();
  lcd.backlight();
  lcd.setCursor(0, 0);       // column 0, row 0
  lcd.print("Hello, maker!");
}

void loop() {
  lcd.setCursor(0, 1);       // second row
  lcd.print("Uptime: ");
  lcd.print(millis() / 1000);
  lcd.print(" s   ");        // spaces erase leftover digits
  delay(500);
}
```

## Common problems
| What you see | Fix |
|---|---|
| Backlight on, **row of white blocks** | Turn the blue **contrast pot** on the back |
| Backlight on, nothing at all | Wrong address (try 0x3F) or SDA/SCL swapped |
| Strange characters | Loose wires or a long cable; also check the library |

```tip
Arabic letters and other special symbols aren't in the LCD's font. You can define up to **8 custom characters** with `lcd.createChar()`.
```
