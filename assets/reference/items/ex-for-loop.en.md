---
folder: learn-programming
title: for loops
summary: "Repeat code a set number of times: an LED chaser"
tags: [programming, for, loop, led]
order: 4
---
A `for` loop repeats code a known number of times.

```cpp
for (int i = 0; i < 5; i++) {
  // runs with i = 0, 1, 2, 3, 4
}
```

It has three parts, separated by `;`:
1. **start**: `int i = 0` runs once at the beginning;
2. **condition**: `i < 5` is checked before each pass; the loop stops when it is false;
3. **step**: `i++` (add 1) runs after each pass.

## Example: LED chaser
Six LEDs light up one after another, then back again.

### Circuit
Six LEDs, each with a 220 Ω resistor, on **pins 2 to 7**; all cathodes to **GND**.

![Circuit](images/learn/ex-for-loop-circuit.jpg)
![Schematic](images/learn/ex-for-loop-schematic.jpg)

### Code
```cpp
int timer = 100;   // ms per LED

void setup() {
  for (int thisPin = 2; thisPin < 8; thisPin++) {
    pinMode(thisPin, OUTPUT);
  }
}

void loop() {
  // pin 2 up to pin 7
  for (int thisPin = 2; thisPin < 8; thisPin++) {
    digitalWrite(thisPin, HIGH);
    delay(timer);
    digitalWrite(thisPin, LOW);
  }

  // pin 7 down to pin 2
  for (int thisPin = 7; thisPin >= 2; thisPin--) {
    digitalWrite(thisPin, HIGH);
    delay(timer);
    digitalWrite(thisPin, LOW);
  }
}
```

## How it works
Instead of writing `pinMode()` six times, one loop does it for pins 2 to 7. The second loop counts **down** with `thisPin--`.

```tip
Pins don't have to be in a row. Put them in an [array](ref:ex-arrays) and loop over the array instead.
```
