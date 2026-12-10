---
title: معايرة حساس
summary: قِس الحد الأدنى والأعلى الحقيقيين للحساس عند البدء
---
نادرًا ما تستخدم الحساسات المدى الكامل 0–1023. قد يقرأ حساس الضوء في غرفتك 200–700 فقط. **المعايرة** تعني قياس الحد الأدنى والأعلى الحقيقيين، ثم تحويل هذا المدى إلى ما تحتاجه.

يقضي هذا البرنامج أول **5 ثوانٍ** بعد التشغيل في تعلّم المدى. غطِّ الحساس واكشفه خلال هذا الوقت.

## الدائرة
- مقاومة ضوئية من **5V** إلى **A0**، ومقاومة 10 كيلو أوم من **A0** إلى **GND**.
- LED ومقاومة 220 أوم على **الطرف 9**.

## الكود
```cpp
const int sensorPin = A0;
const int ledPin = 9;

int sensorValue = 0;
int sensorMin = 1023;   // start high...
int sensorMax = 0;      // ...and low, so any reading replaces them

void setup() {
  pinMode(13, OUTPUT);
  digitalWrite(13, HIGH);      // LED on: calibrating

  while (millis() < 5000) {
    sensorValue = analogRead(sensorPin);
    if (sensorValue > sensorMax) sensorMax = sensorValue;
    if (sensorValue < sensorMin) sensorMin = sensorValue;
  }

  digitalWrite(13, LOW);       // calibration done
}

void loop() {
  sensorValue = analogRead(sensorPin);
  sensorValue = map(sensorValue, sensorMin, sensorMax, 0, 255);
  sensorValue = constrain(sensorValue, 0, 255);  // stay inside 0–255
  analogWrite(ledPin, sensorValue);
}
```

## كيف يعمل
يبدأ `sensorMin` بأعلى قيمة ممكنة و`sensorMax` بأدناها، فتحل القراءة الأولى محل كليهما. لمدة خمس ثوانٍ توسّع كل قراءة المدى. بعدها تمطّ `map()` المدى المقيس إلى 0–255، وتُبقي `constrain()` القراءات اللاحقة التي تتجاوزه داخل الحدود.
