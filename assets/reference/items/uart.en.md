---
folder: protocols
title: UART (Serial)
summary: "Point-to-point serial with no clock wire: TX to RX, same baud rate"
tags: [protocol, uart, serial, rs232]
order: 3
---
## In one sentence
Two devices send bytes to each other over **crossed wires** (TX → RX), at a speed they have both agreed on (the **baud rate**).

## Wires
```pins
TX: Transmit, connect to the other device's RX
RX: Receive, connect to the other device's TX
GND: Common ground, always required
```

## A frame (8N1)
```truth
Start D0 D1 D2 D3 D4 D5 D6 D7 | Stop
0 1 0 0 0 0 0 1 0 | 1
```
The row above sends `'A'` (0x41), least significant bit first. The line idles HIGH, the start bit is LOW and the stop bit is HIGH.

## Common baud rates
`9600`, `19200`, `38400`, `57600`, `115200`. Both sides **must** match, or you receive garbage characters.

```warning
Match voltage levels: a 5 V Arduino TX can damage a 3.3 V ESP32's RX, so use a level shifter or divider. **RS-232** ports (±12 V) need a MAX3232 converter and must never be wired directly to a microcontroller.
```

## Code: bridge USB to a second port
```cpp
// ESP32: Serial2 on GPIO16 (RX2) / GPIO17 (TX2)
void setup() {
  Serial.begin(115200);
  Serial2.begin(9600, SERIAL_8N1, 16, 17);
}

void loop() {
  while (Serial2.available()) Serial.write(Serial2.read());
  while (Serial.available()) Serial2.write(Serial.read());
}
```
