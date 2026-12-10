---
title: مقبض يتحكم في سطوع LED
summary: اقرأ مقاومة متغيرة وحوّل القيمة بـ map() واخفت LED
---
اقرأ مقاومة متغيرة (0–1023) واستخدمها لضبط سطوع LED ‏(0–255). يوضّح هذا الدالة الأساسية `map()`.

## تحتاج إلى
- مقاومة متغيرة 10 كيلو أوم
- LED ومقاومة 220 أوم

## الدائرة
- المقاومة المتغيرة: الساقان الطرفيتان إلى **5V** و**GND**، والوسطى إلى **A0**.
- LED ومقاومة 220 أوم من **الطرف 9** إلى **GND**.

![الدائرة](images/learn/ex-analog-in-out-circuit.jpg)
![المخطط](images/learn/ex-analog-in-out-schematic.jpg)

## الكود
```cpp
const int analogInPin = A0;
const int analogOutPin = 9;

void setup() {
  Serial.begin(9600);
}

void loop() {
  int sensorValue = analogRead(analogInPin);            // 0–1023
  int outputValue = map(sensorValue, 0, 1023, 0, 255);  // → 0–255
  analogWrite(analogOutPin, outputValue);

  Serial.print("sensor = ");
  Serial.print(sensorValue);
  Serial.print("\t output = ");
  Serial.println(outputValue);

  delay(2);
}
```

## الدالة map()
تعيد `map(value, fromLow, fromHigh, toLow, toHigh)` تحجيم رقم من مدى إلى آخر. هنا يصبح 0–1023 هو 0–255، فتصبح 512 نحو 127.

```tip
لا تقيّد `map()` القيم الخارجة عن المدى. أضف `constrain(x, 0, 255)` بعدها عندما يمكن للمدخل أن يتجاوز حدوده المتوقعة.
```
