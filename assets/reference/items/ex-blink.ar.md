---
title: الوميض (Blink)
summary: شغّل LED وأطفئه كل ثانية
---
أبسط شيء تفعله لوحة Arduino ويمكنك *رؤيته*: جعل الـ LED الموجود على اللوحة يومض.

## تحتاج إلى
- لوحة Arduino
- اختياري: LED ومقاومة 220 أوم

## الدائرة
معظم اللوحات فيها LED موصول مسبقًا بأحد الأطراف. الثابت `LED_BUILTIN` يشير إليه دائمًا (الطرف 13 في UNO وNano وMega)، فلا تحتاج إلى أي توصيل.

لتشغيل LED خارجي بدلًا منه، صِل مقاومة 220 أوم من الطرف 13 إلى **الساق الطويلة** للـ LED (المصعد +)، و**الساق القصيرة** (المهبط −) إلى **GND**.

![دائرة Blink](images/learn/ex-blink-circuit.jpg)
![مخطط Blink](images/learn/ex-blink-schematic.jpg)

```note
المقاومة تحدّ من التيار لحماية الـ LED والطرف. مع 5 فولت وLED أحمر (هبوط جهد نحو 2 فولت) تعطي 220 أوم تيارًا يقارب 14 مللي أمبير. استخدم حاسبة مقاومة الـ LED في هذا التطبيق للأنواع الأخرى.
```

## الكود
افتحه من **File > Examples > 01.Basics > Blink** أو اكتب:

```cpp
void setup() {
  pinMode(LED_BUILTIN, OUTPUT);     // the LED pin is an output
}

void loop() {
  digitalWrite(LED_BUILTIN, HIGH);  // LED on
  delay(1000);                      // wait 1 second
  digitalWrite(LED_BUILTIN, LOW);   // LED off
  delay(1000);                      // wait 1 second
}
```

## كيف يعمل
- `pinMode(LED_BUILTIN, OUTPUT)` داخل `setup()` تجعل الطرف مخرجًا.
- `digitalWrite(…, HIGH)` تضع 5 فولت على الطرف فيمر التيار ويضيء الـ LED، و`LOW` تعيده إلى 0 فولت.
- `delay(1000)` تنتظر 1000 ميلي ثانية، ولا تفعل اللوحة شيئًا آخر خلال الانتظار. يشرح [الوميض دون delay](ref:ex-blink-without-delay) كيف تتجنب ذلك.

## جرّب
- اجعله يومض أسرع بـ `delay(100)`.
- اصنع "نبض قلب": وميضان قصيران ثم توقف طويل.
