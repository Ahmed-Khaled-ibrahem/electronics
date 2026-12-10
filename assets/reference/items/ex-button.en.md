---
folder: learn-first-sketches
title: Button controls an LED
summary: Turn an LED on while a pushbutton is pressed
tags: [example, button, led, digitalRead, input, beginner]
order: 6
---
Your first input → output program: the LED lights while the button is held down.

## You need
- Pushbutton
- 10 kΩ resistor
- Breadboard and jumper wires
- (uses the on-board LED on pin 13)

## Circuit
- Button: one leg to **5V**, the other to **pin 2**.
- 10 kΩ resistor from **pin 2** to **GND** (pull-down).

![Button circuit](images/learn/ex-button-circuit.jpg)
![Button schematic](images/learn/ex-button-schematic.jpg)

## Code
```cpp
const int buttonPin = 2;
const int ledPin = 13;

int buttonState = 0;

void setup() {
  pinMode(ledPin, OUTPUT);
  pinMode(buttonPin, INPUT);
}

void loop() {
  buttonState = digitalRead(buttonPin);

  if (buttonState == HIGH) {   // pressed
    digitalWrite(ledPin, HIGH);
  } else {
    digitalWrite(ledPin, LOW);
  }
}
```

## How it works
Released, the resistor holds pin 2 at 0 V (`LOW`). Pressed, the button connects it to 5 V (`HIGH`). The `if` copies that state to the LED.

## Try it
- Invert it: LED **off** while pressed.
- Skip the resistor entirely with the built-in pull-up: see [Input pull-up](ref:ex-input-pullup).
- Make the button **toggle** the LED: see [Count button presses](ref:ex-state-change).
