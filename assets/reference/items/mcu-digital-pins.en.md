---
folder: learn-electronics
title: Digital pins
summary: INPUT, INPUT_PULLUP and OUTPUT, and how much current a pin can give
tags: [pins, digital, input, output, pullup, current]
order: 1
---
Digital pins can be configured as **inputs** or **outputs** with `pinMode()`. Each mode behaves very differently.

## INPUT
Pins start as inputs. An input pin is **high-impedance**: it draws almost no current (like a 100 MΩ resistor in front of the pin). That makes it great for reading sensors, but it also means:

- A pin connected to **nothing** is "floating": it picks up electrical noise and randomly reads `HIGH` or `LOW`.
- So an input needs a defined state when the button is open: a **pull-down** resistor to GND or a **pull-up** to 5 V. 10 kΩ is a common value.

## INPUT_PULLUP
The microcontroller has built-in pull-up resistors (20–50 kΩ). Turn them on with:

```cpp
pinMode(2, INPUT_PULLUP);
```

Now wire the button between the pin and **GND**. Logic is inverted: released = `HIGH`, pressed = `LOW`. See [Input pull-up](ref:ex-input-pullup).

```note
A pull-up can dimly light an LED connected to an input pin. If an LED glows faintly, you probably forgot `pinMode(pin, OUTPUT)`.
```

## OUTPUT
An output pin is **low-impedance**: it can push (source) or pull (sink) current to drive LEDs and small parts.

| | UNO / Nano (5 V) | Most 3.3 V boards |
|---|---|---|
| Max per pin | 40 mA absolute max, about 20 mA recommended | often 7–15 mA |
| Max total for the chip | 200 mA | varies |

- An **LED** with a resistor is fine.
- **Motors, relays, solenoids and LED strips** draw too much: use a [transistor](ref:elec-transistor-motor), a MOSFET or a driver board.

```warning
Short-circuiting an output (a `HIGH` pin wired straight to GND, or a `LOW` pin to 5 V) can destroy that pin, or the whole chip. Always use a series resistor with LEDs.
```
