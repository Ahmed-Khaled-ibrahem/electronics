---
title: Wi-Fi والبلوتوث في Nano ESP32
summary: اتصل بشبكة Wi-Fi، وابحث عن الشبكات، وتواصل مع هاتفك
---
تتصل Nano ESP32 بشبكات **Wi-Fi بتردد 2.4 جيجاهرتز** وتدعم **البلوتوث منخفض الطاقة (BLE)**. حزمة اللوحة تتضمن كل شيء، فلا تحتاج مكتبات إضافية للأساسيات.

## البحث عن الشبكات
```cpp
#include <WiFi.h>

void setup() {
  Serial.begin(115200);
  WiFi.mode(WIFI_STA);   // act as a normal Wi-Fi client
}

void loop() {
  int n = WiFi.scanNetworks();
  Serial.printf("%d networks found\n", n);
  for (int i = 0; i < n; i++) {
    Serial.printf("%2d  %-24s  %d dBm\n",
                  i + 1, WiFi.SSID(i).c_str(), WiFi.RSSI(i));
  }
  delay(5000);
}
```

## الاتصال بشبكتك
```cpp
#include <WiFi.h>

const char* ssid = "YourNetwork";
const char* password = "YourPassword";

void setup() {
  Serial.begin(115200);
  WiFi.begin(ssid, password);

  Serial.print("Connecting");
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println();
  Serial.print("Connected! IP address: ");
  Serial.println(WiFi.localIP());
}

void loop() {
}
```

```note
**RSSI** هو قوة الإشارة بوحدة dBm: نحو −50 ممتازة، و−70 مقبولة، وما دون −80 ضعيفة.
```

## ماذا بعد مع Wi-Fi؟
- **Arduino Cloud**: لوحات معلومات وتحكم من الهاتف دون كود شبكات. انظر [أول مشروع سحابي](ref:cloud-first-project).
- **MQTT**: تحدّث مع اللوحة من أي مكان عبر طرفية MQTT في هذا التطبيق. انظر [ESP32 عبر MQTT](ref:mqtt-esp32).
- **الأمثلة**: تتضمن **File > Examples > WiFi** و**WebServer** خادم ويب يمكنك فتحه من متصفح هاتفك.

## البلوتوث
تدعم ESP32-S3 **البلوتوث منخفض الطاقة (BLE)** وليس البلوتوث الكلاسيكي (فلا يوجد SPP أو اتصال تسلسلي على طريقة HC-05). لإرسال النص بين اللوحة وهاتفك استخدم خدمة BLE UART: انظر [ESP32 عبر BLE UART](ref:ble-uart-esp32) وطرفية BLE في هذا التطبيق.

```warning
يستهلك Wi-Fi تيارًا كبيرًا على دفعات قصيرة. غذِّ اللوحة من منفذ USB أو مصدر جيد؛ فالتغذية الضعيفة تسبب إعادة تشغيل عشوائية عند بدء Wi-Fi.
```
