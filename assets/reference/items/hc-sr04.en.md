---
folder: sensors
title: HC-SR04 ultrasonic
summary: Measures distance from 2 to 400 cm with sound echoes
tags: [sensor, distance, ultrasonic]
order: 2
image: images/parts/hc-sr04.jpg
---
## How it works
A 10 µs pulse on **TRIG** sends a 40 kHz burst. **ECHO** then stays HIGH for as long as the sound takes to travel out and back:

**distance (cm) = echo time (µs) × 0.0343 / 2**

## Wiring
```pins
VCC: 5 V
TRIG: Digital output (D9 here)
ECHO: Digital input (D10 here)
GND: GND
```

```warning
ECHO outputs **5 V**. On 3.3 V boards (ESP32, ESP8266, Raspberry Pi), use a voltage divider, for example 1 kΩ in series and 2 kΩ to GND, or use the 3.3 V-compatible HC-SR04P.
```

## Code (Arduino)
```cpp
const int trigPin = 9;
const int echoPin = 10;

void setup() {
  Serial.begin(9600);
  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);
}

void loop() {
  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);
  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigPin, LOW);

  long duration = pulseIn(echoPin, HIGH, 30000); // 30 ms timeout (~5 m)
  if (duration == 0) {
    Serial.println("Out of range");
  } else {
    float cm = duration * 0.0343 / 2;
    Serial.print(cm); Serial.println(" cm");
  }
  delay(100);
}
```

```tip
Soft or angled surfaces absorb or deflect the sound. For best results, aim at flat, hard objects within the sensor's 15° cone.
```
