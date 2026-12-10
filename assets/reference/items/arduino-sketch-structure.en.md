---
folder: learn-start
title: Anatomy of a sketch
summary: Comments, variables, functions, setup() and loop() explained with Blink
tags: [arduino, sketch, setup, loop, beginner, programming]
order: 4
---
A **sketch** is what Arduino calls a program: the code you upload and run on the board. Here is Blink, line by line.

```cpp
/*
  Blink
  Turns an LED on for one second, then off for one second, repeatedly.
*/

int ledPin = 13;               // LED connected to digital pin 13

void setup() {
  pinMode(ledPin, OUTPUT);     // set the pin as an output
}

void loop() {
  digitalWrite(ledPin, HIGH);  // LED on
  delay(1000);                 // wait one second
  digitalWrite(ledPin, LOW);   // LED off
  delay(1000);                 // wait one second
}
```

## Comments
Everything between `/*` and `*/`, and everything after `//` on a line, is a **comment**. The board ignores it; it's there to explain the code to people (including future you).

## Variables
`int ledPin = 13;` creates a **variable**: a named place to store a value. Its name is `ledPin`, its type is `int` (a whole number) and its value is 13. Using a name instead of the bare number means you change the pin in one place only. More in [Variables](ref:prog-variables).

## Functions
A **function** is a named block of code. `void setup() { … }` *defines* a function; the code between `{` and `}` is its body. `pinMode(ledPin, OUTPUT);` *calls* a function, passing it two **parameters**.

The three functions Blink uses:
- `pinMode(pin, OUTPUT)` / `pinMode(pin, INPUT)`: sets a pin's direction.
- `digitalWrite(pin, HIGH)` puts 5 V (or 3.3 V) on the pin; `LOW` connects it to 0 V.
- `delay(ms)` waits. 1000 ms is one second.

## setup() and loop()
Every sketch has these two special functions:
- `setup()` runs **once**, when the board starts or is reset. Set pin modes and start libraries here.
- `loop()` runs **again and again** forever. This is where your program does its work.

The smallest valid sketch is just the two of them, empty:

```cpp
void setup() {
  // put your setup code here, to run once
}

void loop() {
  // put your main code here, to run repeatedly
}
```

## Try it
1. Make the LED stay on for 100 ms and off for 1000 ms.
2. Make the LED turn on when the sketch starts and stay on. (Hint: you only need `setup()`.)
