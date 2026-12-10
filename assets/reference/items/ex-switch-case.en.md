---
folder: learn-programming
title: switch / case
summary: Choose between many options based on one value
tags: [programming, switch, case, map, light sensor]
order: 6
---
When one variable can have several values and each needs different code, `switch` is cleaner than a long `if … else if` chain.

```cpp
switch (value) {
  case 0:
    // value is 0
    break;
  case 1:
    // value is 1
    break;
  default:
    // anything else
    break;
}
```

## Example: how bright is it?
A light sensor's reading is mapped into four ranges, and each prints a word.

### Circuit
Photoresistor from **5V** to **A0**, 10 kΩ resistor from **A0** to **GND**.

![Circuit](images/learn/ex-switch-case-circuit.jpg)
![Schematic](images/learn/ex-switch-case-schematic.jpg)

### Code
```cpp
const int sensorMin = 0;     // darkest reading (measure yours)
const int sensorMax = 600;   // brightest reading

void setup() {
  Serial.begin(9600);
}

void loop() {
  int sensorReading = analogRead(A0);
  int range = map(sensorReading, sensorMin, sensorMax, 0, 3);

  switch (range) {
    case 0: Serial.println("dark");   break;
    case 1: Serial.println("dim");    break;
    case 2: Serial.println("medium"); break;
    case 3: Serial.println("bright"); break;
  }
  delay(1);
}
```

## How it works
`map()` scales the 0–600 reading to 0–3. `switch` jumps to the matching `case`.

```warning
Don't forget `break`. Without it, execution "falls through" into the next case and runs that code too.
```

`switch` works with whole numbers and characters (`case 'a':`), which makes it ideal for menu commands received over serial.
