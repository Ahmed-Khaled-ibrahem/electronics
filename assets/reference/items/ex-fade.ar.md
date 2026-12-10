---
title: التلاشي (Fade)
summary: أظهر LED وأخفِه تدريجيًا باستخدام analogWrite() وPWM
---
تستخدم `analogWrite()` تقنية **PWM** (تعديل عرض النبضة): تشغّل الطرف وتطفئه بسرعة كبيرة، ونسبة زمن التشغيل إلى زمن الإطفاء تحدد السطوع. هنا تجعل الـ LED يتلاشى بنعومة.

## تحتاج إلى
- LED ومقاومة 220 أوم
- لوحة تجارب وأسلاك توصيل

## الدائرة
صِل **الساق الطويلة** للـ LED (المصعد) عبر مقاومة 220 أوم إلى **الطرف 9**، و**الساق القصيرة** (المهبط) إلى **GND**. الطرف 9 يدعم PWM (معلَّم بـ `~`).

![دائرة Fade](images/learn/ex-fade-circuit.jpg)
![مخطط Fade](images/learn/ex-fade-schematic.jpg)

## الكود
```cpp
int led = 9;          // PWM pin the LED is on
int brightness = 0;   // current brightness
int fadeAmount = 5;   // how much to change each step

void setup() {
  pinMode(led, OUTPUT);
}

void loop() {
  analogWrite(led, brightness);       // 0 = off, 255 = full
  brightness = brightness + fadeAmount;

  // reverse direction at either end
  if (brightness <= 0 || brightness >= 255) {
    fadeAmount = -fadeAmount;
  }
  delay(30);                          // speed of the fade
}
```

## كيف يعمل
- تأخذ `analogWrite(pin, value)` قيمة من 0 (مطفأ دائمًا) إلى 255 (مضاء دائمًا). القيمة 127 تعني التشغيل نصف الوقت، فيبدو الـ LED بنصف السطوع.
- في كل دورة من `loop()` يزيد `brightness` بمقدار `fadeAmount`.
- عند 0 أو 255 تنعكس إشارة `fadeAmount` ‏(5 ← −5) فيتغير اتجاه التلاشي.
- `delay(30)` تتحكم في السرعة. جرّب 10 أو 100.

```tip
فقط الأطراف المعلَّمة بـ `~` تدعم PWM. في UNO هي 3 و5 و6 و9 و10 و11. انظر [الخرج التناظري (PWM)](ref:mcu-analog-output).
```
