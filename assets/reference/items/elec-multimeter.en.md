---
folder: learn-electronics
title: Using a multimeter
summary: Measure voltage, resistance, continuity and current
tags: [multimeter, measurement, voltage, current, resistance, continuity, tools]
order: 3
---
A **multimeter** is the most useful tool on your bench: it measures voltage, current and resistance, and checks whether two points are connected.

![Parts of a multimeter](images/learn/elec-multimeter-overview.jpg)

- **Display**: shows the reading.
- **Selector knob**: chooses what to measure and the range.
- **Ports**: **COM** (black probe, always), **VΩ** (red probe for voltage, resistance and continuity), **mA** / **10A** (red probe for current).

```tip
An **auto-ranging** meter picks the range itself, which is easier for beginners. With a manual meter, start at the highest range and work down.
```

## Voltage (V)
1. Black probe in **COM**, red probe in **VΩ**.
2. Set the knob to **V⎓** (DC) for batteries and Arduino circuits.
3. Touch the probes **across** the part: red on the higher side, black on GND.

![Measuring voltage](images/learn/elec-multimeter-voltage.jpg)
![Voltage is measured in parallel](images/learn/elec-multimeter-voltage-reading.jpg)

A negative reading only means the probes are swapped.

## Resistance (Ω)
1. **Turn the circuit's power off.**
2. Knob to **Ω**, probes across the resistor.

![Measuring resistance](images/learn/elec-multimeter-resistance.jpg)

Measuring a resistor while it's in a circuit gives wrong readings, because other parts are in parallel.

## Continuity
The **beep** mode (🔊 symbol) beeps when the probes are connected through almost no resistance. Use it to find broken wires, check solder joints and identify which breadboard holes are connected. Power must be off.

## Current (A)
Current is measured **in series**: the current must flow *through* the meter.

1. Move the red probe to **mA** (or **10A** for large currents).
2. Break the circuit and put the meter in the gap.

![Multimeter set to current](images/learn/elec-multimeter-current.jpg)
![Current is measured in series](images/learn/elec-multimeter-current-reading.jpg)

```warning
In current mode the meter is nearly a short circuit. Never put the probes across a power supply or battery in this mode: it blows the meter's fuse (or worse). Move the red probe back to **VΩ** when done.
```
