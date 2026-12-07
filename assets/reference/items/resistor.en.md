---
folder: components
title: Resistor
summary: Limits current and divides voltage
tags: [passive, resistor, ohm]
order: 1
---
![Resistor symbol](images/resistor.svg)

## What it is
A resistor resists the flow of current. The voltage across it is proportional to the current through it: **V = I × R** (Ohm's law). It is not polarized, so either way round works.

## Pins
```pins
1: Terminal (no polarity)
2: Terminal (no polarity)
```

## Typical uses
- Limiting LED current: R = (Vsupply − Vled) / I
- Pull-up / pull-down resistors on buttons and I2C lines (4.7 k–10 k)
- Voltage dividers for level shifting and sensor readings
- Setting gain in op-amp circuits

## Reading the value
Through-hole resistors use color bands (see *Calculators → Resistor colors*). SMD parts use a number code: `103` = 10 × 10³ = 10 kΩ.

```tip
Check the power rating: P = I² × R. Common through-hole parts are ¼ W; pick at least double the calculated power.
```
