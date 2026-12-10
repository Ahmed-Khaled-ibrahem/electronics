---
folder: sensors
title: PIR motion sensor (HC-SR501)
summary: Detects people and animals moving, by the heat they give off
tags: [sensor, motion, pir, hc-sr501, presence]
order: 6
image: images/parts/pir-hc-sr501.jpg
---
## How it works
A **PIR** (passive infrared) sensor sees changes in infrared heat. When a warm body moves across its view, the output goes HIGH. It does not measure distance and cannot see a person who stands still.

## Specs
| Item | Value |
|---|---|
| Supply | 4.5–20 V (5 V typical) |
| Output | 3.3 V HIGH when motion is seen |
| Range | about 3–7 m (adjustable) |
| Angle | about 110° |
| Warm-up | 30–60 s after power-on |

## Wiring
```pins
VCC: 5 V
OUT: Any digital pin (D2 here)
GND: GND
```

## Adjustments
| Part | What it does |
|---|---|
| **Sensitivity** pot | Detection range, about 3 to 7 m |
| **Time** pot | How long OUT stays HIGH: about 3 s to 5 min |
| **Jumper H** (repeat) | OUT stays HIGH while motion continues |
| **Jumper L** (single) | OUT goes LOW after the time, then waits |

```tip
Turn the time pot fully counter-clockwise (shortest) while testing, so you don't wait minutes between triggers.
```

## Code (Arduino)
```cpp
const int PIR_PIN = 2;
const int LED_PIN = 13;
bool wasMotion = false;

void setup() {
  pinMode(PIR_PIN, INPUT);
  pinMode(LED_PIN, OUTPUT);
  Serial.begin(9600);
  Serial.println("Warming up for 30 s...");
  delay(30000);
}

void loop() {
  bool motion = digitalRead(PIR_PIN) == HIGH;
  digitalWrite(LED_PIN, motion);
  if (motion && !wasMotion) Serial.println("Motion detected");
  if (!motion && wasMotion) Serial.println("Motion ended");
  wasMotion = motion;
}
```

```note
False triggers come from heaters, air vents, direct sunlight and a noisy power supply. Point the sensor away from them.
```
