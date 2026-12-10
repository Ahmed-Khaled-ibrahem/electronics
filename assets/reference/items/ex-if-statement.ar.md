---
title: if / else
summary: "اتخذ قرارات: أضئ LED عندما يتجاوز الحساس حدًا معينًا"
---
تنفّذ `if` كتلة كود فقط عندما يكون الشرط صحيحًا، و`else` تُنفَّذ عندما لا يكون كذلك.

```cpp
if (condition) {
  // runs when condition is true
} else {
  // runs otherwise
}
```

## مثال: إنذار عند تجاوز حد
تمثّل المقاومة المتغيرة أي حساس تناظري. عندما تتجاوز القراءة حدًا معينًا يضيء الـ LED.

### الدائرة
- المقاومة المتغيرة: الساقان الطرفيتان إلى **5V** و**GND**، والوسطى إلى **A0**.
- LED ومقاومة 220 أوم على **الطرف 13** (أو استخدم الـ LED الموجود على اللوحة).

![الدائرة](images/learn/ex-if-statement-circuit.jpg)
![المخطط](images/learn/ex-if-statement-schematic.jpg)

### الكود
```cpp
const int analogPin = A0;
const int ledPin = 13;
const int threshold = 400;

void setup() {
  pinMode(ledPin, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  int analogValue = analogRead(analogPin);

  if (analogValue > threshold) {
    digitalWrite(ledPin, HIGH);
  } else {
    digitalWrite(ledPin, LOW);
  }

  Serial.println(analogValue);
  delay(1);
}
```

## الشروط التي يمكنك كتابتها
| الشرط | صحيح عندما |
|---|---|
| `x == y` | متساويان |
| `x != y` | غير متساويين |
| `x > y`, `x < y` | أكبر / أصغر |
| `x >= y`, `x <= y` | أكبر أو يساوي / أصغر أو يساوي |
| `a && b` | كلاهما صحيح |
| `a \|\| b` | أحدهما على الأقل صحيح |
| `!a` | `a` خاطئ |

اربط عدة خيارات بـ `else if`:

```cpp
if (temp > 30) {
  Serial.println("hot");
} else if (temp > 18) {
  Serial.println("nice");
} else {
  Serial.println("cold");
}
```

```warning
استخدم `==` للمقارنة. كتابة `if (x = 5)` *تُسند* 5 إلى `x` وتكون صحيحة دائمًا.
```
