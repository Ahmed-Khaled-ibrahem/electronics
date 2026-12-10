---
title: مخطط أعمدة بالـ LED
summary: اعرض مستوى حساس على صف من الـ LED
---
حوّل صفًا من الـ LED إلى مقياس مستوى: كلما ارتفعت القراءة أضاء عدد أكبر منها.

## تحتاج إلى
- شريط LED من 10 أجزاء (أو 10 LED)
- ‏10 مقاومات 220 أوم
- مقاومة متغيرة 10 كيلو أوم

## الدائرة
- أجزاء الـ LED عبر مقاومات 220 أوم على **الأطراف 2 إلى 11**، والمهابط إلى **GND**.
- المقاومة المتغيرة: الساقان الطرفيتان إلى **5V** و**GND**، والوسطى إلى **A0**.

![دائرة مخطط الأعمدة](images/learn/ex-bar-graph-circuit.jpg)
![مخطط الدائرة](images/learn/ex-bar-graph-schematic.jpg)

## الكود
```cpp
const int analogPin = A0;
const int ledCount = 10;

int ledPins[] = {2, 3, 4, 5, 6, 7, 8, 9, 10, 11};

void setup() {
  for (int i = 0; i < ledCount; i++) {
    pinMode(ledPins[i], OUTPUT);
  }
}

void loop() {
  int sensorReading = analogRead(analogPin);
  int ledLevel = map(sensorReading, 0, 1023, 0, ledCount);

  for (int i = 0; i < ledCount; i++) {
    if (i < ledLevel) {
      digitalWrite(ledPins[i], HIGH);
    } else {
      digitalWrite(ledPins[i], LOW);
    }
  }
}
```

## كيف يعمل
تحوّل `map()` القيمة 0–1023 إلى 0–10 LED. وتضيء الحلقة كل LED فهرسه أقل من ذلك المستوى وتطفئ الباقي.
