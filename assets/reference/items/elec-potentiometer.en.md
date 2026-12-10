---
folder: learn-electronics
title: Potentiometers
summary: "Variable resistors as knobs: mix colors with an RGB LED"
tags: [potentiometer, analog, rgb, led, map, knob]
order: 5
---
A **potentiometer** (pot) is a resistor with a sliding contact called the **wiper**. Its two outer pins connect to the ends of a resistive track; the middle pin moves along it as you turn the shaft.

Wired as a **voltage divider** (outer pins to 5 V and GND), the middle pin gives any voltage between 0 V and 5 V, which is perfect for `analogRead()`.

## Example: RGB color mixer
Three pots set the red, green and blue brightness of an RGB LED.

### Circuit
- Three pots: outer legs to **5V** and **GND**; wipers to **A0**, **A1**, **A2**.
- RGB LED (common cathode): red, green and blue legs through 220 Ω resistors to **pins 9, 10, 11**; the long leg to **GND**.

![RGB mixer circuit](images/learn/elec-pot-rgb.jpg)

### Code
```cpp
const int redPot = A0, greenPot = A1, bluePot = A2;
const int redPin = 9, greenPin = 10, bluePin = 11;

void setup() {
  pinMode(redPin, OUTPUT);
  pinMode(greenPin, OUTPUT);
  pinMode(bluePin, OUTPUT);
}

void loop() {
  analogWrite(redPin,   map(analogRead(redPot),   0, 1023, 0, 255));
  analogWrite(greenPin, map(analogRead(greenPot), 0, 1023, 0, 255));
  analogWrite(bluePin,  map(analogRead(bluePot),  0, 1023, 0, 255));
}
```

## Choosing a pot
- **10 kΩ linear** ("B" taper, e.g. B10K) is the standard for Arduino inputs.
- **Logarithmic** ("A" taper) is meant for audio volume knobs.
- **Trimmers** are tiny pots adjusted with a screwdriver, used for one-time settings.
