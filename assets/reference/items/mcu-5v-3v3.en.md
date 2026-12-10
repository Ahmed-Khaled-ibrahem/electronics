---
folder: learn-electronics
title: 5 V vs 3.3 V
summary: Mixing 5 V and 3.3 V parts safely, with dividers and level shifters
tags: [voltage, 3.3v, 5v, level shifter, divider, logic level]
order: 2
---
Classic boards like the UNO run at **5 V**. Most modern boards (Nano 33, Nano ESP32, ESP32, Raspberry Pi) and many sensors run at **3.3 V**, because a lower voltage uses much less power.

## Logic levels
A chip decides `HIGH` or `LOW` by comparing the voltage with thresholds:

![Logic level thresholds](images/learn/mcu-3v3-levels.jpg)

- **VOH / VOL**: what an output guarantees for HIGH / LOW.
- **VIH / VIL**: what an input needs to see to count it as HIGH / LOW.

A 3.3 V output (HIGH ≈ 3.3 V) is often, but not always, read as HIGH by a 5 V input. A 5 V output into a 3.3 V input is the dangerous direction.

```warning
Putting 5 V on a pin of a 3.3 V board can damage it. Check the board's voltage before connecting a 5 V sensor or module.
```

## 5 V → 3.3 V: voltage divider
For one-way signals (for example a 5 V sensor's TX into a 3.3 V board's RX), two resistors are enough:

![Voltage divider](images/learn/mcu-step-down.jpg)

Vout = Vin × R2 / (R1 + R2). With R1 = 1 kΩ and R2 = 2 kΩ, 5 V becomes 3.33 V. Use the voltage divider calculator in this app.

## Both directions: level shifter
For two-way buses like **I2C**, or for fast signals, use a **bidirectional logic level converter** module (usually built from small MOSFETs):

![Bidirectional level shifter](images/learn/mcu-level-shifter.jpg)

Connect **HV** to 5 V, **LV** to 3.3 V, GND to GND, then each signal passes through an HV/LV pair.

## Avoid burning circuits
- **Color-code** your wires: red for power, black for GND. It prevents most wiring mistakes.
- Double-check polarity before connecting batteries; a series **diode** or **fuse** protects against reversed power.
- Never connect two power supplies to the same rail.
