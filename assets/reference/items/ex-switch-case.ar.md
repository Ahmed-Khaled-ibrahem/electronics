---
title: switch / case
summary: اختر بين خيارات كثيرة بناءً على قيمة واحدة
---
عندما يمكن لمتغير واحد أن يأخذ عدة قيم ولكلٍّ منها كود مختلف، تكون `switch` أوضح من سلسلة طويلة من `if … else if`.

```cpp
switch (value) {
  case 0:
    // value is 0
    break;
  case 1:
    // value is 1
    break;
  default:
    // anything else
    break;
}
```

## مثال: ما مدى السطوع؟
تُقسَّم قراءة حساس الضوء إلى أربعة نطاقات، ولكل نطاق كلمة تُطبع.

### الدائرة
مقاومة ضوئية من **5V** إلى **A0**، ومقاومة 10 كيلو أوم من **A0** إلى **GND**.

![الدائرة](images/learn/ex-switch-case-circuit.jpg)
![المخطط](images/learn/ex-switch-case-schematic.jpg)

### الكود
```cpp
const int sensorMin = 0;     // darkest reading (measure yours)
const int sensorMax = 600;   // brightest reading

void setup() {
  Serial.begin(9600);
}

void loop() {
  int sensorReading = analogRead(A0);
  int range = map(sensorReading, sensorMin, sensorMax, 0, 3);

  switch (range) {
    case 0: Serial.println("dark");   break;
    case 1: Serial.println("dim");    break;
    case 2: Serial.println("medium"); break;
    case 3: Serial.println("bright"); break;
  }
  delay(1);
}
```

## كيف يعمل
تحوّل `map()` القراءة 0–600 إلى 0–3، وتقفز `switch` إلى `case` المطابقة.

```warning
لا تنسَ `break`. بدونها "يسقط" التنفيذ إلى الحالة التالية وينفّذ كودها أيضًا.
```

تعمل `switch` مع الأعداد الصحيحة والحروف (`case 'a':`)، ما يجعلها مثالية لأوامر القوائم المستقبَلة عبر الاتصال التسلسلي.
