---
folder: learn-first-sketches
title: Count button presses
summary: Detect the moment a button changes state (edge detection)
tags: [example, button, state change, edge, counter]
order: 10
---
Often you don't care whether a button **is** pressed, but **when it becomes** pressed. That moment is a **state change** (or edge). This sketch counts presses and turns the LED on every fourth one.

## Circuit
- Button: one leg to **5V**, the other to **pin 2**.
- 10 kΩ resistor from **pin 2** to **GND**.
- LED on pin 13.

![Circuit](images/learn/ex-state-change-circuit.jpg)
![Schematic](images/learn/ex-state-change-schematic.jpg)

## Code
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

## How it works
The sketch remembers the previous reading in `lastButtonState`. When the new reading differs and is `HIGH`, the button was just pressed, so the counter goes up once per press, however long you hold it.

`buttonPushCounter % 4` is the remainder after dividing by 4. It is `0` on presses 4, 8, 12…
