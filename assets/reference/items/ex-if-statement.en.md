---
folder: learn-programming
title: if / else
summary: "Make decisions: turn on an LED when a sensor passes a threshold"
tags: [programming, if, else, condition, threshold]
order: 3
---
`if` runs a block of code only when a condition is true; `else` runs when it isn't.

```cpp
if (condition) {
  // runs when condition is true
} else {
  // runs otherwise
}
```

## Example: threshold alarm
A potentiometer stands in for any analog sensor. When the reading goes above a threshold, the LED turns on.

### Circuit
- Potentiometer: outer legs to **5V** and **GND**, middle leg to **A0**.
- LED + 220 Ω resistor on **pin 13** (or use the on-board LED).

![Circuit](images/learn/ex-if-statement-circuit.jpg)
![Schematic](images/learn/ex-if-statement-schematic.jpg)

### Code
```cpp
const int analogPin = A0;
const int ledPin = 13;
const int threshold = 400;

void setup() {
  pinMode(ledPin, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  int analogValue = analogRead(analogPin);

  if (analogValue > threshold) {
    digitalWrite(ledPin, HIGH);
  } else {
    digitalWrite(ledPin, LOW);
  }

  Serial.println(analogValue);
  delay(1);
}
```

## Conditions you can write
| Condition | True when |
|---|---|
| `x == y` | equal |
| `x != y` | not equal |
| `x > y`, `x < y` | greater / less |
| `x >= y`, `x <= y` | greater or equal / less or equal |
| `a && b` | both are true |
| `a \|\| b` | at least one is true |
| `!a` | `a` is false |

Chain several choices with `else if`:

```cpp
if (temp > 30) {
  Serial.println("hot");
} else if (temp > 18) {
  Serial.println("nice");
} else {
  Serial.println("cold");
}
```

```warning
Use `==` to compare. `if (x = 5)` *assigns* 5 to `x` and is always true.
```
