---
title: تجهيز ESP32 لـ MQTT (عبر الإنترنت)
summary: تحدّث مع ESP32 من أي مكان عبر وسيط MQTT عام
---
## طريقة العمل
MQTT بروتوكول رسائل خفيف لإنترنت الأشياء. لا يتصل ESP32 والهاتف ببعضهما مباشرة، بل يتصل كلاهما عبر الإنترنت بـ **وسيط (Broker)**، وهو خادم يمرّر الرسائل، ويتبادلان الرسائل على **مواضيع (Topics)**.

**عنوان MAC** للوحة هو معرّفها، ومنه تُبنى المواضيع الثلاثة التي يستخدمها الطرفان:

| الموضوع | الاتجاه |
|---|---|
| `electronics-app/<MAC>/rx` | من الهاتف إلى ESP32 |
| `electronics-app/<MAC>/tx` | من ESP32 إلى الهاتف |
| `electronics-app/<MAC>/status` | `online` / `offline` (يحفظه الوسيط) |

يُكتب `<MAC>` بدون نقطتين، مثل `246F28ABCDEF`. يمكن أن يكون الهاتف واللوحة على شبكتين مختلفتين، حتى في بلدين مختلفين.

```warning
**البيانات عامة وغير مؤمّنة.** الوسيط الافتراضي (`broker.hivemq.com`) مجاني ومفتوح للجميع، بلا كلمة مرور ولا تشفير. أي شخص يعرف عنوان MAC للوحتك أو يخمّنه يمكنه قراءة رسائلك وإرسال أوامر للوحتك. لا ترسل كلمات مرور أو بيانات شخصية، ولا تتحكم في أي شيء قد يكون خطيرًا (كهرباء المنزل، الأقفال، السخانات). للمشاريع الحقيقية استخدم وسيطك الخاص مع اسم مستخدم وكلمة مرور وTLS.
```

## الخطوات
1. ثبّت **Arduino IDE**، وأضف حزمة اللوحات **esp32 by Espressif**، واختر لوحتك (مثل *ESP32 Dev Module*).
2. من **Library Manager** ثبّت مكتبة **PubSubClient** من *Nick O'Leary*.
3. انسخ الكود بالأسفل واكتب اسم شبكة الواي فاي وكلمة مرورها في أعلاه. يتصل ESP32 بشبكات **2.4 GHz** فقط.
4. ارفع الكود وافتح **الشاشة التسلسلية (Serial Monitor)** على **115200** baud. تطبع اللوحة عنوان MAC داخل إطار، مثل `24:6F:28:AB:CD:EF`.
5. في التطبيق افتح **MQTT ← إضافة لوحة** واكتب عنوان MAC أو الصقه. يُحفظ العنوان، فتفعل هذا مرة واحدة فقط.
6. عندما تصبح الحالة **متصل** وتظهر رسالة *اللوحة متصلة*، اكتب `led on` واضغط إرسال.

```tip
اضبط نهاية السطر في الطرفية على **LF (\n)**. يقرأ الكود أمرًا واحدًا في كل رسالة ويحذف نهاية السطر.
```

## الكود (Arduino، ESP32)
```cpp
#include <WiFi.h>
#include <esp_mac.h>
#include <PubSubClient.h> // Library Manager: "PubSubClient" by Nick O'Leary

// ---------- Change these ----------
const char *WIFI_SSID   = "your-wifi-name";
const char *WIFI_PASS   = "your-wifi-password";
const char *BROKER      = "broker.hivemq.com"; // must match the app's broker
const int   BROKER_PORT = 1883;
// ----------------------------------

const int LED_PIN = 2; // built-in LED on most dev boards

WiFiClient net;
PubSubClient mqtt(net);

String mac;         // AA:BB:CC:DD:EE:FF, type this into the app
String id;          // AABBCCDDEEFF, used in the topics
String topicRx;     // app -> ESP32
String topicTx;     // ESP32 -> app
String topicStatus; // online / offline

// Reads the Wi-Fi MAC burned into the chip. Works before Wi-Fi starts
// (WiFi.macAddress() returns 00:00:00:00:00:00 then on core 3.x).
String readMac() {
  uint8_t m[6];
  esp_read_mac(m, ESP_MAC_WIFI_STA);
  char buf[18];
  snprintf(buf, sizeof(buf), "%02X:%02X:%02X:%02X:%02X:%02X",
           m[0], m[1], m[2], m[3], m[4], m[5]);
  return String(buf);
}

void printMac() {
  Serial.println();
  Serial.println("=====================================");
  Serial.println("  MAC address: " + mac);
  Serial.println("  App: MQTT > Add board");
  Serial.println("=====================================");
}

void sendLine(const String &text) {
  String line = text + "\n";
  mqtt.publish(topicTx.c_str(), line.c_str());
}

// Called for every message the app sends.
void onMessage(char *topic, byte *payload, unsigned int length) {
  String cmd;
  for (unsigned int i = 0; i < length; i++) cmd += (char)payload[i];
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

void connectWiFi() {
  if (WiFi.status() == WL_CONNECTED) return;
  Serial.print("Wi-Fi: connecting to ");
  Serial.println(WIFI_SSID);
  WiFi.begin(WIFI_SSID, WIFI_PASS);
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println();
  Serial.println("Wi-Fi: connected, IP " + WiFi.localIP().toString());
}

void connectMqtt() {
  while (!mqtt.connected()) {
    connectWiFi();
    Serial.print("MQTT: connecting to ");
    Serial.println(BROKER);
    String clientId = "esp32-" + id;
    // Last will: if the board drops off, the broker tells the app "offline".
    if (mqtt.connect(clientId.c_str(), topicStatus.c_str(), 1, true, "offline")) {
      mqtt.publish(topicStatus.c_str(), "online", true);
      mqtt.subscribe(topicRx.c_str());
      Serial.println("MQTT: connected");
      printMac();
    } else {
      Serial.print("MQTT: failed, state ");
      Serial.println(mqtt.state());
      delay(3000);
    }
  }
}

void setup() {
  Serial.begin(115200);
  delay(500);
  pinMode(LED_PIN, OUTPUT);

  WiFi.mode(WIFI_STA);
  mac = readMac();
  id = mac;
  id.replace(":", "");
  topicRx     = "electronics-app/" + id + "/rx";
  topicTx     = "electronics-app/" + id + "/tx";
  topicStatus = "electronics-app/" + id + "/status";
  printMac();

  mqtt.setServer(BROKER, BROKER_PORT);
  mqtt.setCallback(onMessage);
  mqtt.setBufferSize(512); // longest message in bytes
  mqtt.setKeepAlive(30);
  connectMqtt();
}

void loop() {
  if (!mqtt.connected()) connectMqtt(); // reconnects after Wi-Fi drops
  mqtt.loop();

  // Anything typed in the Serial Monitor is forwarded to the app.
  if (Serial.available()) {
    String line = Serial.readStringUntil('\n');
    line.trim();
    if (line.length()) sendLine(line);
  }

  // A heartbeat every 10 s so you can see data arriving.
  static uint32_t last = 0;
  if (millis() - last > 10000) {
    last = millis();
    sendLine("uptime " + String(millis() / 1000) + " s");
  }
}
```

## حل المشكلات
- **يُطبع عنوان MAC بالشكل `00:00:00:00:00:00`:** لديك نسخة قديمة من هذا الكود كانت تستخدم `WiFi.macAddress()`. انسخ الكود من جديد؛ فهو يقرأ العنوان من الشريحة بـ `esp_read_mac()`.
- **الواي فاي لا يتصل (نقاط بلا نهاية):** تحقق من الاسم وكلمة المرور، ومن أن الشبكة 2.4 GHz. الشبكات التي تعمل على 5 GHz فقط لا تعمل.
- **`MQTT: failed, state -2`:** اللوحة لا تصل إلى الوسيط. بعض شبكات المدارس والشركات تحجب المنفذ 1883. جرّب نقطة اتصال من الهاتف.
- **التطبيق متصل لكن لا يصل شيء:** قارن عنوان MAC في التطبيق بالعنوان في الشاشة التسلسلية، وتأكد أن وسيط التطبيق (زر الترس) يطابق `BROKER` و`BROKER_PORT` في الكود.
- **"اللوحة غير متصلة":** انقطعت الطاقة أو الواي فاي عن اللوحة. يرسل الوسيط هذه الرسالة بعد نحو 45 ثانية من توقف اللوحة عن الرد.
- **الرسائل الطويلة تُقطع:** زِد قيمة `setBufferSize`. اجعل الرسائل قصيرة، أمرًا واحدًا في كل رسالة.

```note
يتصل التطبيق عبر منفذ TCP رقم 1883 على الهواتف والحواسيب، وعبر WebSockets آمنة (المنفذ 8884) في نسخة الويب. يستخدم ESP32 المنفذ 1883 دائمًا. لاستخدام وسيطك الخاص غيّره في التطبيق بزر الترس وفي الكود.
```
