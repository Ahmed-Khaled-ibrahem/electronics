---
folder: components
title: Diode
summary: Lets current flow in one direction only
tags: [semiconductor, diode, rectifier]
order: 3
---
![Diode symbol](images/diode.svg)

## What it is
A one-way valve for current: it conducts from **anode to cathode** once the forward voltage is reached (about 0.7 V for silicon, 0.3 V for Schottky) and blocks reverse current.

## Pins
```pins
A: Anode (+)
K: Cathode (−), marked by the stripe
```

## Common parts
| Part | Type | Rating |
|---|---|---|
| 1N4148 | Small signal | 300 mA, fast |
| 1N4007 | Rectifier | 1 A, 1000 V |
| 1N5819 | Schottky | 1 A, 0.45 V drop |
| 1N4733A | Zener | 5.1 V regulation |

## Typical uses
- **Flyback protection** across relay coils and motors (cathode to +)
- Reverse-polarity protection
- Rectifiers (AC → DC)
- Zener diodes as simple voltage references

![Zener symbol](images/zener.svg)
