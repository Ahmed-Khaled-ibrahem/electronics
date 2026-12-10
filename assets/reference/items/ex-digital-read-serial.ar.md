---
title: قراءة زر (تسلسلي)
summary: اقرأ زر ضغط واطبع حالته على الشاشة التسلسلية
---
يقرأ هذا المثال زر ضغط ويرسل حالته إلى حاسوبك عبر USB، لتراها في **الشاشة التسلسلية** (Serial Monitor).

## تحتاج إلى
- زر ضغط
- مقاومة 10 كيلو أوم
- لوحة تجارب وأسلاك توصيل

## الدائرة
- إحدى ساقي الزر إلى **5V**.
- الساق الأخرى إلى **الطرف 2**، ومنها عبر مقاومة 10 كيلو أوم إلى **GND**.

![دائرة الزر](images/learn/ex-digital-read-serial-circuit.jpg)
![مخطط الزر](images/learn/ex-digital-read-serial-schematic.jpg)

عندما يكون الزر **مفتوحًا** تسحب المقاومة الطرف 2 إلى GND فيقرأ `LOW` ‏(0). وعند **الضغط** يوصل الزر الطرف بـ 5 فولت فيقرأ `HIGH` ‏(1).

```warning
بدون المقاومة يكون الطرف **عائمًا**: غير موصول بشيء، فيلتقط التشويش ويقرأ HIGH أو LOW عشوائيًا. لهذا تلزم مقاومة سحب للأسفل (أو للأعلى).
```

## الكود
```cpp
int pushButton = 2;

void setup() {
  Serial.begin(9600);         // start serial at 9600 bits per second
  pinMode(pushButton, INPUT);
}

void loop() {
  int buttonState = digitalRead(pushButton);
  Serial.println(buttonState);
  delay(1);                   // short pause for stability
}
```

## كيف يعمل
- `Serial.begin(9600)` تفتح اتصالًا تسلسليًا مع الحاسوب بسرعة 9600 بود.
- `digitalRead(2)` تُرجع `HIGH` ‏(1) أو `LOW` ‏(0).
- `Serial.println()` ترسل القيمة متبوعة بسطر جديد.

افتح **Tools > Serial Monitor** واضبطه على **9600 baud** واضغط الزر: سيتحول التدفق من `0` إلى `1`. جرّب **Tools > Serial Plotter** أيضًا.
