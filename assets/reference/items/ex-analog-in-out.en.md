---
folder: learn-analog
title: Knob controls LED brightness
summary: Read a potentiometer, map() it, and dim an LED
tags: [example, analogRead, analogWrite, map, potentiometer, led]
order: 3
---
Read a potentiometer (0–1023) and use it to set an LED's brightness (0–255). This shows the essential `map()` function.

## You need
- 10 kΩ potentiometer
- LED and 220 Ω resistor

## Circuit
- Potentiometer: outer legs to **5V** and **GND**, middle leg to **A0**.
- LED + 220 Ω resistor from **pin 9** to **GND**.

![Circuit](images/learn/ex-analog-in-out-circuit.jpg)
![Schematic](images/learn/ex-analog-in-out-schematic.jpg)

## Code
```cpp
const int analogInPin = A0;
const int analogOutPin = 9;

void setup() {
  Serial.begin(9600);
}

void loop() {
  int sensorValue = analogRead(analogInPin);            // 0–1023
  int outputValue = map(sensorValue, 0, 1023, 0, 255);  // → 0–255
  analogWrite(analogOutPin, outputValue);

  Serial.print("sensor = ");
  Serial.print(sensorValue);
  Serial.print("\t output = ");
  Serial.println(outputValue);

  delay(2);
}
```

## map()
`map(value, fromLow, fromHigh, toLow, toHigh)` rescales a number from one range to another. Here 0–1023 becomes 0–255, so 512 becomes about 127.

```tip
`map()` doesn't clamp values outside the range. Add `constrain(x, 0, 255)` after it when the input can go beyond its expected limits.
```
