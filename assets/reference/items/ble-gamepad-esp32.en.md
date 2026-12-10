---
folder: bluetooth
title: BLE Gamepad with ESP32
summary: Control any project (robot, car, lights, servos, games) from the app's gamepad over Bluetooth LE
tags: [bluetooth, ble, esp32, gamepad, joystick, robot, car, remote control]
order: 2
---
## How it works
The **Gamepad** in this app is a remote control for anything you build. It connects over **BLE** to the same Nordic UART service as the [BLE terminal](ref:ble-uart-esp32) and sends one short text line for every press and every stick move. Your sketch reads the lines and decides what each control does: drive motors, move a servo, switch a relay, change LED colors, or move a player in a game.

It works with any BLE UART device: ESP32, or an Arduino with an HM-10 / AT-09 module.

## Layouts
Pick a layout from the **…** menu on the pad. The choice is remembered.

| Layout | Left | Right | Good for |
|---|---|---|---|
| Joystick + buttons | Stick `JL` | A B X Y | Cars, drones, robot arms |
| D-pad + buttons | Up Down Left Right | A B X Y | Menus, games, step robots |
| Two joysticks | Stick `JL` | Stick `JR` | Tank drive, pan and tilt |

Every layout also has **Select** and **Start** in the middle.

## The protocol
Each message is one line ending in `\n`:

| Line | Meaning |
|---|---|
| `BA1` | Button A pressed |
| `BA0` | Button A released |
| `JL:35,-80` | Left stick: x = 35, y = −80 |
| `JR:0,0` | Right stick released (centered) |

Button letters: `A` `B` `X` `Y`, `U` `D` `L` `R` (D-pad), `S` (Start), `E` (Select).

Stick values go from **−100 to 100**. Right and **up** are positive. Small moves near the center are sent as 0, and a released stick always sends `0,0`.

```tip
Stick updates are sent at most 20 times a second, so the link never floods. Button presses are never dropped and arrive in order.
```

## Steps
1. Install **Arduino IDE**, add the **esp32 by Espressif** board package and select your board.
2. Upload the sketch below and open the Serial Monitor at **115200** baud.
3. In the app open **Gamepad**, tap **Scan** and choose `ESP32-Gamepad`.
4. Press **A**: the built-in LED toggles. Move a stick: the values appear in the Serial Monitor.
5. Put your own code in `onButton()` and `onStick()`.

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
Anything that moves must stop by itself when the link drops. Keep the `onDisconnected()` function, and stop the motors there.
```

## Ideas
**Two-wheel robot or car (L298N, one stick).** Mix the stick into left and right motor speeds:

```cpp
// In loop(), after reading the queue:
int left  = constrain(leftY + leftX, -100, 100);
int right = constrain(leftY - leftX, -100, 100);
setMotor(0, left);   // write your own setMotor(): direction pins + PWM
setMotor(1, right);  // speed = map(abs(v), 0, 100, 0, 255)
```

With the **Two joysticks** layout use *tank drive* instead: `setMotor(0, leftY); setMotor(1, rightY);`. See [L298N](ref:l298n) for the wiring.

**Pan and tilt (two servos).** `angle = map(x, -100, 100, 0, 180)`. See [Servo](ref:servo).

**Lights and relays.** Use buttons: `A` toggles a [relay](ref:relay-module), `X`/`Y` cycle LED colors.

**Games.** Send `U` `D` `L` `R` to move a dot on an [OLED](ref:oled-ssd1306), and use `S` to start a new round.

## Troubleshooting
- **Controls stay dimmed:** the app connected but found no UART service. Check the UUIDs, or pick the characteristics by hand in **… → Data channel**.
- **Nothing in the Serial Monitor:** set the baud rate to 115200 and make sure no other phone or app is connected to the board.
- **Moves arrive late:** keep `loop()` free of long `delay()` calls, because the lines are handled there.
