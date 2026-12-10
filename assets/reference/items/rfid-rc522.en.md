---
folder: sensors
title: RFID reader RC522
summary: Reads 13.56 MHz cards and key tags (MIFARE) over SPI, for locks and attendance
tags: [sensor, rfid, nfc, rc522, mifare, spi]
order: 11
image: images/parts/rfid-rc522.jpg
---
## Specs
| Item | Value |
|---|---|
| Supply | **3.3 V only** |
| Frequency | 13.56 MHz |
| Cards | MIFARE Classic 1K / 4K, Ultralight, NTAG (most kit cards and key fobs) |
| Range | up to about 3–5 cm |
| Interface | SPI (I2C/UART on the chip, but modules are wired for SPI) |

```warning
Power the RC522 from **3.3 V**. 5 V on VCC damages it. Its data pins work with an Uno in practice, but a level shifter or a 3.3 V board (ESP32) is safer.
```

## Wiring
```pins
SDA (SS): D10 on Uno · GPIO 5 on ESP32
SCK: D13 on Uno · GPIO 18 on ESP32
MOSI: D11 on Uno · GPIO 23 on ESP32
MISO: D12 on Uno · GPIO 19 on ESP32
IRQ: Not connected
GND: GND
RST: D9 on Uno · GPIO 22 on ESP32
3.3V: 3.3 V
```

See [SPI](ref:spi) for how the bus works.

## Code (Arduino): print each card's UID
Install **MFRC522** (by GithubCommunity) from the Library Manager.

```cpp
#include <SPI.h>
#include <MFRC522.h>

#define SS_PIN 10
#define RST_PIN 9

MFRC522 rfid(SS_PIN, RST_PIN);

void setup() {
  Serial.begin(9600);
  SPI.begin();
  rfid.PCD_Init();
  Serial.println("Hold a card near the reader");
}

void loop() {
  if (!rfid.PICC_IsNewCardPresent() || !rfid.PICC_ReadCardSerial()) return;

  Serial.print("UID:");
  for (byte i = 0; i < rfid.uid.size; i++) {
    Serial.print(rfid.uid.uidByte[i] < 0x10 ? " 0" : " ");
    Serial.print(rfid.uid.uidByte[i], HEX);
  }
  Serial.println();

  rfid.PICC_HaltA();      // stop reading this card
  rfid.PCD_StopCrypto1();
}
```

```tip
For a simple lock, compare the UID with a list of allowed UIDs. Card UIDs can be copied, so don't rely on them for real security.
```
