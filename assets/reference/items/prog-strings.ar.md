---
title: التعامل مع النصوص (String)
summary: ادمج النصوص وقارنها وابحث فيها وحوّلها
---
يخزّن كائن `String` النص ويوفّر دوال مفيدة للتعامل معه، وهذا مفيد عند إرسال الرسائل عبر الاتصال التسلسلي أو قراءة الأوامر.

## الإنشاء والدمج
```cpp
String greeting = "Hello";
String name = "Arduino";
String message = greeting + ", " + name + "!";  // "Hello, Arduino!"

int sensor = analogRead(A0);
String line = "A0 = " + String(sensor);          // numbers become text
message += " Bye.";                              // append
```

## الطول وحالة الأحرف والتقليم
```cpp
String s = "  Hello World  ";
s.length();        // 15
s.trim();          // "Hello World" (removes spaces at both ends)
s.toUpperCase();   // "HELLO WORLD"
s.toLowerCase();   // "hello world"
```

## المقارنة والبحث
```cpp
String cmd = "led on";
cmd == "led on";          // true
cmd.equalsIgnoreCase("LED ON");  // true
cmd.startsWith("led");    // true
cmd.endsWith("off");      // false
cmd.indexOf("on");        // 4 (position), -1 if not found
cmd.substring(4);         // "on"
cmd.charAt(0);            // 'l'
cmd.replace("on", "off"); // cmd is now "led off"
```

## تحويل النص إلى رقم
```cpp
String input = "123";
int value = input.toInt();       // 123
float f = String("3.14").toFloat();
```

## مثال: أوامر من الشاشة التسلسلية
اكتب `on` أو `off` في الشاشة التسلسلية (نهاية السطر: **Newline**):

```cpp
void setup() {
  Serial.begin(9600);
  pinMode(LED_BUILTIN, OUTPUT);
}

void loop() {
  if (Serial.available()) {
    String cmd = Serial.readStringUntil('\n');
    cmd.trim();
    if (cmd == "on") {
      digitalWrite(LED_BUILTIN, HIGH);
    } else if (cmd == "off") {
      digitalWrite(LED_BUILTIN, LOW);
    } else {
      Serial.println("Unknown: " + cmd);
    }
  }
}
```

```tip
يعمل هذا أيضًا مع طرفيات BLE والبلوتوث وMQTT في هذا التطبيق، فهي ترسل النص بالطريقة نفسها.
```

```note
في اللوحات ذات الذاكرة القليلة (UNO: ‏2 كيلوبايت) قد يؤدي إنشاء نصوص String طويلة كثيرة داخل `loop()` إلى تجزئة الذاكرة. للرسائل البسيطة اطبع الأجزاء واحدًا تلو الآخر بـ `Serial.print()` بدلًا من ذلك.
```
