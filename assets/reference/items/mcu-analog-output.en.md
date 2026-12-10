---
folder: learn-analog
title: Analog output (PWM)
summary: How analogWrite() fakes an analog voltage with fast pulses
tags: [pwm, analogWrite, duty cycle, led, motor]
order: 2
---
Most Arduino boards can't output a real in-between voltage. Instead they use **PWM** (pulse-width modulation): the pin switches between 0 V and 5 V very fast, and the **share of time it is on** sets the average.

![PWM duty cycles](images/learn/mcu-pwm.jpg)

That share is the **duty cycle**:

| `analogWrite(pin, …)` | Duty cycle | Average (5 V board) |
|---|---|---|
| `0` | 0 % (always off) | 0 V |
| `64` | 25 % | 1.25 V |
| `127` | 50 % | 2.5 V |
| `191` | 75 % | 3.75 V |
| `255` | 100 % (always on) | 5 V |

The pulses are so fast (about 490 Hz, or 980 Hz on UNO pins 5 and 6) that an LED looks dimmer and a motor runs slower, rather than flickering.

## Which pins?
Only pins marked with **`~`**. On the UNO: **3, 5, 6, 9, 10, 11**. Most newer boards support PWM on nearly every digital pin.

```cpp
analogWrite(9, 127);   // LED on pin 9 at about half brightness
```

You don't need `pinMode()` before `analogWrite()`.

```note
PWM is not a true analog voltage: a multimeter shows the average, but the pin is really switching. For audio or precise voltages, boards with a **DAC** (like the MKR family, pin A0) can output real analog voltages.
```

## Try it
- [Fade an LED](ref:ex-fade)
- [Control LED brightness with a knob](ref:ex-analog-in-out)
- [Control a motor's speed](ref:elec-transistor-motor)
