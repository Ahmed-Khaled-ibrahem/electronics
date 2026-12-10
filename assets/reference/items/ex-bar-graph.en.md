---
folder: learn-analog
title: LED bar graph
summary: Show a sensor level on a row of LEDs
tags: [example, led, bar graph, map, array, display]
order: 7
---
Turn a row of LEDs into a level meter: the higher the reading, the more LEDs light up.

## You need
- 10-segment LED bar graph (or 10 LEDs)
- 10 × 220 Ω resistors
- 10 kΩ potentiometer

## Circuit
- LED segments through 220 Ω resistors on **pins 2 to 11**, cathodes to **GND**.
- Potentiometer: outer legs to **5V** and **GND**, middle leg to **A0**.

![Bar graph circuit](images/learn/ex-bar-graph-circuit.jpg)
![Bar graph schematic](images/learn/ex-bar-graph-schematic.jpg)

## Code
```cpp
const int analogPin = A0;
const int ledCount = 10;

int ledPins[] = {2, 3, 4, 5, 6, 7, 8, 9, 10, 11};

void setup() {
  for (int i = 0; i < ledCount; i++) {
    pinMode(ledPins[i], OUTPUT);
  }
}

void loop() {
  int sensorReading = analogRead(analogPin);
  int ledLevel = map(sensorReading, 0, 1023, 0, ledCount);

  for (int i = 0; i < ledCount; i++) {
    if (i < ledLevel) {
      digitalWrite(ledPins[i], HIGH);
    } else {
      digitalWrite(ledPins[i], LOW);
    }
  }
}
```

## How it works
`map()` turns 0–1023 into 0–10 LEDs. The loop lights every LED whose index is below that level and turns the rest off.
