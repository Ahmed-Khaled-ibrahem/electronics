---
title: إزالة ارتداد الزر (Debounce)
summary: تجاهل اهتزاز تلامس الزر لتحسب ضغطة واحدة نظيفة
---
عند ضغط الزر **ترتد** تلامساته المعدنية لبضع ميلي ثوانٍ، فتتصل وتنفصل مرات عديدة. اللوحة سريعة بما يكفي لترى كل ارتداد كضغطة مستقلة. **إزالة الارتداد** تعني ألا تقبل التغيير إلا بعد أن يستقر لفترة قصيرة.

يبدّل هذا البرنامج حالة الـ LED مع كل ضغطة.

## الدائرة
- الزر: ساق إلى **5V** والأخرى إلى **الطرف 2**.
- مقاومة 10 كيلو أوم من **الطرف 2** إلى **GND**.
- LED على الطرف 13 (الموجود على اللوحة).

![دائرة إزالة الارتداد](images/learn/ex-debounce-circuit.jpg)
![مخطط إزالة الارتداد](images/learn/ex-debounce-schematic.jpg)

## الكود
```cpp
const int buttonPin = 2;
const int ledPin = 13;

int ledState = HIGH;
int buttonState;              // the stable reading
int lastButtonState = LOW;    // the previous raw reading

unsigned long lastDebounceTime = 0;
unsigned long debounceDelay = 50;   // ms

void setup() {
  pinMode(buttonPin, INPUT);
  pinMode(ledPin, OUTPUT);
  digitalWrite(ledPin, ledState);
}

void loop() {
  int reading = digitalRead(buttonPin);

  // the raw reading changed (press or noise): restart the timer
  if (reading != lastButtonState) {
    lastDebounceTime = millis();
  }

  // stable for longer than debounceDelay: accept it
  if ((millis() - lastDebounceTime) > debounceDelay) {
    if (reading != buttonState) {
      buttonState = reading;
      if (buttonState == HIGH) {
        ledState = !ledState;   // toggle on press
      }
    }
  }

  digitalWrite(ledPin, ledState);
  lastButtonState = reading;
}
```

## كيف يعمل
كل تغيّر في القراءة الخام يعيد تشغيل مؤقت مدته 50 ميلي ثانية. لا تُحسب القراءة حالةً حقيقية إلا إذا بقيت ثابتة 50 ميلي ثانية. بعدها تبدّل الضغطة حالة الـ LED مرة واحدة مهما ارتدت التلامسات.

```tip
إن بقيت الضغطات مزدوجة، ارفع `debounceDelay` إلى 80–100 ميلي ثانية.
```
