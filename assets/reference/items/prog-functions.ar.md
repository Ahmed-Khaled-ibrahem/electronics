---
title: الدوال
summary: قسّم الكود إلى كتل مسمّاة قابلة لإعادة الاستخدام
---
**الدالة** كتلة كود لها اسم وتؤدي مهمة واحدة. *تستدعيها* من مكان آخر فتعمل، ثم يكمل البرنامج من حيث توقف.

تساعدك الدوال على:
- **التنظيم**: لكل مهمة اسم؛
- **الكتابة مرة والاستخدام مرارًا**: أصلح الخطأ في مكان واحد؛
- **برامج أقصر وأوضح**.

في كل برنامج دالتان مسبقًا: `setup()` و`loop()`. ودوالك الخاصة تُكتب **خارجهما**، فوقهما أو تحتهما.

## تشريح الدالة

![تشريح الدالة](images/learn/prog-function-anatomy.jpg)

```cpp
int myMultiplyFunction(int x, int y) {
  int result = x * y;
  return result;
}
```

- `int` قبل الاسم هو **نوع القيمة المُرجعة**: نوع ما تعيده الدالة (`void` تعني لا شيء).
- `myMultiplyFunction` هو **الاسم**.
- `(int x, int y)` هي **الوسائط**: القيم الممرَّرة إليها.
- `return` تعيد النتيجة إلى من استدعاها.

## استدعاؤها
```cpp
void setup() {
  Serial.begin(9600);
}

void loop() {
  int k = myMultiplyFunction(2, 3);  // k is 6
  Serial.println(k);
  delay(500);
}

int myMultiplyFunction(int x, int y) {
  return x * y;
}
```

## مثال عملي
قراءة الحساس عدة مرات وأخذ المتوسط تنعّم القراءات المشوّشة. عندما يكون ذلك في دالة تبقى الحلقة نظيفة:

```cpp
int readAverage(int pin, int samples) {
  long total = 0;
  for (int i = 0; i < samples; i++) {
    total += analogRead(pin);
    delay(2);
  }
  return total / samples;
}

void loop() {
  int light = readAverage(A0, 10);
  int temp  = readAverage(A1, 10);
}
```

## دوال لا تُرجع شيئًا
```cpp
void blinkTimes(int pin, int times) {
  for (int i = 0; i < times; i++) {
    digitalWrite(pin, HIGH);
    delay(200);
    digitalWrite(pin, LOW);
    delay(200);
  }
}
```
