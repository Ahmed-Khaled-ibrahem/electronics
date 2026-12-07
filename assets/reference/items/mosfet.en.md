---
folder: components
title: MOSFET
summary: Voltage-controlled switch for high currents
tags: [semiconductor, transistor, mosfet, switch, pwm]
order: 6
---
![N-channel MOSFET symbol](images/nmos.svg)

## What it is
A transistor switched by **gate voltage** rather than current. When fully on, it behaves like a small resistance (R_DS(on)), so it runs cool even at several amps. That makes it ideal for motors, LED strips and heaters with PWM.

## Pins
```pins
G: Gate, the control voltage (no steady current)
D: Drain, connects to the load
S: Source, to GND (N-channel low-side switch)
```

## Choosing one for a microcontroller
| Part | Logic level? | Notes |
|---|---|---|
| IRLZ44N | Yes (5 V) | 47 A, the classic Arduino choice |
| AO3400 | Yes (2.5 V) | Small SOT-23, works with 3.3 V boards |
| IRF520 / IRFZ44N | **No** | Needs ~10 V on the gate to turn fully on |

## Wiring (N-channel, low side)
1. Load from + supply to the drain; source to GND.
2. GPIO → **100–220 Ω** → gate.
3. **10 kΩ** from gate to GND, so it stays off while the board boots.
4. Add a flyback diode across inductive loads.

```warning
Pick a **logic-level** MOSFET (R_DS(on) specified at 4.5 V or 2.5 V). A standard MOSFET driven by 3.3–5 V only half-turns on and overheats.
```
