---
title: زر يتحكم في LED
summary: أضئ LED ما دام زر الضغط مضغوطًا
---
أول برنامج مدخل ← مخرج: يضيء الـ LED ما دمت تضغط الزر.

## تحتاج إلى
- زر ضغط
- مقاومة 10 كيلو أوم
- لوحة تجارب وأسلاك توصيل
- (يستخدم الـ LED الموجود على اللوحة في الطرف 13)

## الدائرة
- الزر: ساق إلى **5V** والأخرى إلى **الطرف 2**.
- مقاومة 10 كيلو أوم من **الطرف 2** إلى **GND** (سحب للأسفل).

![دائرة الزر](images/learn/ex-button-circuit.jpg)
![مخطط الزر](images/learn/ex-button-schematic.jpg)

## الكود
```cpp
const int buttonPin = 2;
const int ledPin = 13;

int buttonState = 0;

void setup() {
  pinMode(ledPin, OUTPUT);
  pinMode(buttonPin, INPUT);
}

void loop() {
  buttonState = digitalRead(buttonPin);

  if (buttonState == HIGH) {   // pressed
    digitalWrite(ledPin, HIGH);
  } else {
    digitalWrite(ledPin, LOW);
  }
}
```

## كيف يعمل
عند ترك الزر تُبقي المقاومة الطرف 2 عند 0 فولت (`LOW`). عند الضغط يوصله الزر بـ 5 فولت (`HIGH`). ينسخ شرط `if` هذه الحالة إلى الـ LED.

## جرّب
- اعكسه: الـ LED **مطفأ** أثناء الضغط.
- استغنِ عن المقاومة باستخدام مقاومة السحب الداخلية: انظر [مقاومة السحب الداخلية](ref:ex-input-pullup).
- اجعل الزر **يبدّل** حالة الـ LED: انظر [عدّ ضغطات الزر](ref:ex-state-change).
