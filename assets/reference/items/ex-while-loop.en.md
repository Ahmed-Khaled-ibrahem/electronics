---
folder: learn-programming
title: while loops
summary: Repeat code as long as a condition stays true
tags: [programming, while, loop, calibration]
order: 5
---
A `while` loop keeps running **as long as** its condition is true. Use it when you don't know in advance how many times to repeat.

```cpp
while (condition) {
  // repeats until condition becomes false
}
```

## Example: calibrate while a button is held
While the button is held, the sketch records the lowest and highest values a light sensor gives. When released, it uses that range to set an LED's brightness.

### Circuit
- Photoresistor from **5V** to **A0**, and a 10 kΩ resistor from **A0** to **GND**.
- Button from **5V** to **pin 2**, with 10 kΩ from **pin 2** to **GND**.
- LED + 220 Ω resistor on **pin 9**. The on-board LED on pin 13 shows calibration.

![Circuit](images/learn/ex-while-loop-circuit.jpg)
![Schematic](images/learn/ex-while-loop-schematic.jpg)

### Code
```cpp
const int sensorPin = A0;
const int ledPin = 9;
const int indicatorLedPin = 13;
const int buttonPin = 2;

int sensorMin = 1023;
int sensorMax = 0;
int sensorValue = 0;

void setup() {
  pinMode(indicatorLedPin, OUTPUT);
  pinMode(ledPin, OUTPUT);
  pinMode(buttonPin, INPUT);
}

void loop() {
  while (digitalRead(buttonPin) == HIGH) {
    calibrate();
  }
  digitalWrite(indicatorLedPin, LOW);

  sensorValue = analogRead(sensorPin);
  sensorValue = map(sensorValue, sensorMin, sensorMax, 0, 255);
  sensorValue = constrain(sensorValue, 0, 255);
  analogWrite(ledPin, sensorValue);
}

void calibrate() {
  digitalWrite(indicatorLedPin, HIGH);
  sensorValue = analogRead(sensorPin);
  if (sensorValue > sensorMax) sensorMax = sensorValue;
  if (sensorValue < sensorMin) sensorMin = sensorValue;
}
```

## How it works
While the button reads `HIGH`, the loop keeps calling `calibrate()`, and nothing else runs. Release it and the program continues, using `map()` to stretch the measured range to 0–255.

```warning
If the condition never becomes false, the loop never ends and the rest of your sketch stops working. Make sure something inside (or outside, like a button) can end it.
```
