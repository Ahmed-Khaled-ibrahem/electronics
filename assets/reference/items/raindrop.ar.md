---
title: حساس قطرات المطر
summary: لوحة مطر مع وحدة LM393 تكشف قطرات الماء على سطحها
---
## طريقة العمل
لوحة المطر عليها مسارات متداخلة مطلية بالنيكل. قطرات الماء تصل بينها فتقل المقاومة. تعطي الوحدة الصغيرة (LM393) مستوى تناظريًا (AO) وخرج نعم أو لا (DO) عند العتبة المضبوطة بمقاومتها المتغيرة.

## المواصفات
| البند | القيمة |
|---|---|
| التغذية | ‏3.3–5 فولت |
| AO | تناظري: **أقل = أكثر بللًا** |
| DO | **LOW عند البلل** (بعد تجاوز العتبة) |

## التوصيل
لوحة المطر ذات الطرفين توصل بالوحدة، والوحدة توصل باللوحة:
```pins
VCC: الطرف الرقمي D7 (يعمل وقت القراءة فقط، تآكل أقل) أو 5 فولت
GND: الأرضي
AO: طرف تناظري (A0 هنا)
DO: اختياري: طرف رقمي (D2)
```

## الكود (Arduino)
```cpp
const int POWER_PIN = 7;
const int RAIN_AO = A0;

void setup() {
  pinMode(POWER_PIN, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  digitalWrite(POWER_PIN, HIGH);
  delay(10);
  int value = analogRead(RAIN_AO);
  digitalWrite(POWER_PIN, LOW);

  Serial.print(value);
  if (value < 300)      Serial.println("  heavy rain");
  else if (value < 700) Serial.println("  rain");
  else                  Serial.println("  dry");
  delay(5000);
}
```

```tip
أمِل اللوحة حوالي 30 درجة حتى يسيل الماء عنها وتجف بعد المطر، وأبقِ وحدة LM393 تحت غطاء.
```
