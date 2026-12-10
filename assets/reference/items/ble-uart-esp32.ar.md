---
title: تجهيز ESP32 لـ BLE UART
summary: اجعل ESP32 يتحدث مع التطبيق عبر BLE كمنفذ تسلسلي لاسلكي
---
## طريقة العمل
لا يوجد في BLE "منفذ تسلسلي". الحل الشائع هو **خدمة Nordic UART ‏(NUS)**: خدمة واحدة فيها خاصيتان تعملان مثل سلكي TX وRX في UART.

| UUID | الاتجاه | الخاصية |
|---|---|---|
| `6E400001-…` | الخدمة | |
| `6E400002-…` | الهاتف ← ESP32 ‏(RX) | Write |
| `6E400003-…` | ESP32 ← الهاتف ‏(TX) | Notify |

تكتشف الطرفية هذه الخدمة تلقائيًا. وتُكتشف كذلك وحدات مثل **HM-10 / AT-09 / JDY** (الخدمة `FFE0` والخاصية `FFE1`).

## الخطوات
1. ثبّت **Arduino IDE** وأضف حزمة اللوحات **esp32 by Espressif** واختر لوحتك (مثل *ESP32 Dev Module*).
2. ارفع الكود بالأسفل.
3. افتح **BLE** في هذا التطبيق واضغط **بحث**. سيظهر `ESP32-UART` مع شارة *UART*.
4. اضغط عليه. عندما تصبح الحالة **متصل**، اكتب `led on` واضغط إرسال.

```tip
اضبط نهاية السطر في الطرفية على **LF (\n)**، فالكود يقرأ أمرًا واحدًا في كل سطر.
```

## الكود (Arduino، ESP32)
```cpp
#include <BLEDevice.h>
#include <BLEServer.h>
#include <BLEUtils.h>
#include <BLE2902.h>

#define SERVICE_UUID "6E400001-B5A3-F393-E0A9-E50E24DCCA9E"
#define RX_UUID      "6E400002-B5A3-F393-E0A9-E50E24DCCA9E" // الهاتف -> ESP32
#define TX_UUID      "6E400003-B5A3-F393-E0A9-E50E24DCCA9E" // ESP32 -> الهاتف

const int LED_PIN = 2; // الليد المدمج في أغلب لوحات التطوير

BLECharacteristic *txChar;
bool connected = false;

void sendLine(const String &text) {
  if (!connected) return;
  String line = text + "\n";
  txChar->setValue((uint8_t *)line.c_str(), line.length());
  txChar->notify();
}

class ServerCallbacks : public BLEServerCallbacks {
  void onConnect(BLEServer *server) override { connected = true; }
  void onDisconnect(BLEServer *server) override {
    connected = false;
    server->startAdvertising(); // للسماح للهاتف بإعادة الاتصال
  }
};

class RxCallbacks : public BLECharacteristicCallbacks {
  void onWrite(BLECharacteristic *c) override {
    String cmd = c->getValue(); // في النسخة 2.x استخدم: c->getValue().c_str()
    cmd.trim();
    Serial.println("Got: " + cmd);

    if (cmd == "led on") {
      digitalWrite(LED_PIN, HIGH);
      sendLine("LED is ON");
    } else if (cmd == "led off") {
      digitalWrite(LED_PIN, LOW);
      sendLine("LED is OFF");
    } else {
      sendLine("Unknown: " + cmd);
    }
  }
};

void setup() {
  Serial.begin(115200);
  pinMode(LED_PIN, OUTPUT);

  BLEDevice::init("ESP32-UART"); // الاسم الذي يظهر في قائمة البحث
  BLEServer *server = BLEDevice::createServer();
  server->setCallbacks(new ServerCallbacks());

  BLEService *service = server->createService(SERVICE_UUID);
  txChar = service->createCharacteristic(TX_UUID, BLECharacteristic::PROPERTY_NOTIFY);
  txChar->addDescriptor(new BLE2902());

  BLECharacteristic *rxChar = service->createCharacteristic(
      RX_UUID, BLECharacteristic::PROPERTY_WRITE | BLECharacteristic::PROPERTY_WRITE_NR);
  rxChar->setCallbacks(new RxCallbacks());

  service->start();
  BLEAdvertising *adv = BLEDevice::getAdvertising();
  adv->addServiceUUID(SERVICE_UUID);
  adv->setScanResponse(true);
  BLEDevice::startAdvertising();
  Serial.println("Waiting for the app...");
}

void loop() {
  // كل ما يُكتب في Serial Monitor يُرسل إلى الهاتف.
  if (Serial.available()) {
    sendLine(Serial.readStringUntil('\n'));
  }

  // رسالة كل 5 ثوانٍ لترى البيانات وهي تصل.
  static uint32_t last = 0;
  if (connected && millis() - last > 5000) {
    last = millis();
    sendLine("uptime " + String(millis() / 1000) + " s");
  }
}
```

## حل المشكلات
- **الجهاز لا يظهر في القائمة:** تأكد أن الكود يعمل (راقب Serial Monitor على 115200) وأن الهاتف غير متصل به من تطبيق آخر.
- **أندرويد يطلب إذن "الأجهزة القريبة":** وافق عليه، فالبحث لا يعمل بدونه.
- **الرسائل الطويلة تصل مقطوعة:** الإشعار الواحد يحمل *MTU − 3* بايت كحد أقصى (20 بايت قبل رفع MTU). يطلب التطبيق MTU أكبر، لكن اجعل الرسائل قصيرة أو أرسلها سطرًا بسطر.

```note
يعمل مع كل شرائح عائلة ESP32 ‏(ESP32 وS3 وC3 وC6 وH2)، وعلى أندرويد وآيفون.
```
