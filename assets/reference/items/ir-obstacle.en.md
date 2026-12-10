---
folder: sensors
title: IR obstacle avoidance sensor
summary: Infrared LED + receiver that says "something is in front" at 2–30 cm
tags: [sensor, infrared, obstacle, robot, fc-51, digital]
order: 8
image: images/parts/ir-obstacle.jpg
---
## How it works
An infrared LED shines forward. If an object is close, the light bounces back into the receiver, and the on-board comparator (LM393) pulls **OUT LOW**. The green "obstacle" LED on the board lights at the same time.

## Specs
| Item | Value |
|---|---|
| Supply | 3.3–5 V |
| Output | Digital: **LOW = obstacle**, HIGH = clear |
| Range | about 2–30 cm, set with the pot |
| Angle | about 35° |

## Wiring
```pins
VCC: 3.3 V or 5 V
GND: GND
OUT: Any digital pin (D2 here)
```

## Code (Arduino)
```cpp
const int IR_PIN = 2;

void setup() {
  pinMode(IR_PIN, INPUT);
  Serial.begin(9600);
}

void loop() {
  if (digitalRead(IR_PIN) == LOW) {
    Serial.println("Obstacle!");
  } else {
    Serial.println("Clear");
  }
  delay(200);
}
```

## Limits
- **Black and dark surfaces** absorb infrared: they are seen late or not at all.
- **Sunlight** contains infrared and can blind the sensor outdoors.
- It only says yes/no. For a distance in cm use the [HC-SR04](ref:hc-sr04).

```tip
For line-following robots use the TCRT5000 version, which points down at the floor and tells black tape from a white surface.
```
