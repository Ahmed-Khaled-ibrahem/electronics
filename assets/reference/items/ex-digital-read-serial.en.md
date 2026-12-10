---
folder: learn-first-sketches
title: Read a button (Serial)
summary: Read a pushbutton and print its state to the Serial Monitor
tags: [example, button, digitalRead, serial, input, beginner]
order: 3
---
This example reads a pushbutton and sends its state to your computer over USB, so you can watch it in the **Serial Monitor**.

## You need
- Pushbutton
- 10 kΩ resistor
- Breadboard and jumper wires

## Circuit
- One leg of the button to **5V**.
- The other leg to **pin 2**, and through the 10 kΩ resistor to **GND**.

![Button circuit](images/learn/ex-digital-read-serial-circuit.jpg)
![Button schematic](images/learn/ex-digital-read-serial-schematic.jpg)

When the button is **open**, the resistor pulls pin 2 down to GND: it reads `LOW` (0). When **pressed**, the button connects the pin to 5 V: it reads `HIGH` (1).

```warning
Without the resistor the pin is **floating**: connected to nothing, it picks up noise and randomly reads HIGH or LOW. That's why a pull-down (or pull-up) resistor is needed.
```

## Code
```cpp
int pushButton = 2;

void setup() {
  Serial.begin(9600);         // start serial at 9600 bits per second
  pinMode(pushButton, INPUT);
}

void loop() {
  int buttonState = digitalRead(pushButton);
  Serial.println(buttonState);
  delay(1);                   // short pause for stability
}
```

## How it works
- `Serial.begin(9600)` opens a serial link to the computer at 9600 baud.
- `digitalRead(2)` returns `HIGH` (1) or `LOW` (0).
- `Serial.println()` sends the value followed by a new line.

Open **Tools > Serial Monitor**, set it to **9600 baud**, and press the button: the stream changes from `0`s to `1`s. Try **Tools > Serial Plotter** too.
