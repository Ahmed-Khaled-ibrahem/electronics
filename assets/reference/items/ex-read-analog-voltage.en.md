---
folder: learn-first-sketches
title: Read analog voltage
summary: Convert an analogRead() value into volts
tags: [example, voltage, analogRead, float, beginner]
order: 5
---
Same circuit as [Read a potentiometer](ref:ex-analog-read-serial), but this time the sketch prints the actual **voltage** instead of the raw 0–1023 number.

## Circuit
Potentiometer outer legs to **5V** and **GND**, middle leg to **A0**.

![Circuit](images/learn/ex-read-analog-voltage-circuit.jpg)
![Schematic](images/learn/ex-read-analog-voltage-schematic.jpg)

## Code
```cpp
void setup() {
  Serial.begin(9600);
}

void loop() {
  int sensorValue = analogRead(A0);
  // 0–1023 → 0–5 V
  float voltage = sensorValue * (5.0 / 1023.0);
  Serial.println(voltage);
}
```

## How it works
The ADC maps 0–5 V onto 0–1023, so each step is `5.0 / 1023` volts. Multiplying the reading by that gives volts.

`voltage` is a `float`, a number with decimals. Writing `5.0` (not `5`) matters: with only whole numbers, `5 / 1023` would be `0`.

```note
On 3.3 V boards (Nano 33, Nano ESP32, …) use `3.3` instead of `5.0`. Some boards read 0–4095 (12-bit); then divide by 4095.
```
