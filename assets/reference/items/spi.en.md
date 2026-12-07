---
folder: protocols
title: SPI
summary: Fast full-duplex bus with a select line per device
tags: [protocol, spi, bus]
order: 2
---
## In one sentence
The controller generates a clock and exchanges data in **both directions at the same time**. Each device has its own **chip-select** wire instead of an address.

## Wires
```pins
SCK: Clock, from the controller
MOSI (COPI): Controller → device data
MISO (CIPO): Device → controller data
CS / SS: Chip select, active LOW, one per device
```

## Why use it
- Fast: often **8–80 MHz**, compared to I2C's 0.1–1 MHz.
- Simple shift registers inside, with no addresses or ACKs.
- Used by SD cards, TFT displays, flash memory, ADCs, and the nRF24L01 and LoRa radios.

## Modes
The clock polarity (CPOL) and phase (CPHA) must match the device's datasheet.

| Mode | CPOL | CPHA | Sample on |
|---|---|---|---|
| 0 | 0 | 0 | Rising edge (most common) |
| 1 | 0 | 1 | Falling edge |
| 2 | 1 | 0 | Falling edge |
| 3 | 1 | 1 | Rising edge |

## Code (Arduino)
```cpp
#include <SPI.h>

const int csPin = 10;

void setup() {
  pinMode(csPin, OUTPUT);
  digitalWrite(csPin, HIGH);
  SPI.begin();
}

uint8_t transfer(uint8_t data) {
  SPI.beginTransaction(SPISettings(1000000, MSBFIRST, SPI_MODE0));
  digitalWrite(csPin, LOW);
  uint8_t reply = SPI.transfer(data);
  digitalWrite(csPin, HIGH);
  SPI.endTransaction();
  return reply;
}

void loop() {}
```

```tip
Keep SPI wires short (under ~20 cm) at high speeds. Add a 10 kΩ pull-up on each CS so devices stay deselected while the microcontroller boots.
```
