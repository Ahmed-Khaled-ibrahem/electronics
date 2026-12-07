---
folder: components
title: Capacitor
summary: Stores charge; filters, decouples and times
tags: [passive, capacitor, farad]
order: 2
---
![Capacitor symbol](images/capacitor.svg)
![Polarized capacitor symbol](images/capacitor-polarized.svg)

## What it is
Two plates separated by an insulator. It stores energy in an electric field, blocks DC and passes AC. The charge is **Q = C × V**.

## Types
| Type | Range | Polarized | Use |
|---|---|---|---|
| Ceramic | 1 pF – 10 µF | No | Decoupling, high frequency |
| Electrolytic | 1 µF – 10 mF | **Yes** | Bulk filtering in power supplies |
| Tantalum | 0.1 – 1000 µF | **Yes** | Compact, stable filtering |
| Film | 1 nF – 100 µF | No | Audio, timing, AC |

## Pins
```pins
+ (long leg): Positive, on polarized types
− (stripe): Negative, marked with a stripe on the body
```

## Typical uses
- **100 nF** ceramic next to every IC's power pin (decoupling)
- Smoothing rectified DC
- RC timing and filters: τ = R × C

```warning
An electrolytic capacitor connected backwards, or above its voltage rating, can bulge or burst. Choose a rating at least 1.5× the circuit voltage.
```
