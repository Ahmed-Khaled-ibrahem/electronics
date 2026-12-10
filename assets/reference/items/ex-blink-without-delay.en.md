---
folder: learn-first-sketches
title: Blink without delay
summary: Use millis() so the board can do other things while it waits
tags: [example, millis, timing, led, multitasking]
order: 8
---
`delay()` freezes the whole program: while it waits, buttons are ignored and sensors aren't read. The fix is to **check the clock** instead of waiting.

Think of cooking: you don't stare at the oven for 10 minutes. You note the time, do other things, and glance at the clock now and then.

## Circuit
Uses the on-board LED. Or add an LED + 220 Ω resistor on pin 13.

![Circuit](images/learn/ex-blink-without-delay-circuit.jpg)
![Schematic](images/learn/ex-blink-without-delay-schematic.jpg)

## Code
```cpp
const int ledPin = LED_BUILTIN;
int ledState = LOW;

unsigned long previousMillis = 0;   // last time the LED changed
const long interval = 1000;         // blink every 1000 ms

void setup() {
  pinMode(ledPin, OUTPUT);
}

void loop() {
  // other code here keeps running all the time

  unsigned long currentMillis = millis();

  if (currentMillis - previousMillis >= interval) {
    previousMillis = currentMillis;            // remember when

    ledState = (ledState == LOW) ? HIGH : LOW; // toggle
    digitalWrite(ledPin, ledState);
  }
}
```

## How it works
- `millis()` returns the milliseconds since the board started.
- Each pass through `loop()` checks whether `interval` ms have passed since the last change. If yes, it toggles the LED and saves the time.
- `loop()` never blocks, so you can read buttons and sensors at the same time.

```note
Store times in `unsigned long`. `int` overflows after about 32 seconds. Writing it as `currentMillis - previousMillis >= interval` also stays correct when `millis()` wraps around after about 50 days.
```
