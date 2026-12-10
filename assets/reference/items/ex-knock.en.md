---
folder: learn-analog
title: Knock sensor (piezo)
summary: Detect a knock with a piezo element
tags: [example, piezo, knock, sensor, threshold]
order: 6
---
A **piezo element** produces a small voltage when it is squeezed or vibrated. Tape it to a table and it becomes a knock sensor.

## You need
- Piezo element (buzzer disc)
- 1 MΩ resistor

## Circuit
- Piezo **+** (red) to **A0**, piezo **−** (black) to **GND**.
- 1 MΩ resistor from **A0** to **GND**, in parallel with the piezo. It drains the charge so readings return to zero and limits the voltage.

![Knock circuit](images/learn/ex-knock-circuit.jpg)
![Knock schematic](images/learn/ex-knock-schematic.jpg)

## Code
```cpp
const int ledPin = 13;
const int knockSensor = A0;
const int threshold = 100;   // raise it if it triggers too easily

int ledState = LOW;

void setup() {
  pinMode(ledPin, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  int sensorReading = analogRead(knockSensor);

  if (sensorReading >= threshold) {
    ledState = !ledState;          // toggle the LED
    digitalWrite(ledPin, ledState);
    Serial.println("Knock!");
  }
  delay(100);                      // ignore the echo of the same knock
}
```

## How it works
A knock makes a short voltage spike. When the reading passes `threshold`, the LED toggles. The 100 ms delay keeps one knock from being counted several times.

```tip
Print `sensorReading` to the Serial Plotter, knock at different strengths and pick a threshold that fits your surface.
```
