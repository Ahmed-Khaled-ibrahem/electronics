---
folder: sensors
title: MQ gas sensors (all types)
summary: MQ-2 to MQ-138 compared, with the shared wiring, warm-up and code
tags: [sensor, gas, smoke, mq-2, mq-135, mq-7, air quality, analog]
order: 16
image: images/parts/mq-gas-sensors.jpg
---
## How they work
Every MQ sensor has a small **heater** and a tin-dioxide (SnO₂) element. Target gases lower the element's resistance, which the module turns into an analog voltage (AO). A comparator also gives a yes/no output (DO) at the pot's threshold. The **only differences between types are which gases they react to most**.

## Which one?
| Sensor | Main gases | Typical range |
|---|---|---|
| **MQ-2** | LPG, propane, methane, hydrogen, **smoke** | 300–10 000 ppm |
| **MQ-3** | **Alcohol** vapor (breath alcohol) | 25–500 ppm |
| **MQ-4** | **Methane** (natural gas) | 200–10 000 ppm |
| **MQ-5** | LPG, natural gas | 200–10 000 ppm |
| **MQ-6** | **LPG**, butane | 200–10 000 ppm |
| **MQ-7** | **Carbon monoxide (CO)** | 20–2000 ppm |
| **MQ-8** | **Hydrogen** | 100–10 000 ppm |
| **MQ-9** | CO and flammable gases | CO 10–1000 ppm |
| **MQ-131** | **Ozone** | 10–1000 ppb |
| **MQ-135** | **Air quality**: ammonia, NOx, benzene, alcohol, smoke, CO₂ | 10–1000 ppm |
| **MQ-136** | **Hydrogen sulfide** (H₂S) | 1–200 ppm |
| **MQ-137** | **Ammonia** (NH₃) | 5–500 ppm |
| **MQ-138** | VOCs: toluene, acetone, alcohol, formaldehyde | 5–500 ppm |

```note
MQ sensors react to **many** gases, not only the ones listed. An MQ-2 also responds to alcohol, for example. Treat readings as "more or less gas than before", not as an exact gas.
```

## Specs (shared)
| Item | Value |
|---|---|
| Heater | 5 V, about 150 mA (≈ 0.75 W): gets warm |
| Output | AO 0–5 V (higher = more gas), DO LOW when above threshold |
| Burn-in | 24–48 h powered the first time, for stable readings |
| Warm-up | 1–3 min after every power-on |

```warning
MQ-7 and MQ-9 are designed to cycle their heater (5 V for 60 s, 1.4 V for 90 s) and read at the end of the low phase. Simple modules keep 5 V on all the time, which works for detecting changes but not for accurate CO levels.
```

## Wiring
```pins
VCC: 5 V (the heater needs it, even on 3.3 V boards)
GND: GND
AO: Analog pin (A0 here)
DO: Optional digital pin (D2)
```

```warning
AO can reach 5 V. On ESP32 and other 3.3 V boards, add a voltage divider (for example 10 kΩ + 20 kΩ) before the analog pin. See [5 V vs 3.3 V](ref:mcu-5v-3v3).
```

## Code (Arduino)
```cpp
const int MQ_AO = A0;
const int MQ_DO = 2;
const int ALARM_LEVEL = 400; // tune after warm-up, in clean air

void setup() {
  pinMode(MQ_DO, INPUT);
  Serial.begin(9600);
  Serial.println("Warming up for 60 s...");
  delay(60000);
}

void loop() {
  int value = analogRead(MQ_AO);
  bool overThreshold = digitalRead(MQ_DO) == LOW;
  Serial.print("Gas level: ");
  Serial.print(value);
  if (value > ALARM_LEVEL || overThreshold) Serial.print("  ALERT");
  Serial.println();
  delay(1000);
}
```

## Getting ppm (advanced)
The datasheet gives a curve of **Rs/R0** against ppm for each gas.
1. Compute the sensor resistance: **Rs = RL × (Vc − Vout) / Vout** (RL is the load resistor on the module, often 1 kΩ or 10 kΩ; Vc = 5 V).
2. Measure **R0** = Rs in clean air (for MQ-135, the datasheet's reference is a known gas level).
3. Read ppm from the datasheet curve for your **Rs/R0**, or use a library such as **MQUnifiedsensor** which has the curves built in.

```warning
These sensors are for learning and hobby projects. They are not calibrated or certified: **never rely on them to protect people** from gas leaks, CO or fire. Use certified detectors for safety.
```
