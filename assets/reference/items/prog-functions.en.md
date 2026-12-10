---
folder: learn-programming
title: Functions
summary: Split your code into reusable named blocks
tags: [programming, functions, return, parameters, beginner]
order: 2
---
A **function** is a named block of code that does one job. You *call* it from elsewhere, it runs, and the program continues where it left off.

Functions help you:
- **stay organized**: each job has a name;
- **write once, use many times**: fix a bug in one place;
- **keep sketches short and readable**.

Every sketch already has two functions, `setup()` and `loop()`. Your own functions go **outside** them, above or below.

## Anatomy of a function

![Anatomy of a function](images/learn/prog-function-anatomy.jpg)

```cpp
int myMultiplyFunction(int x, int y) {
  int result = x * y;
  return result;
}
```

- `int` before the name is the **return type**: the kind of value it gives back (`void` means nothing).
- `myMultiplyFunction` is the **name**.
- `(int x, int y)` are the **parameters**: values passed in.
- `return` sends the result back to the caller.

## Calling it
```cpp
void setup() {
  Serial.begin(9600);
}

void loop() {
  int k = myMultiplyFunction(2, 3);  // k is 6
  Serial.println(k);
  delay(500);
}

int myMultiplyFunction(int x, int y) {
  return x * y;
}
```

## A practical example
Reading a sensor several times and averaging smooths noisy readings. As a function, the loop stays clean:

```cpp
int readAverage(int pin, int samples) {
  long total = 0;
  for (int i = 0; i < samples; i++) {
    total += analogRead(pin);
    delay(2);
  }
  return total / samples;
}

void loop() {
  int light = readAverage(A0, 10);
  int temp  = readAverage(A1, 10);
}
```

## Functions that return nothing
```cpp
void blinkTimes(int pin, int times) {
  for (int i = 0; i < times; i++) {
    digitalWrite(pin, HIGH);
    delay(200);
    digitalWrite(pin, LOW);
    delay(200);
  }
}
```
