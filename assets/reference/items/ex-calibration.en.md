---
folder: learn-analog
title: Calibrate a sensor
summary: Measure a sensor's real min and max at start-up
tags: [example, calibration, sensor, map, constrain, photoresistor]
order: 4
---
Sensors rarely use the full 0–1023 range. A light sensor in your room might only read 200–700. **Calibrating** means measuring the real minimum and maximum, then mapping that range to what you need.

This sketch spends the first **5 seconds** after start-up learning the range. Cover and uncover the sensor during that time.

## Circuit
- Photoresistor from **5V** to **A0**; 10 kΩ resistor from **A0** to **GND**.
- LED + 220 Ω resistor on **pin 9**.

## Code
```cpp
const int sensorPin = A0;
const int ledPin = 9;

int sensorValue = 0;
int sensorMin = 1023;   // start high...
int sensorMax = 0;      // ...and low, so any reading replaces them

void setup() {
  pinMode(13, OUTPUT);
  digitalWrite(13, HIGH);      // LED on: calibrating

  while (millis() < 5000) {
    sensorValue = analogRead(sensorPin);
    if (sensorValue > sensorMax) sensorMax = sensorValue;
    if (sensorValue < sensorMin) sensorMin = sensorValue;
  }

  digitalWrite(13, LOW);       // calibration done
}

void loop() {
  sensorValue = analogRead(sensorPin);
  sensorValue = map(sensorValue, sensorMin, sensorMax, 0, 255);
  sensorValue = constrain(sensorValue, 0, 255);  // stay inside 0–255
  analogWrite(ledPin, sensorValue);
}
```

## How it works
`sensorMin` starts at the highest possible value and `sensorMax` at the lowest, so the first reading replaces both. For five seconds every reading widens the range. Then `map()` stretches the measured range to 0–255, and `constrain()` keeps later readings that go beyond it inside the limits.
