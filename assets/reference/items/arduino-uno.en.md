---
folder: pinouts
title: Arduino Uno R3
summary: ATmega328P board, 5 V logic, 14 digital and 6 analog pins
tags: [arduino, atmega328p, board, 5v]
order: 1
---
The classic beginner board.

![Arduino Uno pinout](images/pinout/arduino-uno.jpg)

Tap the diagram to zoom in.

## Specifications
| Item | Value |
|---|---|
| Microcontroller | ATmega328P @ 16 MHz |
| Logic level | 5 V |
| Flash / SRAM / EEPROM | 32 KB (0.5 KB bootloader) / 2 KB / 1 KB |
| Digital I/O | 14 (6 with PWM: 3, 5, 6, 9, 10, 11) |
| Analog inputs | 6 (A0–A5), 10-bit |
| Recommended VIN | 7–12 V |

## Special pins
```pins
D0 / D1: Serial (UART) RX / TX, shared with USB, avoid while uploading
D2 / D3: External interrupts INT0 / INT1
D10–D13: SPI: SS, MOSI, MISO, SCK
A4 / A5: I2C SDA / SCL (also on the two pins near AREF)
D13: Built-in LED
AREF: Reference voltage for analog inputs
```

```warning
Keep each I/O pin at or below **20 mA** (40 mA is the absolute maximum) and the whole chip under 200 mA. Use a transistor or driver for motors, relays and LED strips.
```
