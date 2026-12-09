---
folder: bluetooth
title: ESP32 BLE UART setup
summary: Make an ESP32 talk to the BLE Terminal, like a wireless serial port
tags: [bluetooth, ble, esp32, uart, nus, terminal]
order: 1
---
## How it works
BLE has no "serial port". The common fix is the **Nordic UART Service (NUS)**: one service with two characteristics that behave like the TX and RX wires of a UART.

| UUID | Direction | Property |
|---|---|---|
| `6E400001-…` | Service | |
| `6E400002-…` | Phone → ESP32 (RX) | Write |
| `6E400003-…` | ESP32 → Phone (TX) | Notify |

The terminal finds this service by itself. Modules such as **HM-10 / AT-09 / JDY** (service `FFE0`, characteristic `FFE1`) are detected too.

## Steps
1. Install **Arduino IDE**, add the **esp32 by Espressif** board package, and select your board (for example *ESP32 Dev Module*).
2. Upload the sketch below.
3. Open the **BLE Terminal** in this app and tap **Scan**. `ESP32-UART` shows up with a *UART* badge.
4. Tap it. When the status turns **Connected**, type `led on` and press send.

```tip
Set the terminal's line ending to **LF (\n)**. The sketch reads one command per line.
```

## Code (Arduino, ESP32)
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
    server->startAdvertising(); // allow the phone to reconnect
  }
};

class RxCallbacks : public BLECharacteristicCallbacks {
  void onWrite(BLECharacteristic *c) override {
    String cmd = c->getValue(); // core 2.x: std::string cmd = c->getValue().c_str();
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

  BLEDevice::init("ESP32-UART"); // the name shown in the scan list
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
  // Anything typed in the Serial Monitor is forwarded to the phone.
  if (Serial.available()) {
    sendLine(Serial.readStringUntil('\n'));
  }

  // A heartbeat every 5 s so you can see data arriving.
  static uint32_t last = 0;
  if (connected && millis() - last > 5000) {
    last = millis();
    sendLine("uptime " + String(millis() / 1000) + " s");
  }
}
```

## Troubleshooting
- **Device not in the list:** make sure the sketch is running (check the Serial Monitor at 115200 baud) and that the phone is not already connected to it from another app.
- **Android asks for "Nearby devices":** allow it, the scan can't run without it.
- **Long messages arrive cut:** one notification carries at most *MTU − 3* bytes (20 bytes before the MTU is raised). The app asks for a bigger MTU, but keep messages short or send them line by line.

```note
Works with every ESP32 family chip (ESP32, S3, C3, C6, H2), and on both Android and iPhone.
```
