---
folder: learn-electronics
title: Servo motors
summary: Position a servo with the Servo library, and power it properly
tags: [servo, motor, library, pwm, power, potentiometer]
order: 6
---
A hobby **servo** is a motor with built-in gears and a position sensor. You tell it an **angle** (0–180°) and it moves there and holds that position. The `Servo` library comes with the IDE.

## Wiring
Servos have three wires:
| Wire color | Connect to |
|---|---|
| Brown / black | GND |
| Red | +5 V (external supply, see below) |
| Orange / yellow / white | Signal → a digital pin |

## Powering
A small servo (SG90) idles at a few mA but draws hundreds of mA when moving, and up to about 800 mA when blocked. That is more than a board's 5 V pin should supply.

- Use an **external 5 V supply** (for example a 5 V 1 A adapter) for the servo's red wire.
- **Connect the supply's GND to the Arduino's GND**: the signal needs a common ground.
- A 100–470 µF capacitor across the servo's power wires helps with voltage dips.

## Example 1: Sweep
![Sweep circuit](images/learn/elec-servo-sweep.jpg)

```cpp
#include <Servo.h>

Servo myservo;

void setup() {
  myservo.attach(9);         // signal on pin 9
}

void loop() {
  for (int pos = 0; pos <= 180; pos++) {
    myservo.write(pos);      // go to 'pos' degrees
    delay(15);               // give it time to get there
  }
  for (int pos = 180; pos >= 0; pos--) {
    myservo.write(pos);
    delay(15);
  }
}
```

## Example 2: Knob
A potentiometer on **A0** sets the angle.

![Knob circuit](images/learn/elec-servo-knob.jpg)

```cpp
#include <Servo.h>

Servo myservo;

void setup() {
  myservo.attach(9);
}

void loop() {
  int val = analogRead(A0);
  val = map(val, 0, 1023, 0, 180);
  myservo.write(val);
  delay(15);
}
```

```note
"Continuous rotation" servos spin instead of holding an angle: `write(90)` stops, values toward 0 or 180 set the speed in each direction.
```
