---
folder: learn-electronics
title: Motor control with a transistor
summary: Drive a DC motor that needs more current than a pin can give
tags: [transistor, motor, pwm, diode, tip120, driver]
order: 7
---
A pin can safely give about 20 mA. A small DC motor needs hundreds. A **transistor** works as a switch: a tiny current from the pin controls a large current from a separate supply. With PWM you also control the **speed**.

## About transistors
A bipolar transistor (BJT) has three pins: **base**, **collector** and **emitter**. A small current into the base lets a large current flow from collector to emitter. This example uses a **TIP120**, a Darlington NPN transistor that handles a few amps.

## About motors
- A motor draws the most current when it starts or is blocked (the **stall current**).
- When it stops, the spinning motor acts as a generator and produces a voltage spike. A **diode** across the motor (the flyback diode) absorbs it and protects the transistor.

## You need
- DC motor and a 9 V battery (or a supply that suits your motor)
- TIP120 transistor, 1N4001 diode
- Pushbutton and 10 kΩ resistor

## Circuit
- Button: **5V** → button → **pin 2**, and 10 kΩ from **pin 2** to **GND**.
- **Pin 9** → TIP120 **base** (left pin with the metal tab facing away; a 1 kΩ resistor in between is good practice).
- TIP120 **emitter** (right) → **GND**.
- TIP120 **collector** (middle) → one motor lead; other motor lead → **9V +**.
- Diode across the motor, **striped side to 9V +**.
- Battery **−** to Arduino **GND** (common ground).

![Transistor motor circuit](images/learn/elec-motor-circuit.jpg)
![Transistor motor schematic](images/learn/elec-motor-schematic.jpg)

## Code
While the button is pressed, the motor ramps up to full speed and back down.

```cpp
int pushButton = 2;
int motorControl = 9;

void setup() {
  pinMode(pushButton, INPUT);
  pinMode(motorControl, OUTPUT);
}

void loop() {
  if (digitalRead(pushButton) == HIGH) {
    for (int x = 0; x <= 255; x++) {     // speed up
      analogWrite(motorControl, x);
      delay(50);
    }
    for (int x = 255; x >= 0; x--) {     // slow down
      analogWrite(motorControl, x);
      delay(50);
    }
  }
  delay(1);
}
```

```tip
A logic-level N-channel MOSFET (e.g. IRLZ44N) runs cooler than a TIP120 and works the same way. To reverse direction too, use an H-bridge driver such as the L298N or TB6612.
```
