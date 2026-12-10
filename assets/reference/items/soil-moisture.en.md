---
folder: sensors
title: Soil moisture sensor
summary: Resistive (fork) and capacitive probes that tell how wet the soil is
tags: [sensor, soil, moisture, garden, analog, capacitive]
order: 7
image: images/parts/soil-moisture.jpg
---
## Two types
| Type | Looks like | Lifetime | Notes |
|---|---|---|---|
| **Resistive** (YL-69 / FC-28) | Two bare metal prongs + a small LM393 board | Weeks: the prongs corrode | Has AO (analog) and DO (threshold) outputs |
| **Capacitive** (v1.2 / v2.0) | One flat black board | Years: no metal touches the soil | Analog output only. Recommended |

## Specs
| Item | Value |
|---|---|
| Supply | 3.3–5 V |
| Output | Analog voltage (plus DO on the resistive type) |
| Reading | Relative, not a percentage until you calibrate |

## Wiring
Capacitive:
```pins
VCC: 3.3 V or 5 V
GND: GND
AOUT: Analog pin (A0 here)
```

Resistive (power it from a digital pin so it only conducts while reading):
```pins
VCC: Digital pin D7 (turned on just before reading)
GND: GND
AO: Analog pin (A0 here)
DO: Optional digital pin: LOW when wetter than the pot setting
```

## Calibration
1. Read the value with the probe in **dry air**: this is your "dry" value.
2. Read it in a **glass of water** (only up to the line on the board): this is your "wet" value.
3. Map readings between them to 0–100 %.

```note
On both types the reading goes **down when the soil gets wetter**.
```

## Code (Arduino)
```cpp
const int SENSOR_PIN = A0;
const int POWER_PIN = 7;  // resistive probe only

// Replace with your own calibration readings.
const int DRY = 600;
const int WET = 280;

void setup() {
  pinMode(POWER_PIN, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  digitalWrite(POWER_PIN, HIGH); // power the probe
  delay(10);
  int raw = analogRead(SENSOR_PIN);
  digitalWrite(POWER_PIN, LOW);  // and switch it off again

  int percent = constrain(map(raw, DRY, WET, 0, 100), 0, 100);
  Serial.print("Raw: ");
  Serial.print(raw);
  Serial.print("  Moisture: ");
  Serial.print(percent);
  Serial.println(" %");
  delay(2000);
}
```

```tip
Soil sensors drift a little with temperature and soil type. Average a few readings (see [Smoothing](ref:ex-smoothing)) and water when the value crosses a threshold, not at an exact number.
```
