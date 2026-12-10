---
folder: learn-programming
title: Variables
summary: Store values, change them, and understand scope
tags: [programming, variables, scope, types, beginner]
order: 1
---
A **variable** is a place to store a piece of data. It has a **name**, a **type** and a **value**.

```cpp
int pin = 13;
```

This *declaration* creates a variable named `pin`, of type `int`, with the value 13. Later, the name stands for the value:

```cpp
pinMode(pin, OUTPUT);   // same as pinMode(13, OUTPUT)
```

Why not just write 13? Because you write the number **once**. To move the LED to pin 12 you change one line, and a good name (`ledPin`, `buttonPin`) explains what the number means.

## Changing a value
Use `=` to **assign** a new value. The type stays the same; only the value changes:

```cpp
pin = 12;
```

Assigning one variable to another copies the value. Changing one later doesn't affect the other:

```cpp
int pin = 13;
int pin2 = pin;   // pin2 is 13
pin = 12;         // pin is 12, pin2 is still 13
```

## Scope: where a variable can be used
A variable declared **outside** all functions is **global**: every function can use it.

```cpp
int pin = 13;           // global

void setup() {
  pinMode(pin, OUTPUT);
}

void loop() {
  digitalWrite(pin, HIGH);
}
```

A variable declared **inside** a function is **local** to it:

```cpp
void setup() {
  int pin = 13;         // only exists inside setup()
  pinMode(pin, OUTPUT);
}

void loop() {
  digitalWrite(pin, LOW);  // error: 'pin' was not declared in this scope
}
```

Why not make everything global? Local variables make code easier to follow: when a value is wrong, there's only one function that could have changed it.

## Choosing a type
| Type | Use it for |
|---|---|
| `int` | Pins, counters, sensor readings |
| `unsigned long` | Time from `millis()` |
| `float` | Values with decimals (voltage, temperature) |
| `bool` | On/off states |
| `byte` | Small numbers 0–255 (saves memory) |

```tip
Use `const` for values that never change: `const int ledPin = 13;`. The compiler then stops you from changing it by mistake.
```
