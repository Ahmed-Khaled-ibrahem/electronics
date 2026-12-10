---
folder: bluetooth
title: ESP32 MQTT setup (internet)
summary: Chat with your ESP32 from anywhere through a public MQTT broker
tags: [mqtt, wifi, internet, esp32, broker, iot, terminal]
order: 3
---
## How it works
MQTT is a small messaging protocol for IoT. The ESP32 and the phone never talk directly. Both connect over the internet to a **broker** (a server that passes messages on), and they exchange messages on **topics**.

The board's **MAC address** is its id. It names the three topics both sides use:

| Topic | Direction |
|---|---|
| `electronics-app/<MAC>/rx` | Phone → ESP32 |
| `electronics-app/<MAC>/tx` | ESP32 → Phone |
| `electronics-app/<MAC>/status` | `online` / `offline` (kept by the broker) |

`<MAC>` is written without colons, for example `246F28ABCDEF`. The phone and the board can be on different networks, even in different countries.

```warning
**The data is public and not secured.** The default broker (`broker.hivemq.com`) is free and open to everyone, with no password and no encryption. Anyone who knows or guesses your board's MAC address can read your messages and send commands to your board. Don't send passwords or personal data, and don't control anything that could be dangerous (mains power, locks, heaters). For real projects, use your own broker with a username, password and TLS.
```

## Steps
1. Install **Arduino IDE**, add the **esp32 by Espressif** board package, and select your board (for example *ESP32 Dev Module*).
2. In **Library Manager**, install **PubSubClient** by *Nick O'Leary*.
3. Copy the sketch below and write your Wi-Fi name and password at the top. The ESP32 only joins **2.4 GHz** Wi-Fi.
4. Upload it and open the **Serial Monitor** at **115200** baud. The board prints its MAC address in a box, for example `24:6F:28:AB:CD:EF`.
5. In the app, open **MQTT → Add board** and type or paste the MAC. It is saved, so you only do this once.
6. When the status turns **Connected** and *Board is online* appears, type `led on` and press send.

```tip
Set the terminal's line ending to **LF (\n)**. The sketch reads one command per message and trims the line ending.
```

## Code (Arduino, ESP32)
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

## Troubleshooting
- **The MAC prints as `00:00:00:00:00:00`:** you have an older copy of this sketch that used `WiFi.macAddress()`. Copy the sketch again; it reads the MAC from the chip with `esp_read_mac()`.
- **Wi-Fi never connects (dots forever):** check the name and password, and that the network is 2.4 GHz. 5 GHz-only networks don't work.
- **`MQTT: failed, state -2`:** the board can't reach the broker. Some school or office networks block port 1883. Try a phone hotspot.
- **The app connects but nothing arrives:** compare the MAC in the app with the one in the Serial Monitor, and make sure the app's broker (gear button) matches `BROKER` and `BROKER_PORT` in the sketch.
- **"Board is offline":** the board lost power or Wi-Fi. The broker sends this about 45 s after the board stops answering.
- **Long messages are cut:** raise `setBufferSize`. Keep messages short, one command per message.

```note
The app connects over TCP port 1883 on phones and computers, and over secure WebSockets (port 8884) in the web version. The ESP32 always uses port 1883. To use your own broker, change it in the app with the gear button and in the sketch.
```
