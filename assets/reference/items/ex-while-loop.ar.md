---
title: حلقات while
summary: كرّر الكود ما دام الشرط صحيحًا
---
تستمر حلقة `while` في العمل **ما دام** شرطها صحيحًا. استخدمها عندما لا تعرف مسبقًا عدد مرات التكرار.

```cpp
while (condition) {
  // repeats until condition becomes false
}
```

## مثال: المعايرة أثناء الضغط على زر
ما دام الزر مضغوطًا، يسجّل البرنامج أدنى وأعلى قيمة يعطيها حساس الضوء. وعند تركه يستخدم هذا المدى لضبط سطوع LED.

### الدائرة
- مقاومة ضوئية من **5V** إلى **A0**، ومقاومة 10 كيلو أوم من **A0** إلى **GND**.
- زر من **5V** إلى **الطرف 2**، مع 10 كيلو أوم من **الطرف 2** إلى **GND**.
- LED ومقاومة 220 أوم على **الطرف 9**. يبيّن الـ LED الموجود على الطرف 13 أن المعايرة جارية.

![الدائرة](images/learn/ex-while-loop-circuit.jpg)
![المخطط](images/learn/ex-while-loop-schematic.jpg)

### الكود
```cpp
const int sensorPin = A0;
const int ledPin = 9;
const int indicatorLedPin = 13;
const int buttonPin = 2;

int sensorMin = 1023;
int sensorMax = 0;
int sensorValue = 0;

void setup() {
  pinMode(indicatorLedPin, OUTPUT);
  pinMode(ledPin, OUTPUT);
  pinMode(buttonPin, INPUT);
}

void loop() {
  while (digitalRead(buttonPin) == HIGH) {
    calibrate();
  }
  digitalWrite(indicatorLedPin, LOW);

  sensorValue = analogRead(sensorPin);
  sensorValue = map(sensorValue, sensorMin, sensorMax, 0, 255);
  sensorValue = constrain(sensorValue, 0, 255);
  analogWrite(ledPin, sensorValue);
}

void calibrate() {
  digitalWrite(indicatorLedPin, HIGH);
  sensorValue = analogRead(sensorPin);
  if (sensorValue > sensorMax) sensorMax = sensorValue;
  if (sensorValue < sensorMin) sensorMin = sensorValue;
}
```

## كيف يعمل
ما دام الزر يقرأ `HIGH` تستمر الحلقة في استدعاء `calibrate()` ولا يُنفَّذ شيء آخر. عند تركه يكمل البرنامج، مستخدمًا `map()` لمطّ المدى المقيس إلى 0–255.

```warning
إن لم يصبح الشرط خاطئًا أبدًا فلن تنتهي الحلقة وسيتوقف باقي البرنامج. تأكد أن شيئًا داخلها (أو خارجها، كزر) يمكنه إنهاؤها.
```
