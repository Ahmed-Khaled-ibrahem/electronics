---
folder: learn-first-sketches
title: Blink
summary: Turn an LED on and off every second
tags: [example, led, digitalWrite, output, beginner]
order: 1
---
The simplest thing an Arduino can do that you can *see*: blink the on-board LED.

## You need
- An Arduino board
- Optional: an LED and a 220 Ω resistor

## Circuit
Most boards have an LED already connected to a pin. The constant `LED_BUILTIN` always points to it (pin 13 on the UNO, Nano and Mega), so you don't need any wiring.

To blink an external LED instead, connect a 220 Ω resistor from pin 13 to the LED's **long leg** (anode, +), and the **short leg** (cathode, −) to **GND**.

![Blink circuit](images/learn/ex-blink-circuit.jpg)
![Blink schematic](images/learn/ex-blink-schematic.jpg)

```note
The resistor limits the current to protect the LED and the pin. With 5 V and a red LED (about 2 V drop), 220 Ω gives about 14 mA. Use the LED resistor calculator in this app for other LEDs.
```

## Code
Open it from **File > Examples > 01.Basics > Blink**, or type:

```cpp
void setup() {
  pinMode(LED_BUILTIN, OUTPUT);     // the LED pin is an output
}

void loop() {
  digitalWrite(LED_BUILTIN, HIGH);  // LED on
  delay(1000);                      // wait 1 second
  digitalWrite(LED_BUILTIN, LOW);   // LED off
  delay(1000);                      // wait 1 second
}
```

## How it works
- `pinMode(LED_BUILTIN, OUTPUT)` in `setup()` makes the pin an output.
- `digitalWrite(…, HIGH)` puts 5 V on the pin, so current flows and the LED lights. `LOW` sets it back to 0 V.
- `delay(1000)` waits 1000 milliseconds. While it waits, the board does nothing else. [Blink without delay](ref:ex-blink-without-delay) shows how to avoid that.

## Try it
- Make it blink faster with `delay(100)`.
- Make a "heartbeat": two short blinks, then a long pause.
