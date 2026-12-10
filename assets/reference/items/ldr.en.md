---
folder: sensors
title: LDR (light-dependent resistor)
summary: Photoresistor whose resistance drops in light, read with a voltage divider
tags: [sensor, light, ldr, photoresistor, analog]
order: 9
image: images/parts/ldr.jpg
---
## How it works
An LDR is a resistor that changes with light: about **1 MΩ in the dark** and a few **kΩ in bright light** (GL5528: about 10–20 kΩ at 10 lux). The board can't read resistance directly, so put the LDR in a **voltage divider** with a fixed resistor and read the voltage.

## Specs (GL5528)
| Item | Value |
|---|---|
| Light resistance (10 lux) | 10–20 kΩ |
| Dark resistance | about 1 MΩ |
| Response | about 20–30 ms (slow: fine for daylight, not for data) |
| Max voltage | 150 V DC |

## Wiring (bare LDR)
```pins
LDR leg 1: 5 V (or 3.3 V)
LDR leg 2: A0, and a 10 kΩ resistor from A0 to GND
```

With this layout the reading **rises as the light gets brighter**. Swap the LDR and the resistor to invert it.

## Module version (with LM393)
```pins
VCC: 3.3 V or 5 V
GND: GND
AO: Analog light level
DO: Digital output that switches at the brightness set by the pot
```

```note
Which way DO switches (HIGH or LOW in light) depends on the module. Watch its LED while you cover the LDR with your finger.
```

## Code (Arduino): night light
```cpp
const int LDR_PIN = A0;
const int LED_PIN = 9;
const int DARK_LEVEL = 300; // tune this: lower = darker before turning on

void setup() {
  pinMode(LED_PIN, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  int light = analogRead(LDR_PIN); // 0 = dark, 1023 = bright
  Serial.println(light);
  digitalWrite(LED_PIN, light < DARK_LEVEL ? HIGH : LOW);
  delay(200);
}
```

```tip
Pick the fixed resistor close to the LDR's resistance at the light level you care about: 10 kΩ for indoor light, 1 kΩ for bright outdoor light.
```
