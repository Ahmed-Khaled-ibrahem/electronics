---
folder: sensors
title: DHT22 (AM2302)
summary: Temperature and humidity sensor on a single data wire
tags: [sensor, temperature, humidity, dht]
order: 1
image: images/parts/dht22.jpg
---
## Specs
| Item | Value |
|---|---|
| Supply | 3.3–6 V |
| Temperature | −40 to 80 °C, ±0.5 °C |
| Humidity | 0–100 % RH, ±2–5 % |
| Sampling | at most once every 2 s |

## Wiring
```pins
VCC (1): 3.3 V or 5 V
DATA (2): Any digital pin (D2 here), with a 10 kΩ pull-up to VCC
NC (3): Not connected
GND (4): GND
```

```tip
3-pin breakout modules already include the pull-up resistor: just wire +, OUT and −.
```

## Code (Arduino)
Install **DHT sensor library** by Adafruit from the Library Manager.

```cpp
#include <DHT.h>

#define DHT_PIN 2
#define DHT_TYPE DHT22

DHT dht(DHT_PIN, DHT_TYPE);

void setup() {
  Serial.begin(9600);
  dht.begin();
}

void loop() {
  delay(2000); // the DHT22 needs 2 s between readings
  float h = dht.readHumidity();
  float t = dht.readTemperature(); // Celsius

  if (isnan(h) || isnan(t)) {
    Serial.println("Read failed, check the wiring");
    return;
  }
  Serial.print(t); Serial.print(" °C  ");
  Serial.print(h); Serial.println(" %");
}
```
