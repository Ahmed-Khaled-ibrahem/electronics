---
title: حساس الموجات فوق الصوتية HC-SR04
summary: يقيس المسافة من 2 إلى 400 سم بصدى الصوت
---
## طريقة العمل
نبضة مدتها 10 ميكروثانية على **TRIG** تُطلق موجة بتردد 40 كيلوهرتز، ثم يبقى **ECHO** في حالة HIGH طوال مدة ذهاب الصوت وعودته:

**المسافة (سم) = زمن الصدى (ميكروثانية) × 0.0343 / 2**

## التوصيل
```pins
VCC: ‏5 فولت
TRIG: مخرج رقمي (D9 هنا)
ECHO: مدخل رقمي (D10 هنا)
GND: الأرضي
```

```warning
طرف ECHO يخرج **5 فولت**. مع اللوحات ذات 3.3 فولت (ESP32 وESP8266 وRaspberry Pi) استخدم مقسّم جهد، مثل 1 كيلو أوم على التوالي و2 كيلو أوم إلى الأرضي، أو استخدم النسخة HC-SR04P المتوافقة مع 3.3 فولت.
```

## الكود (Arduino)
```cpp
const int trigPin = 9;
const int echoPin = 10;

void setup() {
  Serial.begin(9600);
  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);
}

void loop() {
  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);
  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigPin, LOW);

  long duration = pulseIn(echoPin, HIGH, 30000); // مهلة 30 مللي ثانية (~5 م)
  if (duration == 0) {
    Serial.println("Out of range");
  } else {
    float cm = duration * 0.0343 / 2;
    Serial.print(cm); Serial.println(" cm");
  }
  delay(100);
}
```

```tip
الأسطح الناعمة أو المائلة تمتص الصوت أو تشتته. للحصول على أفضل نتيجة وجّه الحساس نحو أجسام مسطحة وصلبة داخل مخروطه البالغ 15 درجة.
```
