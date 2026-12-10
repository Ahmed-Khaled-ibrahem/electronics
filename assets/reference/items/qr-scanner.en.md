---
folder: sensors
title: QR / barcode scanner module (GM65)
summary: Camera module that reads QR and barcodes and sends the text over UART
tags: [sensor, qr, barcode, scanner, gm65, uart, serial]
order: 17
image: images/parts/qr-scanner.jpg
---
## What it is
The **GM65** (and similar GM861, GM805 modules) contains a camera, a light and a decoder. Point it at a code and it sends the decoded **text over serial**, like a USB barcode gun. Your board only reads characters.

## Specs (GM65)
| Item | Value |
|---|---|
| Supply | 5 V (about 160 mA while scanning) |
| Interface | UART TTL, **9600 baud** default (also USB on some versions) |
| Codes | QR, Data Matrix, PDF417, EAN-13, UPC, Code 128, Code 39 and more |
| Read distance | about 5–30 cm, depending on code size |

## Wiring
```pins
VCC: 5 V
GND: GND
TX: Board RX: D2 on Uno (SoftwareSerial) · GPIO 16 on ESP32
RX: Board TX: D3 on Uno (SoftwareSerial) · GPIO 17 on ESP32
```

```note
TX of one side always goes to RX of the other. See [UART](ref:uart).
```

## Scan modes
The module is configured by **scanning special setting barcodes** printed in its manual:
| Mode | Behavior |
|---|---|
| Manual (default on many units) | Scans while the trigger button is pressed |
| Continuous | Scans all the time |
| Induction / sensing | Wakes up when it sees something new in front of it |

## Code (Arduino Uno)
```cpp
#include <SoftwareSerial.h>

SoftwareSerial scanner(2, 3); // RX, TX
String code;

void setup() {
  Serial.begin(9600);
  scanner.begin(9600);
  Serial.println("Scan a code");
}

void loop() {
  while (scanner.available()) {
    char c = scanner.read();
    if (c == '\r' || c == '\n') {   // end of one code
      if (code.length() > 0) {
        Serial.print("Scanned: ");
        Serial.println(code);
        code = "";
      }
    } else {
      code += c;
    }
  }
}
```

```tip
On ESP32 use a hardware port instead of SoftwareSerial: `Serial2.begin(9600, SERIAL_8N1, 16, 17);` and read from `Serial2`.
```
