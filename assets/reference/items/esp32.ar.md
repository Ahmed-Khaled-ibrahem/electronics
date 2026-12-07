---
title: ESP32 DevKit V1
summary: لوحة ثنائية النواة مع Wi-Fi وبلوتوث، بمنطق 3.3 فولت (نسخة 30 طرفًا)
---
لوحة DOIT DevKit V1 ذات 30 طرفًا، وهي أشهر لوحات ESP32. الأسماء تُظهر رقم GPIO.

```pinout
name: ESP32 DEVKIT
package: board
left:
  - "EN | control"
  - "VP / GPIO36 | analog"
  - "VN / GPIO39 | analog"
  - "GPIO34 | analog"
  - "GPIO35 | analog"
  - "GPIO32 | gpio"
  - "GPIO33 | gpio"
  - "GPIO25 / DAC1 | gpio"
  - "GPIO26 / DAC2 | gpio"
  - "GPIO27 | gpio"
  - "GPIO14 | gpio"
  - "GPIO12 | gpio"
  - "GPIO13 | gpio"
  - "GND | ground"
  - "VIN | power"
right:
  - "GPIO23 / MOSI | comm"
  - "GPIO22 / SCL | comm"
  - "GPIO1 / TX0 | comm"
  - "GPIO3 / RX0 | comm"
  - "GPIO21 / SDA | comm"
  - "GPIO19 / MISO | comm"
  - "GPIO18 / SCK | comm"
  - "GPIO5 / SS | comm"
  - "GPIO17 / TX2 | comm"
  - "GPIO16 / RX2 | comm"
  - "GPIO4 | gpio"
  - "GPIO2 / LED | gpio"
  - "GPIO15 | gpio"
  - "GND | ground"
  - "3V3 | power"
```

## معلومات مهمة
```pins
GPIO34–39: إدخال فقط، بدون مقاومات سحب داخلية
GPIO21 / 22: ناقل I2C الافتراضي SDA / SCL (يمكن نقله لأي طرف)
GPIO23/19/18/5: ناقل SPI الافتراضي (VSPI): MOSI وMISO وSCK وSS
GPIO25 / 26: مخارج DAC بدقة 8 بت
GPIO0, 2, 5, 12, 15: أطراف تحدد وضع الإقلاع، انتبه لمقاومات السحب عليها
GPIO6–11: مستخدمة لذاكرة الفلاش المدمجة، لا تستخدمها
```

```warning
شريحة ESP32 تعمل على **3.3 فولت** وأطرافها **لا تتحمل 5 فولت**. استخدم محوّل مستوى أو مقسّم جهد للإشارات ذات 5 فولت (مثل طرف Echo في HC-SR04).
```

```note
أطراف **ADC2** (‏GPIO0 و2 و4 و12–15 و25–27) لا يمكن قراءتها أثناء تشغيل Wi-Fi. للقراءات التماثلية مع Wi-Fi استخدم أطراف ADC1 من GPIO32 إلى 39.
```

```cpp
// PWM على أي طرف باستخدام LEDC (نواة Arduino-ESP32 الإصدار 3)
const int ledPin = 2;

void setup() {
  ledcAttach(ledPin, 5000, 8); // 5 كيلوهرتز، 8 بت
}

void loop() {
  for (int d = 0; d <= 255; d++) { ledcWrite(ledPin, d); delay(5); }
}
```
