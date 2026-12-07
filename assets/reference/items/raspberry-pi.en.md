---
folder: pinouts
title: Raspberry Pi 40-pin header
summary: GPIO header of Pi 2/3/4/5 and Zero, BCM numbers with physical pins
tags: [raspberry pi, gpio, linux, 3v3]
order: 6
---
Physical pin numbers are in brackets: odd pins on the left column, even pins on the right, pin 1 nearest the corner. Code normally uses the **BCM (GPIO) numbers**.

```pinout
name: RASPBERRY PI
package: board
left:
  - "3V3 (1) | power"
  - "GPIO2 SDA (3) | comm"
  - "GPIO3 SCL (5) | comm"
  - "GPIO4 (7) | gpio"
  - "GND (9) | ground"
  - "GPIO17 (11) | gpio"
  - "GPIO27 (13) | gpio"
  - "GPIO22 (15) | gpio"
  - "3V3 (17) | power"
  - "GPIO10 MOSI (19) | comm"
  - "GPIO9 MISO (21) | comm"
  - "GPIO11 SCLK (23) | comm"
  - "GND (25) | ground"
  - "ID_SD (27) | nc"
  - "GPIO5 (29) | gpio"
  - "GPIO6 (31) | gpio"
  - "GPIO13 PWM1 (33) | pwm"
  - "GPIO19 (35) | gpio"
  - "GPIO26 (37) | gpio"
  - "GND (39) | ground"
right:
  - "5V (2) | power"
  - "5V (4) | power"
  - "GND (6) | ground"
  - "GPIO14 TXD (8) | comm"
  - "GPIO15 RXD (10) | comm"
  - "GPIO18 PWM0 (12) | pwm"
  - "GND (14) | ground"
  - "GPIO23 (16) | gpio"
  - "GPIO24 (18) | gpio"
  - "GND (20) | ground"
  - "GPIO25 (22) | gpio"
  - "GPIO8 CE0 (24) | comm"
  - "GPIO7 CE1 (26) | comm"
  - "ID_SC (28) | nc"
  - "GND (30) | ground"
  - "GPIO12 PWM0 (32) | pwm"
  - "GND (34) | ground"
  - "GPIO16 (36) | gpio"
  - "GPIO20 (38) | gpio"
  - "GPIO21 (40) | gpio"
```

```warning
GPIO pins are **3.3 V and not 5 V tolerant**: 5 V on a GPIO can permanently damage the Pi. Keep each pin's current low, roughly 16 mA maximum.
```

```note
Pins 27 and 28 (ID_SD/ID_SC) are reserved for HAT identification EEPROMs. Enable I2C, SPI and serial with `sudo raspi-config` → *Interface Options*.
```

```python
# Blink an LED on GPIO17 (physical pin 11)
from gpiozero import LED
from time import sleep

led = LED(17)
while True:
    led.toggle()
    sleep(0.5)
```
