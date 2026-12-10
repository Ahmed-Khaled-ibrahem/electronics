---
folder: modules
title: Relay module (1, 2, 4 and 8 channels)
summary: Ready board that lets a microcontroller switch lamps, pumps and mains loads safely
tags: [module, relay, switch, optocoupler, mains, active-low]
order: 2
image: images/parts/relay-module.jpg
---
## What it is
A relay module puts a [relay](ref:relay) together with everything it needs: a transistor driver, a flyback diode, an LED and often an **optocoupler**. One pin from your board switches it on or off.

## Specs (common blue SRD-05VDC-SL-C modules)
| Item | Value |
|---|---|
| Coil supply | 5 V (12 V and 24 V versions exist) |
| Coil current | about 70 mA per relay |
| Contacts | 10 A at 250 V AC, 10 A at 30 V DC |
| Trigger | Usually **active LOW**: IN = LOW turns the relay on |
| Channels | 1, 2, 4, 8 (one IN pin each) |

## Pins
```pins
VCC: 5 V
GND: GND
IN1…IN8: Board digital pins, one per relay
COM: Common contact of the load side
NO: Normally open: connected to COM when the relay is on
NC: Normally closed: connected to COM when the relay is off
```

Wire the load through **COM and NO** so it is off when the board resets or loses power.

## Code (Arduino)
```cpp
const int RELAY_PIN = 7;
// Most modules are active LOW. Swap these if yours is active HIGH.
const int RELAY_ON = LOW;
const int RELAY_OFF = HIGH;

void setup() {
  digitalWrite(RELAY_PIN, RELAY_OFF); // set the level before enabling output,
  pinMode(RELAY_PIN, OUTPUT);         // so the relay doesn't click at boot
}

void loop() {
  digitalWrite(RELAY_PIN, RELAY_ON);
  delay(2000);
  digitalWrite(RELAY_PIN, RELAY_OFF);
  delay(2000);
}
```

## Full isolation (JD-VCC jumper)
Multi-channel modules have a **JD-VCC / VCC jumper**. With it removed, power the relay coils from a separate 5 V supply on JD-VCC and GND, and connect only VCC and the IN pins to your board. The optocouplers then fully separate the board from the relay side.

```note
With an ESP32 (3.3 V) many active-LOW modules still work when VCC is 5 V, but some don't switch off fully. Use a module rated for 3.3 V logic if unsure.
```

```warning
Mains voltage (110–230 V) can kill. Keep mains wiring inside a closed box, never touch the board while it's plugged in, use wire rated for the current, and ask someone qualified if you are not sure. For mains loads, prefer a ready certified smart switch.
```
