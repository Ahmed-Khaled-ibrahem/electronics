---
folder: components
title: Relay
summary: Electrically isolated switch for mains or high-power loads
tags: [electromechanical, relay, switch, isolation]
order: 7
---
![Relay symbol](images/relay.svg)

## What it is
An electromagnet (the coil) pulls a mechanical contact. The low-voltage control side is **isolated** from the load side, so a 5 V signal can switch 230 V AC.

## Pins
```pins
Coil + / Coil −: Electromagnet (5 V or 12 V types)
COM: Common contact
NO: Normally open, connected to COM when energized
NC: Normally closed, connected to COM at rest
```

## Driving it
A coil needs 70–90 mA, more than a GPIO pin can supply. Use a transistor (or a ULN2003) and a **flyback diode** across the coil, or buy a ready-made relay module that includes both.

```warning
Mains voltage can kill. Use enclosed modules rated for the load, keep high-voltage wiring separated, and never work on a live circuit.
```

```cpp
const int relayPin = 7; // module IN pin

void setup() { pinMode(relayPin, OUTPUT); }

void loop() {
  digitalWrite(relayPin, HIGH); // many modules are active LOW: check yours
  delay(2000);
  digitalWrite(relayPin, LOW);
  delay(2000);
}
```
