---
title: مرجع Arduino السريع
summary: الدوال والأنواع والعمليات التي تستخدمها يوميًا
---
## البنية
| | |
|---|---|
| `setup()` | تعمل مرة واحدة عند البدء |
| `loop()` | تعمل مرارًا بعد `setup()` |
| `delay(ms)` | توقف البرنامج مؤقتًا (لا يعمل شيء آخر خلالها) |
| `millis()` | الميلي ثواني منذ بدء اللوحة، للتوقيت دون إيقاف البرنامج |

```cpp
unsigned long previous = 0;

void loop() {
  if (millis() - previous >= 1000) {  // every second, without delay()
    previous = millis();
    // do something
  }
}
```

## الأطراف
| الدالة | ما تفعله |
|---|---|
| `pinMode(pin, OUTPUT)` | تجعل الطرف مخرجًا (`INPUT` و`INPUT_PULLUP` للمدخلات) |
| `digitalWrite(pin, HIGH)` | تضبط المخرج على `HIGH` أو `LOW` |
| `digitalRead(pin)` | تُرجع `HIGH` أو `LOW` |
| `analogRead(A0)` | تقرأ الجهد كقيمة 0–1023 |
| `analogWrite(pin, 0–255)` | خرج PWM على الأطراف المعلَّمة بـ `~` |

## الاتصال التسلسلي
```cpp
void setup() {
  Serial.begin(9600);            // start serial at 9600 baud
}

void loop() {
  Serial.print("Value: ");       // print without a new line
  Serial.println(analogRead(A0)); // print with a new line
  if (Serial.available() > 0) {  // data received?
    char c = Serial.read();      // read one byte
  }
  delay(500);
}
```
افتح **Tools > Serial Monitor** واختر سرعة البود نفسها لرؤية المخرجات.

## أنواع البيانات
| النوع | يخزّن | مثال |
|---|---|---|
| `bool` | `true` / `false` | `bool on = true;` |
| `byte` | من 0 إلى 255 | `byte level = 200;` |
| `int` | عدد صحيح (من −32,768 إلى 32,767 في UNO) | `int count = 0;` |
| `long` | عدد صحيح أكبر | `long steps = 100000;` |
| `unsigned long` | من 0 إلى نحو 4 مليارات؛ استخدمه مع `millis()` | `unsigned long t = millis();` |
| `float` | عدد عشري | `float volts = 3.3;` |
| `char` | حرف واحد | `char letter = 'A';` |
| `String` | نص | `String name = "Arduino";` |

## الدوال
```cpp
int add(int a, int b) {   // return type, name, parameters
  return a + b;
}

int sum = add(2, 3);      // sum is 5
```

## الشروط والحلقات
```cpp
if (x > 10) {
  // ...
} else if (x > 5) {
  // ...
} else {
  // ...
}

for (int i = 0; i < 10; i++) {
  // runs 10 times
}

while (digitalRead(2) == HIGH) {
  // runs while the pin is HIGH
}
```

## العمليات
| حسابية | مقارنة | منطقية | مركّبة |
|---|---|---|---|
| `+ - * /` | `==` يساوي | `&&` و | `x++` زِد 1 |
| `%` باقي القسمة | `!=` لا يساوي | `\|\|` أو | `x--` أنقص 1 |
| `=` إسناد | `< > <= >=` | `!` نفي | `x += 5` |

```warning
`=` للإسناد و`==` للمقارنة. كتابة `if (x = 5)` خطأ شائع: إنها تضع 5 في `x` وتكون صحيحة دائمًا.
```
