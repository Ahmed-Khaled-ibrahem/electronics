---
title: وحدة قارئ QR والباركود (GM65)
summary: وحدة كاميرا تقرأ أكواد QR والباركود وترسل النص عبر UART
---
## ما هي
وحدة **GM65** (ومثيلاتها GM861 وGM805) تحتوي كاميرا وإضاءة ومفكك أكواد. وجّهها نحو الكود فترسل **النص المقروء عبر المنفذ التسلسلي**، مثل قارئ الباركود في المحلات. لوحتك تقرأ الحروف فقط.

## المواصفات (GM65)
| البند | القيمة |
|---|---|
| التغذية | ‏5 فولت (حوالي 160 مللي أمبير أثناء القراءة) |
| الواجهة | ‏UART TTL بسرعة **9600** افتراضيًا (وUSB في بعض النسخ) |
| الأكواد | ‏QR وData Matrix وPDF417 وEAN-13 وUPC وCode 128 وCode 39 وغيرها |
| مسافة القراءة | حوالي 5–30 سم حسب حجم الكود |

## التوصيل
```pins
VCC: ‏5 فولت
GND: الأرضي
TX: إلى RX في اللوحة: ‏D2 في Uno ‏(SoftwareSerial) · GPIO 16 في ESP32
RX: إلى TX في اللوحة: ‏D3 في Uno ‏(SoftwareSerial) · GPIO 17 في ESP32
```

```note
طرف TX في أحد الجانبين يتصل دائمًا بطرف RX في الآخر. راجع [UART](ref:uart).
```

## أوضاع القراءة
تُضبط الوحدة **بقراءة أكواد إعدادات خاصة** مطبوعة في دليلها:
| الوضع | السلوك |
|---|---|
| يدوي (افتراضي في كثير من الوحدات) | يقرأ ما دام زر التشغيل مضغوطًا |
| مستمر | يقرأ طوال الوقت |
| الاستشعار | يستيقظ عندما يرى شيئًا جديدًا أمامه |

## الكود (Arduino Uno)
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
مع ESP32 استخدم منفذًا حقيقيًا بدل SoftwareSerial: ‏`Serial2.begin(9600, SERIAL_8N1, 16, 17);` واقرأ من `Serial2`.
```
