---
title: حلقات for
summary: "كرّر الكود عددًا محددًا من المرات: مطاردة الأضواء"
---
تكرر حلقة `for` الكود عددًا معروفًا من المرات.

```cpp
for (int i = 0; i < 5; i++) {
  // runs with i = 0, 1, 2, 3, 4
}
```

لها ثلاثة أجزاء يفصل بينها `;`:
1. **البداية**: `int i = 0` تُنفَّذ مرة واحدة في البدء؛
2. **الشرط**: `i < 5` يُفحص قبل كل دورة، وتتوقف الحلقة عندما يصبح خاطئًا؛
3. **الخطوة**: `i++` (زِد 1) تُنفَّذ بعد كل دورة.

## مثال: مطاردة الأضواء
ستة LED تضيء واحدًا تلو الآخر ثم تعود.

### الدائرة
ستة LED، لكلٍّ منها مقاومة 220 أوم، على **الأطراف 2 إلى 7**، وكل المهابط إلى **GND**.

![الدائرة](images/learn/ex-for-loop-circuit.jpg)
![المخطط](images/learn/ex-for-loop-schematic.jpg)

### الكود
```cpp
int timer = 100;   // ms per LED

void setup() {
  for (int thisPin = 2; thisPin < 8; thisPin++) {
    pinMode(thisPin, OUTPUT);
  }
}

void loop() {
  // pin 2 up to pin 7
  for (int thisPin = 2; thisPin < 8; thisPin++) {
    digitalWrite(thisPin, HIGH);
    delay(timer);
    digitalWrite(thisPin, LOW);
  }

  // pin 7 down to pin 2
  for (int thisPin = 7; thisPin >= 2; thisPin--) {
    digitalWrite(thisPin, HIGH);
    delay(timer);
    digitalWrite(thisPin, LOW);
  }
}
```

## كيف يعمل
بدل كتابة `pinMode()` ست مرات، تضبط حلقة واحدة الأطراف من 2 إلى 7. والحلقة الثانية تعدّ **تنازليًا** بـ `thisPin--`.

```tip
لا يلزم أن تكون الأطراف متتالية. ضعها في [مصفوفة](ref:ex-arrays) وكرّر على المصفوفة بدلًا من ذلك.
```
