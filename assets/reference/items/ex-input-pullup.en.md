---
folder: learn-first-sketches
title: Input pull-up
summary: Read a button with no external resistor using INPUT_PULLUP
tags: [example, button, pullup, INPUT_PULLUP, beginner]
order: 7
---
Every digital pin has a built-in **pull-up resistor** (about 20–50 kΩ) to 5 V. Turn it on with `INPUT_PULLUP` and you can wire a button with **no extra resistor**.

## Circuit
- One leg of the button to **pin 2**.
- The other leg to **GND**.

![Input pull-up circuit](images/learn/ex-input-pullup-circuit.jpg)
![Input pull-up schematic](images/learn/ex-input-pullup-schematic.jpg)

## Code
```cpp
void setup() {
  Serial.begin(9600);
  pinMode(2, INPUT_PULLUP);
  pinMode(13, OUTPUT);
}

void loop() {
  int sensorVal = digitalRead(2);
  Serial.println(sensorVal);

  // with a pull-up the logic is inverted:
  // released = HIGH, pressed = LOW
  if (sensorVal == HIGH) {
    digitalWrite(13, LOW);
  } else {
    digitalWrite(13, HIGH);
  }
}
```

## How it works
The internal resistor holds the pin at `HIGH` while the button is open. Pressing it connects the pin straight to GND, so it reads `LOW`.

```tip
**Pressed = LOW** with a pull-up. That inverted logic is normal: it's the most common way to wire buttons, since it needs fewer parts.
```
