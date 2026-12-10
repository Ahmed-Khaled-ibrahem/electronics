---
title: حساس الطرق (بيزو)
summary: اكتشف طرقة باستخدام عنصر بيزو
---
يولّد **عنصر البيزو** جهدًا صغيرًا عندما يُضغط أو يهتز. ألصقه على طاولة فيصبح حساس طرق.

## تحتاج إلى
- عنصر بيزو (قرص طنّان)
- مقاومة 1 ميجا أوم

## الدائرة
- طرف البيزو **+** (الأحمر) إلى **A0**، وطرفه **−** (الأسود) إلى **GND**.
- مقاومة 1 ميجا أوم من **A0** إلى **GND** على التوازي مع البيزو. تفرّغ الشحنة لتعود القراءات إلى الصفر وتحدّ من الجهد.

![دائرة حساس الطرق](images/learn/ex-knock-circuit.jpg)
![مخطط حساس الطرق](images/learn/ex-knock-schematic.jpg)

## الكود
```cpp
const int ledPin = 13;
const int knockSensor = A0;
const int threshold = 100;   // raise it if it triggers too easily

int ledState = LOW;

void setup() {
  pinMode(ledPin, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  int sensorReading = analogRead(knockSensor);

  if (sensorReading >= threshold) {
    ledState = !ledState;          // toggle the LED
    digitalWrite(ledPin, ledState);
    Serial.println("Knock!");
  }
  delay(100);                      // ignore the echo of the same knock
}
```

## كيف يعمل
تُحدث الطرقة قفزة جهد قصيرة. عندما تتجاوز القراءة `threshold` تتبدّل حالة الـ LED. ويمنع التأخير 100 ميلي ثانية احتساب الطرقة نفسها عدة مرات.

```tip
اطبع `sensorReading` على Serial Plotter، واطرق بقوى مختلفة، واختر حدًا يناسب سطحك.
```
