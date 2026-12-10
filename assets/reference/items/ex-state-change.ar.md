---
title: عدّ ضغطات الزر
summary: اكتشف لحظة تغيّر حالة الزر (كشف الحافة)
---
كثيرًا لا يهمك هل الزر **مضغوط**، بل **متى أصبح** مضغوطًا. تلك اللحظة هي **تغيّر الحالة** (أو الحافة). يعدّ هذا البرنامج الضغطات ويضيء الـ LED كل رابع ضغطة.

## الدائرة
- الزر: ساق إلى **5V** والأخرى إلى **الطرف 2**.
- مقاومة 10 كيلو أوم من **الطرف 2** إلى **GND**.
- LED على الطرف 13.

![الدائرة](images/learn/ex-state-change-circuit.jpg)
![المخطط](images/learn/ex-state-change-schematic.jpg)

## الكود
```cpp
const int buttonPin = 2;
const int ledPin = 13;

int buttonPushCounter = 0;
int buttonState = 0;
int lastButtonState = 0;

void setup() {
  pinMode(buttonPin, INPUT);
  pinMode(ledPin, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  buttonState = digitalRead(buttonPin);

  if (buttonState != lastButtonState) {   // it changed
    if (buttonState == HIGH) {            // ...from released to pressed
      buttonPushCounter++;
      Serial.print("pushes: ");
      Serial.println(buttonPushCounter);
    } else {
      Serial.println("off");
    }
    delay(50);                            // simple debounce
  }
  lastButtonState = buttonState;          // remember for next time

  // LED on every 4th press (% is the remainder)
  if (buttonPushCounter % 4 == 0) {
    digitalWrite(ledPin, HIGH);
  } else {
    digitalWrite(ledPin, LOW);
  }
}
```

## كيف يعمل
يتذكر البرنامج القراءة السابقة في `lastButtonState`. عندما تختلف القراءة الجديدة وتكون `HIGH` فهذا يعني أن الزر ضُغط للتو، فيزيد العداد مرة واحدة لكل ضغطة مهما طال الضغط.

العبارة `buttonPushCounter % 4` هي باقي القسمة على 4، وتساوي `0` في الضغطات 4 و8 و12…
