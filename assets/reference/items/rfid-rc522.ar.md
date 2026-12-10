---
title: قارئ RFID طراز RC522
summary: يقرأ بطاقات وميداليات 13.56 ميجاهرتز (MIFARE) عبر SPI، للأقفال وتسجيل الحضور
---
## المواصفات
| البند | القيمة |
|---|---|
| التغذية | **‏3.3 فولت فقط** |
| التردد | ‏13.56 ميجاهرتز |
| البطاقات | ‏MIFARE Classic 1K / 4K وUltralight وNTAG (معظم بطاقات وميداليات الأطقم) |
| المدى | حتى 3–5 سم تقريبًا |
| الواجهة | ‏SPI (الشريحة تدعم I2C وUART لكن الوحدات موصولة لـ SPI) |

```warning
غذِّ RC522 من **3.3 فولت**. الـ 5 فولت على VCC تتلفه. أطراف البيانات تعمل مع Uno عمليًا، لكن محوّل المستويات أو لوحة 3.3 فولت (ESP32) أكثر أمانًا.
```

## التوصيل
```pins
SDA (SS): ‏D10 في Uno · GPIO 5 في ESP32
SCK: ‏D13 في Uno · GPIO 18 في ESP32
MOSI: ‏D11 في Uno · GPIO 23 في ESP32
MISO: ‏D12 في Uno · GPIO 19 في ESP32
IRQ: غير موصول
GND: الأرضي
RST: ‏D9 في Uno · GPIO 22 في ESP32
3.3V: ‏3.3 فولت
```

راجع [SPI](ref:spi) لفهم طريقة عمل الناقل.

## الكود (Arduino): طباعة الرقم التعريفي لكل بطاقة
ثبّت مكتبة **MFRC522** ‏(GithubCommunity) من مدير المكتبات.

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
لقفل بسيط قارن الرقم التعريفي (UID) بقائمة الأرقام المسموح بها. أرقام البطاقات يمكن نسخها، فلا تعتمد عليها في الأمان الحقيقي.
```
