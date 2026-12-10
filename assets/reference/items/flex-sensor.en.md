---
folder: sensors
title: Flex sensor
summary: Strip whose resistance rises as it bends, used in gloves and robot fingers
tags: [sensor, flex, bend, glove, analog]
order: 15
image: images/parts/flex-sensor.jpg
---
## How it works
A flex sensor (2.2" or 4.5" long) is a resistor printed with conductive ink. Bending it stretches the ink and **raises the resistance**: the 2.2" version reads about **25 kΩ flat** and about **100 kΩ bent 90°**.

## Specs (2.2" Spectra Symbol)
| Item | Value |
|---|---|
| Flat resistance | about 25 kΩ (±30 %) |
| Bent 90° | about 2–4 × the flat value |
| Lifetime | > 1 million bends |

## Wiring
```pins
Flex leg 1: 5 V (or 3.3 V)
Flex leg 2: A0, and a 47 kΩ resistor from A0 to GND
```

The reading **drops as the sensor bends** (its resistance rises, so less voltage reaches A0).

## Code (Arduino): angle estimate
```cpp
const int FLEX_PIN = A0;

// Calibrate: read the value flat and bent 90°, then put them here.
const int FLAT = 760;
const int BENT = 450;

void setup() {
  Serial.begin(9600);
}

void loop() {
  int raw = analogRead(FLEX_PIN);
  int angle = constrain(map(raw, FLAT, BENT, 0, 90), 0, 90);
  Serial.print("Raw: ");
  Serial.print(raw);
  Serial.print("  Angle: ");
  Serial.println(angle);
  delay(100);
}
```

```warning
Bend it in **one direction** only (printed side out) and never at the base near the pins: that is where it breaks. Glue or sew a strip of tape over the base in gloves.
```
