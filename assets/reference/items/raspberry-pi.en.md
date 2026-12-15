---
folder: pinouts
title: Raspberry Pi 40-pin header
summary: GPIO header of Pi 2/3/4/5 and Zero, BCM numbers with physical pins
tags: [raspberry pi, gpio, linux, 3v3]
order: 7
---
Physical pin numbers are in the circles: odd pins on the left column, even pins on the right, pin 1 nearest the corner. Code normally uses the **BCM (GPIO) numbers**.

![Raspberry Pi pinout](images/pinout/raspberry-pi.png)

Tap the diagram to zoom in.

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
