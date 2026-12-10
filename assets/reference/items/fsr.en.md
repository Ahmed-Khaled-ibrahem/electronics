---
folder: sensors
title: FSR (force-sensitive resistor)
summary: Thin pad whose resistance drops when pressed; good for touch and squeeze, not for weighing
tags: [sensor, force, pressure, fsr, analog, touch]
order: 12
image: images/parts/fsr.jpg
---
## How it works
An FSR (for example the FSR 402, a 13 mm round pad) is a resistor that falls as you press harder: **over 1 MΩ untouched**, about **100 kΩ** at a light touch, down to about **200 Ω** at full force (about 10 kg).

## Specs (FSR 402)
| Item | Value |
|---|---|
| Force range | about 0.2–100 N (20 g to 10 kg) |
| Untouched | > 1 MΩ |
| Accuracy | ±5–25 %: good for "how hard", not for "how much" |
| Lifetime | millions of presses |

## Wiring
```pins
FSR leg 1: 5 V (or 3.3 V)
FSR leg 2: A0, and a 10 kΩ resistor from A0 to GND
```

The reading **rises as you press harder**.

## Code (Arduino)
```cpp
const int FSR_PIN = A0;

void setup() {
  Serial.begin(9600);
}

void loop() {
  int raw = analogRead(FSR_PIN);
  Serial.print(raw);
  if (raw < 10)       Serial.println("  no touch");
  else if (raw < 200) Serial.println("  light touch");
  else if (raw < 500) Serial.println("  light squeeze");
  else if (raw < 800) Serial.println("  medium squeeze");
  else                Serial.println("  big squeeze");
  delay(200);
}
```

```note
Don't bend the tail or solder its pins directly: the plastic melts. Use a clamp connector or a breadboard.
```

```tip
To weigh things accurately, use a **load cell with an HX711** amplifier instead.
```
