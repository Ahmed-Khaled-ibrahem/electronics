---
folder: sensors
title: Raindrop sensor
summary: Rain board plus LM393 module that detects water drops on its surface
tags: [sensor, rain, water, weather, digital, analog]
order: 14
image: images/parts/raindrop.jpg
---
## How it works
The rain board has interleaved nickel-plated traces. Water drops bridge them and lower the resistance. The small module (LM393) gives an analog level (AO) and a yes/no output (DO) at the threshold set by its pot.

## Specs
| Item | Value |
|---|---|
| Supply | 3.3–5 V |
| AO | Analog: **lower = wetter** |
| DO | **LOW when wet** (past the pot threshold) |

## Wiring
The two-pin rain board connects to the module; the module connects to the board:
```pins
VCC: Digital pin D7 (on only while reading, less corrosion) or 5 V
GND: GND
AO: Analog pin (A0 here)
DO: Optional digital pin (D2)
```

## Code (Arduino)
```cpp
const int POWER_PIN = 7;
const int RAIN_AO = A0;

void setup() {
  pinMode(POWER_PIN, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  digitalWrite(POWER_PIN, HIGH);
  delay(10);
  int value = analogRead(RAIN_AO);
  digitalWrite(POWER_PIN, LOW);

  Serial.print(value);
  if (value < 300)      Serial.println("  heavy rain");
  else if (value < 700) Serial.println("  rain");
  else                  Serial.println("  dry");
  delay(5000);
}
```

```tip
Tilt the board about 30° so water runs off and it dries after the rain. Keep the LM393 module under cover.
```
