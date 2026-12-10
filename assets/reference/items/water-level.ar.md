---
title: حساس مستوى الماء
summary: لوحة بمسارات مكشوفة تقيس عمق غمرها في الماء (حوالي 0–4 سم)
---
## طريقة العمل
مسارات نحاسية متوازية تمتد على اللوحة. كلما غُمرت أعمق في الماء وصل الماء بين مسارات أكثر، فيرتفع الخرج التناظري. تقيس عمقًا حوالي **0–4 سم**.

## المواصفات
| البند | القيمة |
|---|---|
| التغذية | ‏3–5 فولت |
| الخرج | تناظري: أعلى = أعمق |
| مساحة الاستشعار | حوالي 40 × 16 مم |

## التوصيل
غذّه من طرف رقمي حتى لا يمر فيه تيار إلا وقت القراءة (تآكل أقل بكثير):
```pins
+ (VCC): الطرف الرقمي D7
- (GND): الأرضي
S (signal): طرف تناظري (A0 هنا)
```

## الكود (Arduino)
```cpp
const int POWER_PIN = 7;
const int SIGNAL_PIN = A0;

void setup() {
  pinMode(POWER_PIN, OUTPUT);
  digitalWrite(POWER_PIN, LOW);
  Serial.begin(9600);
}

int readLevel() {
  digitalWrite(POWER_PIN, HIGH);
  delay(10);
  int value = analogRead(SIGNAL_PIN);
  digitalWrite(POWER_PIN, LOW);
  return value;
}

void loop() {
  int level = readLevel();
  Serial.print("Level: ");
  Serial.println(level);
  if (level > 500) Serial.println("Water is high!");
  delay(1000);
}
```

```warning
أبقِ الإلكترونيات في أعلى اللوحة جافة: الجزء المخطط فقط هو الذي يلمس الماء.
```

```tip
القراءة تعتمد على الأملاح في الماء. سجّل القراءات عند الفراغ والنصف والامتلاء في **ماءك أنت** واستخدمها كعتبات. للخزانات يدوم **مفتاح العوامة** أو الحساس فوق الصوتي (راجع [HC-SR04](ref:hc-sr04)) أطول.
```
