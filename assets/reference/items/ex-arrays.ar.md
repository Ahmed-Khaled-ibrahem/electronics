---
title: المصفوفات
summary: خزّن قائمة من القيم تحت اسم واحد
---
**المصفوفة** قائمة من القيم من النوع نفسه مخزّنة تحت اسم واحد. تصل إلى كل قيمة عبر **فهرسها** الذي يبدأ من **0**.

```cpp
int ledPins[] = {2, 7, 4, 6, 5, 3};
// ledPins[0] is 2, ledPins[1] is 7, ... ledPins[5] is 3
```

## مثال: LED بأي ترتيب
ستة LED تضيء بالترتيب المكتوب في المصفوفة، فلا يلزم أن يكون التوصيل متتاليًا.

### الدائرة
ستة LED بمقاومات 220 أوم على **الأطراف 2 إلى 7**، والمهابط إلى **GND**.

![الدائرة](images/learn/ex-arrays-circuit.jpg)
![المخطط](images/learn/ex-arrays-schematic.jpg)

### الكود
```cpp
int timer = 100;
int ledPins[] = {2, 7, 4, 6, 5, 3};
int pinCount = 6;

void setup() {
  for (int i = 0; i < pinCount; i++) {
    pinMode(ledPins[i], OUTPUT);
  }
}

void loop() {
  for (int i = 0; i < pinCount; i++) {
    digitalWrite(ledPins[i], HIGH);
    delay(timer);
    digitalWrite(ledPins[i], LOW);
  }
  for (int i = pinCount - 1; i >= 0; i--) {
    digitalWrite(ledPins[i], HIGH);
    delay(timer);
    digitalWrite(ledPins[i], LOW);
  }
}
```

## معلومات مهمة
- صرّح بالقيم: `int a[] = {1, 2, 3};` أو بالحجم: `int a[10];`.
- الفهارس من `0` إلى `الحجم - 1`.
- احسب الحجم بدل كتابته: `sizeof(ledPins) / sizeof(ledPins[0])`.

```warning
لا تتحقق C++ من الفهارس. قراءة `ledPins[6]` في مصفوفة من 6 عناصر تُرجع قيمة عشوائية، والكتابة فيها قد تعطّل برنامجك.
```
