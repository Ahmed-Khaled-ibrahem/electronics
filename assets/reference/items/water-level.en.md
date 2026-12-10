---
folder: sensors
title: Water level sensor
summary: PCB with exposed traces that reads how deep it sits in water (about 0–4 cm)
tags: [sensor, water, level, liquid, analog]
order: 13
image: images/parts/water-level.jpg
---
## How it works
Parallel copper traces run up the board. The deeper it sits in water, the more traces the water connects, and the higher the analog output. It measures roughly **0–4 cm** of depth.

## Specs
| Item | Value |
|---|---|
| Supply | 3–5 V |
| Output | Analog: higher = deeper |
| Sensing area | about 40 × 16 mm |

## Wiring
Power it from a digital pin so it only conducts while reading (much less corrosion):
```pins
+ (VCC): Digital pin D7
- (GND): GND
S (signal): Analog pin (A0 here)
```

## Code (Arduino)
```cpp
const int POWER_PIN = 7;
const int SIGNAL_PIN = A0;

void setup() {
  pinMode(POWER_PIN, OUTPUT);
  digitalWrite(POWER_PIN, LOW);
  Serial.begin(9600);
}

int readLevel() {
  digitalWrite(POWER_PIN, HIGH);
  delay(10);
  int value = analogRead(SIGNAL_PIN);
  digitalWrite(POWER_PIN, LOW);
  return value;
}

void loop() {
  int level = readLevel();
  Serial.print("Level: ");
  Serial.println(level);
  if (level > 500) Serial.println("Water is high!");
  delay(1000);
}
```

```warning
Keep the electronics at the top of the board dry: only the striped part may touch water.
```

```tip
The value depends on the water's minerals. Note the readings at empty, half and full in **your** water, and use those as thresholds. For tanks, a **float switch** or an ultrasonic sensor (see [HC-SR04](ref:hc-sr04)) lasts longer.
```
