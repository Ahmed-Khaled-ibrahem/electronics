---
title: الوميض دون delay
summary: استخدم millis() لتتمكن اللوحة من فعل أشياء أخرى أثناء الانتظار
---
تجمّد `delay()` البرنامج كله: أثناء الانتظار تُتجاهل الأزرار ولا تُقرأ الحساسات. الحل هو **النظر إلى الساعة** بدل الانتظار.

فكّر في الطبخ: لا تحدّق في الفرن عشر دقائق، بل تسجّل الوقت وتفعل أشياء أخرى وتنظر إلى الساعة بين حين وآخر.

## الدائرة
يستخدم الـ LED الموجود على اللوحة، أو أضف LED ومقاومة 220 أوم على الطرف 13.

![الدائرة](images/learn/ex-blink-without-delay-circuit.jpg)
![المخطط](images/learn/ex-blink-without-delay-schematic.jpg)

## الكود
```cpp
const int ledPin = LED_BUILTIN;
int ledState = LOW;

unsigned long previousMillis = 0;   // last time the LED changed
const long interval = 1000;         // blink every 1000 ms

void setup() {
  pinMode(ledPin, OUTPUT);
}

void loop() {
  // other code here keeps running all the time

  unsigned long currentMillis = millis();

  if (currentMillis - previousMillis >= interval) {
    previousMillis = currentMillis;            // remember when

    ledState = (ledState == LOW) ? HIGH : LOW; // toggle
    digitalWrite(ledPin, ledState);
  }
}
```

## كيف يعمل
- تُرجع `millis()` عدد الميلي ثواني منذ بدء اللوحة.
- في كل دورة من `loop()` يتحقق البرنامج هل مرّت `interval` ميلي ثانية منذ آخر تغيير. إن كان كذلك يبدّل حالة الـ LED ويحفظ الوقت.
- لا تتوقف `loop()` أبدًا، فيمكنك قراءة الأزرار والحساسات في الوقت نفسه.

```note
خزّن الأوقات في `unsigned long`، فالنوع `int` يفيض بعد نحو 32 ثانية. وكتابة الشرط بصيغة `currentMillis - previousMillis >= interval` تبقى صحيحة حتى عندما تعود `millis()` إلى الصفر بعد نحو 50 يومًا.
```
