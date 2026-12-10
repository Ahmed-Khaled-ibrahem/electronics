---
title: شاشة OLED طراز SSD1306 ‏(0.96 و0.91 بوصة)
summary: شاشة رسومية صغيرة وحادة، 128×64 أو 128×32 نقطة، عبر I2C أو SPI
---
## ما هي
شاشة OLED نقاطها تصدر ضوءها بنفسها: بلا إضاءة خلفية، وأسود عميق، وتُقرأ من أي زاوية. ترسم عليها نصوصًا وأشكالًا وصورًا.

## النسخ
| المقاس | النقاط | الواجهة | ملاحظات |
|---|---|---|---|
| **‏0.96 بوصة** | ‏128 × 64 | ‏I2C (4 أطراف) أو SPI (7 أطراف) | الأكثر انتشارًا |
| **‏0.91 بوصة** | ‏128 × 32 | I2C | طويلة ورفيعة |
| ‏1.3 بوصة | ‏128 × 64 | ‏I2C أو SPI | غالبًا بشريحة **SH1106**: استخدم مكتبة SH1106 |

```note
الوحدات "ثنائية اللون" ليست ثنائية اللون فعلًا: **أعلى 16 صفًا أصفر** والباقي أزرق، وهذا ثابت في الزجاج.
```

## المواصفات
| البند | القيمة |
|---|---|
| التغذية | ‏3.3–5 فولت (في الوحدات منظم جهد) |
| عنوان I2C | **0x3C** (وبعضها 0x3D، يُحدد بمقاومة في الخلف) |
| التيار | حوالي 10–20 مللي أمبير، حسب عدد النقاط المضاءة |

## التوصيل (I2C)
```pins
GND: الأرضي
VCC: ‏3.3 أو 5 فولت
SCL: ‏SCL ‏(A5 في Uno، وGPIO 22 في ESP32)
SDA: ‏SDA ‏(A4 في Uno، وGPIO 21 في ESP32)
```

## الكود (Arduino)
ثبّت مكتبتي **Adafruit SSD1306** و**Adafruit GFX Library** من مدير المكتبات.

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
المكتبة تحتفظ بنسخة 1 كيلوبايت من الشاشة في الذاكرة. في Arduino Uno (ذاكرة 2 كيلوبايت) يبقى القليل لبرنامجك: إذا توقف البرنامج أو بقيت الشاشة فارغة، استخدم لوحة بذاكرة أكبر أو مكتبة **U8g2** الأخف في وضع الصفحات.
```

```tip
الصور الثابتة لشهور تُضعف تلك النقاط (الاحتراق). أطفئ الشاشة أو حرّك المحتوى عند عدم الاستخدام.
```
