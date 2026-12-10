---
title: مقاومة السحب الداخلية
summary: اقرأ زرًا دون مقاومة خارجية باستخدام INPUT_PULLUP
---
في كل طرف رقمي **مقاومة سحب للأعلى** داخلية (نحو 20–50 كيلو أوم) إلى 5 فولت. فعّلها بـ `INPUT_PULLUP` وستتمكن من توصيل زر **دون أي مقاومة إضافية**.

## الدائرة
- إحدى ساقي الزر إلى **الطرف 2**.
- الساق الأخرى إلى **GND**.

![دائرة السحب الداخلي](images/learn/ex-input-pullup-circuit.jpg)
![مخطط السحب الداخلي](images/learn/ex-input-pullup-schematic.jpg)

## الكود
```cpp
void setup() {
  Serial.begin(9600);
  pinMode(2, INPUT_PULLUP);
  pinMode(13, OUTPUT);
}

void loop() {
  int sensorVal = digitalRead(2);
  Serial.println(sensorVal);

  // with a pull-up the logic is inverted:
  // released = HIGH, pressed = LOW
  if (sensorVal == HIGH) {
    digitalWrite(13, LOW);
  } else {
    digitalWrite(13, HIGH);
  }
}
```

## كيف يعمل
تُبقي المقاومة الداخلية الطرف عند `HIGH` ما دام الزر مفتوحًا. الضغط يوصل الطرف مباشرة بـ GND فيقرأ `LOW`.

```tip
مع مقاومة السحب للأعلى يكون **الضغط = LOW**. هذا المنطق المعكوس طبيعي، بل هو أشهر طرق توصيل الأزرار لأنه يحتاج قطعًا أقل.
```
