---
title: ذراع تحكم BLE مع ESP32
summary: تحكّم في أي مشروع (روبوت، سيارة، إضاءة، محركات سيرفو، ألعاب) من ذراع التحكم في التطبيق عبر Bluetooth LE
---
## طريقة العمل
**ذراع التحكم** في هذا التطبيق هو جهاز تحكم عن بُعد لأي شيء تبنيه. يتصل عبر **BLE** بخدمة Nordic UART نفسها التي يستخدمها [طرفية BLE](ref:ble-uart-esp32)، ويرسل سطرًا نصيًا قصيرًا مع كل ضغطة وكل حركة لعصا التحكم. برنامجك يقرأ هذه الأسطر ويقرر عمل كل زر: تشغيل المحركات، أو تحريك سيرفو، أو تشغيل مرحّل، أو تغيير ألوان LED، أو تحريك لاعب في لعبة.

يعمل مع أي جهاز BLE UART: لوحة ESP32، أو أردوينو مع وحدة HM-10 / AT-09.

## التخطيطات
اختر التخطيط من قائمة **…** في شاشة الذراع، ويُحفظ اختيارك.

| التخطيط | اليسار | اليمين | مناسب لـ |
|---|---|---|---|
| عصا تحكم + أزرار | عصا `JL` | A B X Y | السيارات، الطائرات، أذرع الروبوت |
| أسهم + أزرار | أعلى أسفل يسار يمين | A B X Y | القوائم، الألعاب، الروبوتات خطوة بخطوة |
| عصاتا تحكم | عصا `JL` | عصا `JR` | قيادة الدبابة، التحريك الأفقي والرأسي |

في كل التخطيطات زرّا **اختيار** و**بدء** في المنتصف.

## البروتوكول
كل رسالة سطر واحد ينتهي بـ `\n`:

| السطر | المعنى |
|---|---|
| `BA1` | ضُغط الزر A |
| `BA0` | أُفلت الزر A |
| `JL:35,-80` | العصا اليسرى: x = 35، y = −80 |
| `JR:0,0` | أُفلتت العصا اليمنى (في المنتصف) |

حروف الأزرار: `A` `B` `X` `Y`، و`U` `D` `L` `R` (الأسهم)، و`S` (بدء)، و`E` (اختيار).

قيم العصا من **−100 إلى 100**. اليمين و**الأعلى** موجبان. الحركات الصغيرة قرب المنتصف تُرسل 0، والعصا عند إفلاتها ترسل دائمًا `0,0`.

```tip
تُرسل تحديثات العصا 20 مرة في الثانية على الأكثر حتى لا يزدحم الاتصال. أما ضغطات الأزرار فلا تضيع أبدًا وتصل بالترتيب.
```

## الخطوات
1. ثبّت **Arduino IDE**، وأضف حزمة لوحات **esp32 by Espressif**، واختر لوحتك.
2. ارفع البرنامج التالي وافتح الشاشة التسلسلية على سرعة **115200**.
3. افتح **ذراع التحكم** في التطبيق، واضغط **بحث**، واختر `ESP32-Gamepad`.
4. اضغط **A** فيتبدّل ضوء LED المدمج. حرّك العصا فتظهر القيم في الشاشة التسلسلية.
5. ضع الكود الخاص بك داخل `onButton()` و`onStick()`.

## الكود (Arduino، ESP32)
```cpp
#include <BLEDevice.h>
#include <BLEServer.h>
#include <BLEUtils.h>
#include <BLE2902.h>

#define SERVICE_UUID "6E400001-B5A3-F393-E0A9-E50E24DCCA9E"
#define RX_UUID      "6E400002-B5A3-F393-E0A9-E50E24DCCA9E" // phone -> ESP32
#define TX_UUID      "6E400003-B5A3-F393-E0A9-E50E24DCCA9E" // ESP32 -> phone

const int LED_PIN = 2; // built-in LED on most dev boards

BLECharacteristic *txChar;
volatile bool connected = false;

void sendLine(const String &text); // defined below

// Latest stick positions (-100..100), read them anywhere in loop().
int leftX = 0, leftY = 0, rightX = 0, rightY = 0;

// ---------------------------------------------------------------------
// Your code goes here.

void onButton(char id, bool pressed) {
  Serial.printf("Button %c %s\n", id, pressed ? "down" : "up");

  if (id == 'A' && pressed) {
    digitalWrite(LED_PIN, !digitalRead(LED_PIN));
    sendLine(digitalRead(LED_PIN) ? "LED on" : "LED off");
  }
  // if (id == 'B' && pressed) { ... }
  // if (id == 'U') { forward while held: pressed == true }
}

void onStick(char side, int x, int y) {
  Serial.printf("Stick %c x=%d y=%d\n", side, x, y);
}

// Called when the phone disconnects: stop anything that moves.
void onDisconnected() {
  leftX = leftY = rightX = rightY = 0;
  // stopMotors();
}

// ---------------------------------------------------------------------

void sendLine(const String &text) {
  if (!connected) return;
  String line = text + "\n";
  txChar->setValue((uint8_t *)line.c_str(), line.length());
  txChar->notify();
}

// Handles one complete line such as "BA1" or "JL:35,-80".
void handleLine(const String &line) {
  if (line.length() == 3 && line[0] == 'B') {
    onButton(line[1], line[2] == '1');
  } else if (line.length() > 3 && line[0] == 'J' && line[2] == ':') {
    int comma = line.indexOf(',');
    if (comma < 0) return;
    int x = line.substring(3, comma).toInt();
    int y = line.substring(comma + 1).toInt();
    if (line[1] == 'L') { leftX = x; leftY = y; }
    else                { rightX = x; rightY = y; }
    onStick(line[1], x, y);
  }
}

// One BLE write can hold several lines, or half of one: buffer them.
String rxBuffer;
QueueHandle_t lineQueue; // hands lines from the BLE task to loop()

class ServerCallbacks : public BLEServerCallbacks {
  void onConnect(BLEServer *server) override { connected = true; }
  void onDisconnect(BLEServer *server) override {
    connected = false;
    server->startAdvertising(); // allow the phone to reconnect
  }
};

class RxCallbacks : public BLECharacteristicCallbacks {
  void onWrite(BLECharacteristic *c) override {
    rxBuffer += c->getValue(); // core 2.x: rxBuffer += c->getValue().c_str();
    int nl;
    while ((nl = rxBuffer.indexOf('\n')) >= 0) {
      String *line = new String(rxBuffer.substring(0, nl));
      rxBuffer.remove(0, nl + 1);
      line->trim();
      if (xQueueSend(lineQueue, &line, 0) != pdTRUE) delete line;
    }
    if (rxBuffer.length() > 64) rxBuffer = ""; // garbage, start over
  }
};

void setup() {
  Serial.begin(115200);
  pinMode(LED_PIN, OUTPUT);
  lineQueue = xQueueCreate(32, sizeof(String *));

  BLEDevice::init("ESP32-Gamepad"); // the name shown in the scan list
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
  Serial.println("Waiting for the gamepad...");
}

void loop() {
  // Run the handlers here, not inside the BLE callback.
  String *line;
  while (xQueueReceive(lineQueue, &line, 0) == pdTRUE) {
    handleLine(*line);
    delete line;
  }

  static bool wasConnected = false;
  if (wasConnected && !connected) onDisconnected();
  wasConnected = connected;
}
```

```warning
كل ما يتحرك يجب أن يتوقف وحده إذا انقطع الاتصال. أبقِ الدالة `onDisconnected()` وأوقف المحركات داخلها.
```

## أفكار
**روبوت أو سيارة بعجلتين (L298N، عصا واحدة).** امزج قيم العصا في سرعتي المحرك الأيسر والأيمن:

```cpp
// In loop(), after reading the queue:
int left  = constrain(leftY + leftX, -100, 100);
int right = constrain(leftY - leftX, -100, 100);
setMotor(0, left);   // write your own setMotor(): direction pins + PWM
setMotor(1, right);  // speed = map(abs(v), 0, 100, 0, 255)
```

مع تخطيط **عصاتا تحكم** استخدم *قيادة الدبابة*: `setMotor(0, leftY); setMotor(1, rightY);`. راجع [L298N](ref:l298n) لطريقة التوصيل.

**تحريك أفقي ورأسي (محركا سيرفو).** `angle = map(x, -100, 100, 0, 180)`. راجع [محرك السيرفو](ref:servo).

**الإضاءة والمرحّلات.** استخدم الأزرار: `A` يبدّل [المرحّل](ref:relay-module)، و`X`/`Y` يغيّران ألوان LED.

**الألعاب.** أرسل `U` `D` `L` `R` لتحريك نقطة على شاشة [OLED](ref:oled-ssd1306)، واستخدم `S` لبدء جولة جديدة.

## حل المشكلات
- **الأزرار تبقى باهتة:** اتصل التطبيق لكنه لم يجد خدمة UART. تحقق من المعرّفات UUID، أو اختر الخصائص يدويًا من **… ← قناة البيانات**.
- **لا شيء في الشاشة التسلسلية:** اضبط السرعة على 115200، وتأكد أنه لا يوجد هاتف أو تطبيق آخر متصل باللوحة.
- **الحركات تصل متأخرة:** لا تضع `delay()` طويلة داخل `loop()`، لأن الأسطر تُعالج هناك.
