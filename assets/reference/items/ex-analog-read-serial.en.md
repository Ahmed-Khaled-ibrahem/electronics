---
folder: learn-first-sketches
title: Read a potentiometer (Serial)
summary: Read an analog voltage with analogRead() and print it
tags: [example, potentiometer, analogRead, serial, beginner]
order: 4
---
A **potentiometer** (a knob) gives a voltage between 0 V and 5 V depending on how far it's turned. `analogRead()` converts that voltage into a number from 0 to 1023.

## You need
- 10 kΩ potentiometer
- Jumper wires

## Circuit
A potentiometer has three legs:
- one outer leg to **5V**,
- the other outer leg to **GND**,
- the middle leg (the wiper) to **A0**.

![Potentiometer circuit](images/learn/ex-analog-read-serial-circuit.jpg)
![Potentiometer schematic](images/learn/ex-analog-read-serial-schematic.jpg)

Turning the shaft moves the wiper closer to 5 V or to GND, so the voltage on A0 changes.

## Code
```cpp
void setup() {
  Serial.begin(9600);
}

void loop() {
  int sensorValue = analogRead(A0);   // 0 to 1023
  Serial.println(sensorValue);
  delay(1);
}
```

## How it works
The board's **analog-to-digital converter** (ADC) measures the voltage on A0: 0 V reads as `0`, 5 V reads as `1023`, and 2.5 V reads about `512`.

Open the **Serial Monitor** (9600 baud) and turn the knob, or open the **Serial Plotter** to see a live graph.

Next: [convert the reading to volts](ref:ex-read-analog-voltage).
