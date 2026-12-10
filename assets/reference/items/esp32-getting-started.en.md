---
folder: learn-esp32
title: Getting started with Nano ESP32
summary: Install the board package, upload a sketch, and use the RGB LED
tags: [esp32, nano esp32, wifi, bluetooth, setup, beginner]
order: 1
---
The **Arduino Nano ESP32** is a small Nano-sized board built around the **ESP32-S3** chip. It adds **Wi-Fi** and **Bluetooth** to the familiar Arduino workflow.

| | |
|---|---|
| Chip | ESP32-S3, dual-core 32-bit, 240 MHz |
| Wireless | Wi-Fi 2.4 GHz, Bluetooth 5 (LE) |
| Memory | 512 KB SRAM, 16 MB flash, 8 MB PSRAM |
| Logic voltage | **3.3 V** |
| USB | USB-C (also works as a keyboard or mouse) |

## 1. Install the board package
In the Arduino IDE 2, open the **Boards Manager** in the sidebar, search for **Nano ESP32** and click **Install**.

![Installing the Nano ESP32 package](images/learn/esp32-core.jpg)

## 2. Select the board
Connect the board with a USB-C **data** cable and pick it in the board selector.

![Selecting the Nano ESP32](images/learn/esp32-selector.jpg)

```note
You may see the board twice: once with a **USB/COM** port and once as **DFU**. Pick the one with the USB port.
```

## 3. Upload
Open **File > Examples > 01.Basics > Blink** and click **Upload**. The package also includes many ESP32 examples (Wi-Fi, Bluetooth, web servers…) under **File > Examples**.

![Nano ESP32 examples](images/learn/esp32-examples.jpg)

## The RGB LED
Besides the yellow LED on pin 13 (`LED_BUILTIN`), the board has an RGB LED. Its pins are **active-low**: `LOW` turns a color **on**.

```cpp
void setup() {
  pinMode(LED_RED, OUTPUT);
  pinMode(LED_GREEN, OUTPUT);
  pinMode(LED_BLUE, OUTPUT);
}

void loop() {
  digitalWrite(LED_RED, LOW);    // red on
  delay(500);
  digitalWrite(LED_RED, HIGH);   // red off
  digitalWrite(LED_GREEN, LOW);  // green on
  delay(500);
  digitalWrite(LED_GREEN, HIGH);
}
```

## Power
- Power it over **USB-C (5 V)**, or **6–21 V** on the **VIN** pin.
- There is no "5V" pin: **VBUS** gives 5 V only while USB powers the board.

```warning
The pins work at **3.3 V**. Never connect a 5 V signal directly to them; use a voltage divider or level shifter (see [5 V vs 3.3 V](ref:mcu-5v-3v3)).
```

## If the board stops responding
A sketch can crash the board or take over the USB port so it disappears from the port list. Press the **reset button twice** quickly: when the green LED pulses slowly the board is in **bootloader mode**, and you can upload a working sketch again.

## Next
- [Nano ESP32 pins](ref:esp32-pins)
- [Wi-Fi and Bluetooth](ref:esp32-wifi)
- [Your first Cloud project](ref:cloud-first-project)
