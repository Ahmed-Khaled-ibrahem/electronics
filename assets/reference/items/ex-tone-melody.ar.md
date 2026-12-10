---
title: عزف لحن
summary: أصدر أصواتًا بـ tone() وطنّان بيزو
---
تولّد `tone(pin, frequency, duration)` موجة مربعة يحوّلها الطنّان أو السماعة الصغيرة إلى صوت.

## تحتاج إلى
- طنّان بيزو، أو سماعة 8 أوم مع مقاومة 100 أوم على التوالي
- أسلاك توصيل

## الدائرة
الطرف **+** للطنّان إلى **الطرف 8**، والساق الأخرى إلى **GND**.

![دائرة اللحن](images/learn/ex-tone-melody-circuit.jpg)
![مخطط اللحن](images/learn/ex-tone-melody-schematic.jpg)

## الكود
المثال في **File > Examples > 02.Digital > toneMelody** يتضمن تبويب `pitches.h` فيه كل النغمات. هذه النسخة المختصرة تعرّف النغمات التي تستخدمها فقط:

```cpp
#define NOTE_G3 196
#define NOTE_A3 220
#define NOTE_B3 247
#define NOTE_C4 262

int melody[] = {
  NOTE_C4, NOTE_G3, NOTE_G3, NOTE_A3, NOTE_G3, 0, NOTE_B3, NOTE_C4
};

// 4 = quarter note, 8 = eighth note
int noteDurations[] = { 4, 8, 8, 4, 4, 4, 4, 4 };

void setup() {
  for (int thisNote = 0; thisNote < 8; thisNote++) {
    int noteDuration = 1000 / noteDurations[thisNote];
    tone(8, melody[thisNote], noteDuration);

    // a short gap between notes: 30 % of the note length
    int pauseBetweenNotes = noteDuration * 1.30;
    delay(pauseBetweenNotes);
    noTone(8);
  }
}

void loop() {
  // plays once; press reset to hear it again
}
```

## كيف يعمل
- `melody[]` و`noteDurations[]` **مصفوفتان**: قوائم من القيم. العنصر `i` في الأولى يقابل العنصر `i` في الثانية.
- ربع النغمة يستمر 1000 / 4 = 250 ميلي ثانية، وثُمنها 125 ميلي ثانية.
- التردد `0` يعني صمتًا.
- `noTone(8)` توقف الصوت.

```note
لا يمكن تشغيل أكثر من `tone()` واحدة في الوقت نفسه، وفي UNO تتعارض مع PWM على الطرفين 3 و11.
```
