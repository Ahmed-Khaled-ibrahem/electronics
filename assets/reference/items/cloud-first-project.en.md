---
folder: learn-cloud
title: Your first Cloud project
summary: Control an LED from a dashboard and your phone, step by step
tags: [cloud, iot, quickstart, dashboard, led, wifi]
order: 3
---
In this project you control your board's LED from a web dashboard and from your phone.

## You need
- A board with Wi-Fi, for example **UNO R4 WiFi**, **Nano ESP32**, Nano 33 IoT or MKR WiFi 1010 (third-party ESP32/ESP8266 boards also work, with a manual setup and a secret key)
- A USB **data** cable
- A **2.4 GHz** Wi-Fi network (5 GHz is not supported)
- A computer with the **Arduino Cloud Agent** installed (the Cloud asks you to install it the first time)

## 1. Create an account
Sign up at arduino.cc and open **app.arduino.cc**. The free plan is enough.

## 2. Add your device
Plug the board in over USB, open **Devices** and click **+ Device**. Choose **Arduino boards**; the wizard detects your board and registers it.

![The Setup Device dialog](images/learn/cloud-device-setup.jpg)

Enter your Wi-Fi name and password when asked. (For a Nano ESP32 you enter them later, in the device's **Network** section.)

## 3. Create a Thing and a variable
Open **Things**, click **+ Thing**, and link it to your device in the **Device** panel.

![Creating a Thing](images/learn/cloud-thing-create.jpg)

Click **+ Variable**, choose **Boolean**, name it `led`, and set it to **Read & Write**.

![Choosing the variable type](images/learn/cloud-variable-type.jpg)

## 4. Write and upload the sketch
The Cloud generates a sketch that already knows about `led`. Open the **Sketch** tab and add two lines (marked below):

![The generated sketch](images/learn/cloud-sketch-editor.jpg)

```cpp
#include "thingProperties.h"

void setup() {
  Serial.begin(9600);
  delay(1500);
  initProperties();
  ArduinoCloud.begin(ArduinoIoTPreferredConnection);
  pinMode(LED_BUILTIN, OUTPUT);       // add this
}

void loop() {
  ArduinoCloud.update();
}

// runs automatically when 'led' changes in the Cloud
void onLedChange() {
  digitalWrite(LED_BUILTIN, led);     // add this
}
```

Click **Upload**, then open the **Serial Monitor** to watch it connect. After a minute the device shows **Online**.

## 5. Build a dashboard
Open **Dashboards**, create one, click **Add > Switch**, then **Link Variable** and pick `led`.

![Linking the switch to the variable](images/learn/cloud-widget-link.jpg)

Toggle the switch: the LED on your board follows.

## 6. On your phone
Install the **Arduino IoT Remote** app, sign in with the same account, and open your dashboard.

## It works when…
- The device is **Online**.
- The switch turns the LED on and off.
- The phone app controls it too.

```tip
If the board stays offline: check that the network is 2.4 GHz, that the password is right, and read the messages in the Serial Monitor.
```
