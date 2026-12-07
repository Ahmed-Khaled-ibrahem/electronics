---
title: Arduino Nano
summary: لوحة ATmega328P صغيرة مناسبة للوحة التجارب مع 8 مداخل تماثلية
---
نفس شريحة Uno في حزمة من 30 طرفًا تُركّب مباشرة على لوحة التجارب.

```pinout
name: ARDUINO NANO
package: board
left:
  - "D1 / TX | comm"
  - "D0 / RX | comm"
  - "RESET | control"
  - "GND | ground"
  - "D2 / INT0 | gpio"
  - "D3~ / INT1 | pwm"
  - "D4 | gpio"
  - "D5~ | pwm"
  - "D6~ | pwm"
  - "D7 | gpio"
  - "D8 | gpio"
  - "D9~ | pwm"
  - "D10~ / SS | pwm"
  - "D11~ / MOSI | pwm"
  - "D12 / MISO | comm"
right:
  - "VIN | power"
  - "GND | ground"
  - "RESET | control"
  - "5V | power"
  - "A7 | analog"
  - "A6 | analog"
  - "A5 / SCL | comm"
  - "A4 / SDA | comm"
  - "A3 | analog"
  - "A2 | analog"
  - "A1 | analog"
  - "A0 | analog"
  - "AREF | control"
  - "3V3 | power"
  - "D13 / SCK | comm"
```

## الفروق عن Uno
- **8 مداخل تماثلية**، والطرفان A6 وA7 تماثليان فقط (لا يعمل معهما `digitalRead` ولا `digitalWrite`).
- منفذ Mini-USB (الأصلية) أو USB-C (النسخ)، وكثير من النسخ تستخدم شريحة CH340 وتحتاج تعريفها.
- يقبل VIN من 7 إلى 12 فولت، وطرف 3V3 يعطي تيارًا صغيرًا فقط فلا تغذِّ منه الوحدات.

```tip
إذا فشل الرفع على نسخة مقلدة، اختر **Tools → Processor → ATmega328P (Old Bootloader)**.
```
