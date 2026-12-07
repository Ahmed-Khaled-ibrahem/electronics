---
folder: components
title: LED
summary: "Light-emitting diode: always needs a current-limiting resistor"
tags: [semiconductor, led, light]
order: 4
---
![LED symbol](images/led.svg)

## What it is
A diode that emits light when current flows from anode to cathode. Its brightness depends on **current**, not voltage.

## Pins
```pins
A (long leg): Anode (+)
K (short leg, flat side): Cathode (−)
```

## Typical forward voltage
| Color | Vf |
|---|---|
| Red | 1.8–2.2 V |
| Yellow / Orange | 2.0–2.2 V |
| Green | 2.0–3.2 V |
| Blue / White | 3.0–3.4 V |

## Resistor value
**R = (Vsupply − Vf) / I**. For example, a red LED on 5 V at 10 mA needs (5 − 2) / 0.01 = 300 Ω, so use 330 Ω.

```warning
Never connect an LED directly to a supply or a GPIO pin without a resistor: the current runs away and destroys the LED or the pin.
```

```tip
Use *Calculators → LED resistor* to get the nearest standard value and its power rating.
```
