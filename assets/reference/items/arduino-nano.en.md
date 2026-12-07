---
folder: pinouts
title: Arduino Nano
summary: Breadboard-friendly ATmega328P board with 8 analog inputs
tags: [arduino, atmega328p, board, 5v]
order: 2
---
Same chip as the Uno in a 30-pin package that plugs straight into a breadboard.

```pinout
name: ARDUINO NANO
package: board
left:
  - "D1 / TX | comm"
  - "D0 / RX | comm"
  - "RESET | control"
  - "GND | ground"
  - "D2 / INT0 | gpio"
  - "D3~ / INT1 | pwm"
  - "D4 | gpio"
  - "D5~ | pwm"
  - "D6~ | pwm"
  - "D7 | gpio"
  - "D8 | gpio"
  - "D9~ | pwm"
  - "D10~ / SS | pwm"
  - "D11~ / MOSI | pwm"
  - "D12 / MISO | comm"
right:
  - "VIN | power"
  - "GND | ground"
  - "RESET | control"
  - "5V | power"
  - "A7 | analog"
  - "A6 | analog"
  - "A5 / SCL | comm"
  - "A4 / SDA | comm"
  - "A3 | analog"
  - "A2 | analog"
  - "A1 | analog"
  - "A0 | analog"
  - "AREF | control"
  - "3V3 | power"
  - "D13 / SCK | comm"
```

## Differences from the Uno
- **8 analog inputs.** A6 and A7 are analog only: no `digitalRead` or `digitalWrite`.
- Mini-USB (classic) or USB-C (clones); many clones use the CH340 USB chip and need its driver.
- VIN accepts 7–12 V. The 3V3 pin supplies only a small current, so don't power modules from it.

```tip
If uploading fails on a clone, choose **Tools → Processor → ATmega328P (Old Bootloader)**.
```
