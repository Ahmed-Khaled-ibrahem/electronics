---
folder: sensors
title: Flame sensor
summary: Infrared receiver tuned to the light of fire, with analog and digital outputs
tags: [sensor, flame, fire, infrared, digital, analog]
order: 10
image: images/parts/flame-sensor.jpg
---
## How it works
An infrared photodiode (the black "LED") sees light at **760–1100 nm**, which flames give off strongly. A comparator (LM393) turns it into a yes/no output; AO gives the raw level.

## Specs
| Item | Value |
|---|---|
| Supply | 3.3–5 V |
| Wavelength | 760–1100 nm |
| Angle | about 60° |
| Range | about 0.5–1 m for a lighter flame |
| Outputs | DO (**LOW = flame** on most modules), AO (analog) |

## Wiring
```pins
VCC: 3.3 V or 5 V
GND: GND
DO: Digital pin (D2 here)
AO: Optional: analog pin (A0) for the strength
```

## Code (Arduino)
```cpp
const int FLAME_DO = 2;
const int FLAME_AO = A0;
const int BUZZER = 8;

void setup() {
  pinMode(FLAME_DO, INPUT);
  pinMode(BUZZER, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  bool flame = digitalRead(FLAME_DO) == LOW;
  int level = analogRead(FLAME_AO); // lower = stronger IR on most modules
  Serial.print(flame ? "FLAME  " : "clear  ");
  Serial.println(level);
  if (flame) tone(BUZZER, 2000); else noTone(BUZZER);
  delay(100);
}
```

```warning
This is a hobby sensor for experiments and robots. Sunlight and halogen lamps also trigger it. **Never use it as a fire alarm** for a home: use a certified smoke detector.
```

```tip
Set the threshold with the pot while a real flame is at the distance you want, then check that room lights don't trigger it.
```
