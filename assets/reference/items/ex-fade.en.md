---
folder: learn-first-sketches
title: Fade
summary: Fade an LED in and out with analogWrite() and PWM
tags: [example, led, pwm, analogWrite, beginner]
order: 2
---
`analogWrite()` uses **PWM** (pulse-width modulation): it switches a pin on and off very fast, and the ratio of on-time to off-time sets the brightness. Here it fades an LED smoothly.

## You need
- LED and 220 Ω resistor
- Breadboard and jumper wires

## Circuit
Connect the LED's **long leg** (anode) through the 220 Ω resistor to **pin 9**, and the **short leg** (cathode) to **GND**. Pin 9 is a PWM pin (marked `~`).

![Fade circuit](images/learn/ex-fade-circuit.jpg)
![Fade schematic](images/learn/ex-fade-schematic.jpg)

## Code
```cpp
int led = 9;          // PWM pin the LED is on
int brightness = 0;   // current brightness
int fadeAmount = 5;   // how much to change each step

void setup() {
  pinMode(led, OUTPUT);
}

void loop() {
  analogWrite(led, brightness);       // 0 = off, 255 = full
  brightness = brightness + fadeAmount;

  // reverse direction at either end
  if (brightness <= 0 || brightness >= 255) {
    fadeAmount = -fadeAmount;
  }
  delay(30);                          // speed of the fade
}
```

## How it works
- `analogWrite(pin, value)` takes a value from 0 (always off) to 255 (always on). 127 means on half the time, so the LED looks half as bright.
- Every pass through `loop()`, `brightness` grows by `fadeAmount`.
- At 0 or 255, `fadeAmount` flips sign (5 → −5), so the fade changes direction.
- The `delay(30)` controls the speed. Try 10 or 100.

```tip
Only pins marked with `~` support PWM. On the UNO these are 3, 5, 6, 9, 10 and 11. See [Analog output (PWM)](ref:mcu-analog-output).
```
