---
title: Arduino Uno R3
summary: لوحة ATmega328P بمنطق 5 فولت و14 طرفًا رقميًا و6 أطراف تماثلية
---
اللوحة الكلاسيكية للمبتدئين. اضغط على أي طرف في الرسم لمعرفة وظيفته.

```pinout
name: ARDUINO UNO
package: board
left:
  - "IOREF | power"
  - "RESET | control"
  - "3.3V | power"
  - "5V | power"
  - "GND | ground"
  - "GND | ground"
  - "VIN | power"
  - "A0 | analog"
  - "A1 | analog"
  - "A2 | analog"
  - "A3 | analog"
  - "A4 / SDA | comm"
  - "A5 / SCL | comm"
right:
  - "SCL | comm"
  - "SDA | comm"
  - "AREF | control"
  - "GND | ground"
  - "D13 / SCK | comm"
  - "D12 / MISO | comm"
  - "D11~ / MOSI | pwm"
  - "D10~ / SS | pwm"
  - "D9~ | pwm"
  - "D8 | gpio"
  - "D7 | gpio"
  - "D6~ | pwm"
  - "D5~ | pwm"
  - "D4 | gpio"
  - "D3~ / INT1 | pwm"
  - "D2 / INT0 | gpio"
  - "D1 / TX | comm"
  - "D0 / RX | comm"
```

## المواصفات
| البند | القيمة |
|---|---|
| المتحكم | ATmega328P بتردد 16 ميجاهرتز |
| مستوى المنطق | 5 فولت |
| الذاكرة Flash / SRAM / EEPROM | 32 كيلوبايت (0.5 للمحمّل) / 2 كيلوبايت / 1 كيلوبايت |
| الأطراف الرقمية | 14 (منها 6 PWM: 3، 5، 6، 9، 10، 11) |
| المداخل التماثلية | 6 (A0–A5) بدقة 10 بت |
| جهد VIN الموصى به | 7–12 فولت |

## أطراف خاصة
```pins
D0 / D1: الاتصال التسلسلي UART (استقبال / إرسال)، مشترك مع USB فتجنّبه أثناء الرفع
D2 / D3: المقاطعات الخارجية INT0 / INT1
D10–D13: ناقل SPI: SS وMOSI وMISO وSCK
A4 / A5: ناقل I2C: SDA / SCL (ومكررة بجوار AREF)
D13: الليد المدمج
AREF: جهد مرجعي للمداخل التماثلية
```

```warning
لا تتجاوز **20 مللي أمبير** لكل طرف (الحد الأقصى المطلق 40) ولا 200 مللي أمبير للشريحة كلها. استخدم ترانزستور أو مشغّل للمحركات والمرحلات وشرائط الليد.
```
