---
folder: modules
title: Servo motors (SG90, MG90S, MG996R)
summary: Motors that turn to an exact angle from 0 to 180°, set by a pulse width
tags: [module, servo, motor, sg90, mg996r, pwm, robot]
order: 4
image: images/parts/servo.jpg
---
## How it works
A servo has a motor, gears and a position sensor inside. You send a pulse every 20 ms (50 Hz); its **width sets the angle**: about **1 ms = 0°**, **1.5 ms = 90°**, **2 ms = 180°** (many servos use 0.5–2.5 ms for the full range).

## Common models
| Model | Gears | Torque | Stall current | Weight |
|---|---|---|---|---|
| **SG90** | Plastic | 1.8 kg·cm | ~650 mA | 9 g |
| **MG90S** | Metal | 2.2 kg·cm | ~700 mA | 13 g |
| **MG996R** | Metal | 9–11 kg·cm | ~2.5 A | 55 g |

All run on **4.8–6 V**.

## Wiring
```pins
Brown / black: GND
Red: 5 V (see the power note)
Orange / yellow / white: Signal: any PWM-capable pin (D9 here)
```

```warning
Servos draw large current spikes. One SG90 can run from the board's 5 V pin for tests; for more servos or an MG996R, use a **separate 5–6 V supply** (2 A or more) and connect its GND to the board's GND. Without that, the board resets or behaves strangely. A 470 µF capacitor across the servo supply helps.
```

## Code (Arduino)
The **Servo** library comes with the Arduino IDE.

```cpp
#include <Servo.h>

Servo servo;

void setup() {
  servo.attach(9);
}

void loop() {
  for (int angle = 0; angle <= 180; angle++) {
    servo.write(angle);
    delay(15); // give it time to move
  }
  for (int angle = 180; angle >= 0; angle--) {
    servo.write(angle);
    delay(15);
  }
}
```

```note
On ESP32 install **ESP32Servo** and use `#include <ESP32Servo.h>`: the rest of the code is the same.
```

```tip
- If the servo buzzes at the ends, it is hitting its stop: limit the range, for example 10–170°.
- **Continuous rotation** servos (360°) don't hold an angle: `write(90)` stops them, lower values spin one way and higher values the other.
- Step-by-step lesson: [Servo motor](ref:elec-servo).
```
