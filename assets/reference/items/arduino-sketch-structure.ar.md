---
title: تشريح البرنامج (Sketch)
summary: التعليقات والمتغيرات والدوال وsetup() وloop() مشروحة عبر Blink
---
**Sketch** هو اسم البرنامج في Arduino: الكود الذي ترفعه وتشغّله على اللوحة. إليك برنامج Blink سطرًا سطرًا.

```cpp
/*
  Blink
  Turns an LED on for one second, then off for one second, repeatedly.
*/

int ledPin = 13;               // LED connected to digital pin 13

void setup() {
  pinMode(ledPin, OUTPUT);     // set the pin as an output
}

void loop() {
  digitalWrite(ledPin, HIGH);  // LED on
  delay(1000);                 // wait one second
  digitalWrite(ledPin, LOW);   // LED off
  delay(1000);                 // wait one second
}
```

## التعليقات
كل ما بين `/*` و`*/`، وكل ما يلي `//` في السطر، هو **تعليق**. تتجاهله اللوحة، ووظيفته شرح الكود للبشر (ومنهم أنت مستقبلًا).

## المتغيرات
السطر `int ledPin = 13;` ينشئ **متغيرًا**: مكانًا مسمّى لتخزين قيمة. اسمه `ledPin` ونوعه `int` (عدد صحيح) وقيمته 13. استخدام اسم بدل الرقم يعني أنك تغيّر الطرف في مكان واحد فقط. المزيد في [المتغيرات](ref:prog-variables).

## الدوال
**الدالة** كتلة كود لها اسم. السطر `void setup() { … }` *يعرّف* دالة، والكود بين `{` و`}` هو جسمها. أما `pinMode(ledPin, OUTPUT);` فـ*يستدعي* دالة ويمرر لها **وسيطين**.

الدوال الثلاث التي يستخدمها Blink:
- `pinMode(pin, OUTPUT)` / `pinMode(pin, INPUT)`: تحدد اتجاه الطرف.
- `digitalWrite(pin, HIGH)` تضع 5 فولت (أو 3.3) على الطرف، و`LOW` توصله بـ 0 فولت.
- `delay(ms)` تنتظر. 1000 ميلي ثانية تساوي ثانية واحدة.

## setup() وloop()
في كل برنامج دالتان خاصتان:
- `setup()` تعمل **مرة واحدة** عند تشغيل اللوحة أو إعادة ضبطها. اضبط فيها أوضاع الأطراف وشغّل المكتبات.
- `loop()` تعمل **مرارًا وتكرارًا** إلى الأبد، وفيها يؤدي برنامجك عمله.

أصغر برنامج صالح هو هاتان الدالتان فارغتين:

```cpp
void setup() {
  // put your setup code here, to run once
}

void loop() {
  // put your main code here, to run repeatedly
}
```

## جرّب
1. اجعل الـ LED مضاءً 100 ميلي ثانية ومطفأً 1000 ميلي ثانية.
2. اجعل الـ LED يضيء عند بدء البرنامج ويبقى مضاءً. (تلميح: تحتاج `setup()` فقط.)
