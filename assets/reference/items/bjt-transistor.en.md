---
folder: components
title: BJT transistor
summary: Current-controlled switch and amplifier (NPN / PNP)
tags: [semiconductor, transistor, npn, pnp, switch]
order: 5
---
![NPN symbol](images/npn.svg)

## What it is
A small base current controls a much larger collector current: **Ic ≈ β × Ib**, where β (hFE) is typically 100–300. NPN types switch the **low side** (to ground); PNP types switch the high side.

## Pins
```pins
B: Base, the control input (through a resistor)
C: Collector, connects to the load
E: Emitter, to GND (NPN) or to + (PNP)
```

## Common parts
| Part | Type | Max Ic |
|---|---|---|
| 2N2222 / PN2222 | NPN | 600–800 mA |
| BC547 | NPN | 100 mA |
| 2N3904 / 2N3906 | NPN / PNP | 200 mA |
| TIP120 | NPN Darlington | 5 A |

## Switching a load from a GPIO
1. Load between + supply and the collector; emitter to GND.
2. Base resistor: Rb ≈ (Vgpio − 0.7) / (Ic / 10). For a 100 mA load from 5 V: (5 − 0.7) / 0.01 ≈ 430 Ω, so use 470 Ω.
3. Add a flyback diode if the load is a coil or a motor.

![PNP symbol](images/pnp.svg)

```note
Pin order differs between packages (for example the 2N2222 is EBC and the BC547 is CBE). Always check the datasheet.
```
