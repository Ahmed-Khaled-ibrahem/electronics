---
folder: pinouts
title: Arduino Nano
summary: Breadboard-friendly ATmega328P board with 8 analog inputs
tags: [arduino, atmega328p, board, 5v]
order: 2
---
Same chip as the Uno in a 30-pin package that plugs straight into a breadboard.

![Arduino Nano pinout](images/pinout/arduino-nano.jpg)

Tap the diagram to zoom in.

## Differences from the Uno
- **8 analog inputs.** A6 and A7 are analog only: no `digitalRead` or `digitalWrite`.
- Mini-USB (classic) or USB-C (clones); many clones use the CH340 USB chip and need its driver.
- VIN accepts 7–12 V. The 3V3 pin supplies only a small current, so don't power modules from it.

```tip
If uploading fails on a clone, choose **Tools → Processor → ATmega328P (Old Bootloader)**.
```
