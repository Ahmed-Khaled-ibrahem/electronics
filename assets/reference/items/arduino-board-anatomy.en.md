---
folder: learn-start
title: How an Arduino board works
summary: Board parts, the program loop, circuits, signals, sensors and memory
tags: [arduino, beginner, hardware, signals, sensor, actuator]
order: 2
---
## Anatomy of a board
Arduino boards come in many shapes, but almost all of them share these parts:

![Key parts of an Arduino board](images/learn/start-board-anatomy.jpg)

1. **Microcontroller**: the brain. Your program is loaded into it; think of it as a tiny computer made to do a few things very well.
2. **USB port**: connects the board to your computer.
3. **USB-to-serial chip**: translates data from the computer for the microcontroller. This is what lets you program the board over USB.
4. **Digital pins**: read or write `LOW`/`HIGH` (0/1). Used for buttons, LEDs and switches.
5. **Analog pins**: read a voltage as a number from 0 to 1023 (10-bit).
6. **5V / 3.3V pins**: power for external parts.
7. **GND**: ground, the 0 V reference that completes every circuit.
8. **VIN**: input for an external power supply.

## How a program runs
A board runs one program. It starts as soon as the board gets power and then repeats a function called `loop()` forever. Inside the loop you might read a sensor, turn on a light or check a condition. Each pass takes microseconds, unless you tell the board to wait.

![The basic operation of an Arduino program](images/learn/start-program-basics.jpg)

## Circuit basics
A circuit is a closed path that current can flow through. The classic first circuit is an **LED**: a wire from a pin goes through a resistor (which limits the current) to the LED, and back to **GND**. When the pin is `HIGH`, current flows and the LED lights; when it is `LOW`, the LED is off.

![An LED circuit with an Arduino](images/learn/start-led-circuit.jpg)

Circuits are drawn as **schematics**, the blueprints of electronics. This is the same LED circuit:

![Schematic of the LED circuit](images/learn/start-led-schematic.jpg)

## Analog and digital signals
**Analog** signals can take any value in a range, usually 0–5 V or 0–3.3 V. `analogRead()` turns that range into 0–1023. Writing an "analog" value with PWM uses 0–255.

![An analog signal](images/learn/start-analog-signal.jpg)

**Digital** signals have only two states, `LOW` (0) and `HIGH` (1). Sent quickly one after another, bits form numbers and data: `101101` is 45. Protocols such as [UART](ref:uart), [I2C](ref:i2c) and [SPI](ref:spi) use this to move data between chips.

![A digital signal](images/learn/start-digital-signal.jpg)

## Sensors and actuators
A **sensor** measures something physical (temperature, light, a button press) and turns it into an electrical signal: an **input**. Many sensors come with a library, so reading one can be a single line:

```cpp
sensorValue = sensor.read();
```

An **actuator** changes something in the physical world (an LED, a motor, a relay): an **output**.

```cpp
digitalWrite(LED, HIGH);  // turn an LED on
digitalWrite(LED, LOW);   // turn it off
analogWrite(motor, 255);  // motor at full speed
analogWrite(motor, 25);   // motor at about 10 %
```

Most programs connect the two with a condition: read an input, decide, drive an output.

```cpp
int buttonState = digitalRead(buttonPin);
if (buttonState == HIGH) {
  digitalWrite(LED, HIGH);  // button pressed: LED on
} else {
  digitalWrite(LED, LOW);   // otherwise: LED off
}
```

## Memory
A typical board has two memories:
- **Flash** stores your program. It keeps its content when power is off, so the program starts again at power-up.
- **SRAM** stores variables while the program runs. It is cleared when power is off.

An Arduino UNO has 32 KB of flash and only 2 KB of SRAM, so large arrays and long strings fill it quickly.

## Wireless boards
Many newer boards have a radio: Wi-Fi and Bluetooth are the most common (see [Nano ESP32](ref:esp32-getting-started)). Wi-Fi connects to a router and the internet; Bluetooth talks to nearby devices such as your phone.
