---
folder: learn-programming
title: Arrays
summary: Store a list of values under one name
tags: [programming, array, list, loop, led]
order: 7
---
An **array** is a list of values of the same type, stored under one name. You get each value by its **index**, starting at **0**.

```cpp
int ledPins[] = {2, 7, 4, 6, 5, 3};
// ledPins[0] is 2, ledPins[1] is 7, ... ledPins[5] is 3
```

## Example: LEDs in any order
Six LEDs light up in the order listed in the array, so the wiring doesn't have to be in sequence.

### Circuit
Six LEDs with 220 Ω resistors on **pins 2 to 7**, cathodes to **GND**.

![Circuit](images/learn/ex-arrays-circuit.jpg)
![Schematic](images/learn/ex-arrays-schematic.jpg)

### Code
```cpp
int timer = 100;
int ledPins[] = {2, 7, 4, 6, 5, 3};
int pinCount = 6;

void setup() {
  for (int i = 0; i < pinCount; i++) {
    pinMode(ledPins[i], OUTPUT);
  }
}

void loop() {
  for (int i = 0; i < pinCount; i++) {
    digitalWrite(ledPins[i], HIGH);
    delay(timer);
    digitalWrite(ledPins[i], LOW);
  }
  for (int i = pinCount - 1; i >= 0; i--) {
    digitalWrite(ledPins[i], HIGH);
    delay(timer);
    digitalWrite(ledPins[i], LOW);
  }
}
```

## Things to know
- Declare with values: `int a[] = {1, 2, 3};` or with a size: `int a[10];`.
- Indexes go from `0` to `size - 1`.
- Compute the size instead of typing it: `sizeof(ledPins) / sizeof(ledPins[0])`.

```warning
C++ does not check indexes. Reading `ledPins[6]` in a 6-item array returns garbage, and writing to it can crash your program.
```
