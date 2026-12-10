---
folder: pinouts
title: Arduino Mega 2560
summary: ATmega2560 board with 54 digital pins, 16 analog inputs and 4 UARTs
tags: [arduino, atmega2560, board, 5v]
order: 3
---
For projects that need many pins or several serial ports: 3D printers, robots, big LED matrices.

![Arduino Mega 2560 pinout](images/pinout/arduino-mega.jpg)

Tap the diagram to zoom in.

## Specifications
| Item | Value |
|---|---|
| Microcontroller | ATmega2560 @ 16 MHz |
| Logic level | 5 V |
| Flash / SRAM / EEPROM | 256 KB (8 KB bootloader) / 8 KB / 4 KB |
| Digital I/O | 54 (15 with PWM) |
| Analog inputs | 16 (A0–A15), 10-bit |

## Pin groups
```pins
D0 / D1: Serial: RX0 / TX0 (USB)
D19 / D18: Serial1: RX1 / TX1
D17 / D16: Serial2: RX2 / TX2
D15 / D14: Serial3: RX3 / TX3
D20 / D21: I2C: SDA / SCL
D50–D53: SPI: MISO, MOSI, SCK, SS
D2–D13, D44–D46: PWM outputs
D2, D3, D18–D21: External interrupts
D13: Built-in LED
```

```note
On the Mega, I2C is on **D20/D21**, not A4/A5, and SPI is on **D50–D53**, not D10–D13. Shields made for the Uno may need jumper wires.
```

```cpp
// Use the extra hardware serial ports
void setup() {
  Serial.begin(115200);   // USB
  Serial1.begin(9600);    // GPS on pins 19 (RX1) and 18 (TX1)
}

void loop() {
  if (Serial1.available()) Serial.write(Serial1.read());
}
```
