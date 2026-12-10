---
folder: learn-analog
title: Analog input pins
summary: How the ADC turns a voltage into a number
tags: [analog, adc, analogRead, resolution, pins]
order: 1
---
Analog pins (marked **A0, A1, …**) can measure a **voltage**, not just on/off. Inside the microcontroller an **ADC** (analog-to-digital converter) turns that voltage into a number.

## Resolution
On the UNO and Nano the ADC is **10-bit**: 0 V reads as `0` and 5 V as `1023`, so each step is about 4.9 mV.

| Board | Bits | Range | Reference |
|---|---|---|---|
| UNO, Nano, Mega | 10 | 0–1023 | 5 V |
| Nano 33 IoT/BLE, MKR | 10 by default, up to 12 | 0–1023 / 0–4095 | 3.3 V |
| Nano ESP32 | 12 | 0–4095 | 3.3 V |

On boards that support it, `analogReadResolution(12)` switches to 12-bit readings.

```cpp
int raw = analogRead(A0);
float volts = raw * (5.0 / 1023.0);
```

## Good to know
- Reading takes about 100 µs on an UNO, so up to roughly 10,000 readings per second.
- Analog pins can also be used as **digital** pins: `pinMode(A0, OUTPUT); digitalWrite(A0, HIGH);`
- Right after switching between analog pins the first reading can be slightly off; read twice and ignore the first if you need precision.
- `analogReference()` changes the top of the range (for example to an internal 1.1 V on the UNO), which gives finer steps for small voltages.

```warning
Never put more than the board's voltage (5 V or 3.3 V) on an analog pin. For higher voltages, use a voltage divider. The calculator section of this app has one.
```

## Next
- [Read a potentiometer](ref:ex-analog-read-serial)
- [Calibrate a sensor](ref:ex-calibration)
- [Smooth noisy readings](ref:ex-smoothing)
