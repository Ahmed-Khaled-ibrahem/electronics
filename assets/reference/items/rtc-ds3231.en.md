---
folder: modules
title: Real-time clock DS3231 (and DS1307)
summary: Keeps the date and time with a backup coin cell, even when the board is off
tags: [module, rtc, clock, time, ds3231, ds1307, i2c]
order: 3
image: images/parts/rtc-ds3231.jpg
---
## Why you need one
`millis()` resets every time the board restarts and drifts. An RTC chip counts real time from a **coin cell** (CR2032), so your project knows the date and time after a power cut.

## DS3231 vs DS1307
| | **DS3231** (recommended) | DS1307 |
|---|---|---|
| Accuracy | ±2 ppm: about 1 minute per year | Several minutes per month |
| Crystal | Built in, temperature-compensated | External, affected by temperature |
| Supply | 2.3–5.5 V (works with ESP32) | 5 V |
| Extras | Temperature sensor, 2 alarms, square wave | 56 bytes of RAM |
| I2C address | 0x68 | 0x68 |

The common DS3231 board (**ZS-042**) also has a 4 KB **EEPROM** at address 0x57.

## Wiring
```pins
GND: GND
VCC: 3.3 V or 5 V
SDA: SDA (A4 on Uno, GPIO 21 on ESP32)
SCL: SCL (A5 on Uno, GPIO 22 on ESP32)
SQW: Optional: alarm / square-wave output
32K: Not needed
```

```warning
The ZS-042 board has a charging circuit for the battery. A normal **CR2032 is not rechargeable** and can swell. Either use a rechargeable **LIR2032**, or remove the small diode/resistor next to the battery holder.
```

## Code (Arduino)
Install **RTClib** (by Adafruit) from the Library Manager.

```cpp
#include <RTClib.h>

RTC_DS3231 rtc; // RTC_DS1307 for the DS1307

void setup() {
  Serial.begin(9600);
  if (!rtc.begin()) {
    Serial.println("RTC not found");
    while (true) delay(10);
  }
  if (rtc.lostPower()) {
    // Sets the time from your computer when the sketch was compiled.
    rtc.adjust(DateTime(F(__DATE__), F(__TIME__)));
  }
}

void loop() {
  DateTime now = rtc.now();
  char text[] = "YYYY-MM-DD hh:mm:ss";
  Serial.print(now.toString(text));
  Serial.print("  ");
  Serial.print(rtc.getTemperature()); // DS3231 only
  Serial.println(" °C");
  delay(1000);
}
```

```tip
The compile time is a few seconds behind by the time the upload finishes. For an exact clock, set it once from a time you type over Serial, or from the internet (NTP) on an ESP32.
```
