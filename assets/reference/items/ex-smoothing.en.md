---
folder: learn-analog
title: Smooth noisy readings
summary: Average the last readings with a running average
tags: [example, smoothing, average, filter, noise, array]
order: 5
---
Analog readings jump around because of electrical noise. A **running average** keeps the last N readings in an array and reports their average, giving a steady value.

## Circuit
Potentiometer (or any analog sensor): outer legs to **5V** and **GND**, middle leg to **A0**.

![Circuit](images/learn/ex-smoothing-circuit.jpg)
![Schematic](images/learn/ex-smoothing-schematic.jpg)

## Code
```cpp
const int numReadings = 10;

int readings[numReadings];  // the last 10 readings
int readIndex = 0;          // where the next reading goes
long total = 0;             // running total

void setup() {
  Serial.begin(9600);
  for (int i = 0; i < numReadings; i++) {
    readings[i] = 0;
  }
}

void loop() {
  total -= readings[readIndex];          // remove the oldest
  readings[readIndex] = analogRead(A0);  // read a new one
  total += readings[readIndex];          // add it
  readIndex = (readIndex + 1) % numReadings;  // wrap around

  int average = total / numReadings;
  Serial.println(average);
  delay(1);
}
```

## How it works
Instead of adding all 10 values every time, the sketch keeps a running `total`: subtract the reading that's about to be overwritten, add the new one. `% numReadings` wraps the index back to 0 after 9.

More readings give a smoother result but react more slowly. Open the **Serial Plotter** and compare `analogRead(A0)` with `average`.
