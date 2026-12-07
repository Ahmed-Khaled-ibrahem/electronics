---
title: حساس DHT22 ‏(AM2302)
summary: حساس حرارة ورطوبة بسلك بيانات واحد
---
## المواصفات
| البند | القيمة |
|---|---|
| التغذية | ‏3.3–6 فولت |
| الحرارة | من −40 إلى 80 درجة مئوية، بدقة ±0.5 |
| الرطوبة | ‏0–100٪، بدقة ±2–5٪ |
| معدل القراءة | مرة كل ثانيتين كحد أقصى |

## التوصيل
```pins
VCC (1): ‏3.3 أو 5 فولت
DATA (2): أي طرف رقمي (D2 هنا) مع مقاومة سحب 10 كيلو أوم إلى VCC
NC (3): غير موصول
GND (4): الأرضي
```

```tip
الوحدات ذات الأطراف الثلاثة تحتوي على مقاومة السحب مسبقًا، فقط وصّل + وOUT و−.
```

## الكود (Arduino)
ثبّت مكتبة **DHT sensor library** من Adafruit عبر مدير المكتبات.

```cpp
#include <DHT.h>

#define DHT_PIN 2
#define DHT_TYPE DHT22

DHT dht(DHT_PIN, DHT_TYPE);

void setup() {
  Serial.begin(9600);
  dht.begin();
}

void loop() {
  delay(2000); // يحتاج DHT22 ثانيتين بين القراءات
  float h = dht.readHumidity();
  float t = dht.readTemperature(); // مئوية

  if (isnan(h) || isnan(t)) {
    Serial.println("Read failed, check the wiring");
    return;
  }
  Serial.print(t); Serial.print(" °C  ");
  Serial.print(h); Serial.println(" %");
}
```
