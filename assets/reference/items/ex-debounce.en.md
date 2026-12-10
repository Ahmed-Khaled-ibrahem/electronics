---
folder: learn-first-sketches
title: Debounce a button
summary: Ignore the noisy contacts of a button to count one clean press
tags: [example, button, debounce, millis, input]
order: 9
---
When a button is pressed, its metal contacts **bounce** for a few milliseconds, switching on and off many times. The board is fast enough to see every bounce as a separate press. **Debouncing** means accepting a change only after it has been stable for a short time.

This sketch toggles an LED each time the button is pressed.

## Circuit
- Button: one leg to **5V**, the other to **pin 2**.
- 10 kΩ resistor from **pin 2** to **GND**.
- LED on pin 13 (on-board).

![Debounce circuit](images/learn/ex-debounce-circuit.jpg)
![Debounce schematic](images/learn/ex-debounce-schematic.jpg)

## Code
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

## How it works
Each raw change restarts a 50 ms timer. Only when the reading has stayed the same for 50 ms does it count as the real state. A press then toggles the LED once, no matter how much the contacts bounced.

```tip
If presses are still doubled, raise `debounceDelay` to 80–100 ms.
```
