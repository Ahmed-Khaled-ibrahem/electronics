---
folder: learn-esp32
title: Wi-Fi and Bluetooth on Nano ESP32
summary: Connect to Wi-Fi, scan networks, and talk to your phone
tags: [esp32, nano esp32, wifi, bluetooth, ble, network, iot]
order: 3
---
The Nano ESP32 connects to **2.4 GHz Wi-Fi** and supports **Bluetooth Low Energy**. The board package includes everything; no extra libraries are needed for the basics.

## Scan for networks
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

## Connect to your network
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
**RSSI** is the signal strength in dBm: about −50 is excellent, −70 is fair, below −80 is weak.
```

## What next with Wi-Fi?
- **Arduino Cloud**: dashboards and phone control without networking code. See [Your first Cloud project](ref:cloud-first-project).
- **MQTT**: chat with the board from anywhere with this app's MQTT terminal. See [ESP32 over MQTT](ref:mqtt-esp32).
- **Examples**: **File > Examples > WiFi** and **WebServer** include a web server you can open from your phone's browser.

## Bluetooth
The ESP32-S3 supports **Bluetooth LE**, not Classic Bluetooth (so no SPP / HC-05-style serial). To send text between the board and your phone, use a BLE UART service: see [ESP32 BLE UART](ref:ble-uart-esp32) and this app's BLE terminal.

```warning
Wi-Fi uses a lot of current in short bursts. Power the board from a good USB port or supply; weak power causes random resets when Wi-Fi starts.
```
