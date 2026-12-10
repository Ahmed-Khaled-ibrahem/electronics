---
folder: learn-start
title: Arduino quick reference
summary: The functions, types and operators you use every day
tags: [arduino, reference, cheat sheet, syntax, beginner]
order: 7
---
## Structure
| | |
|---|---|
| `setup()` | Runs once at start-up |
| `loop()` | Runs repeatedly after `setup()` |
| `delay(ms)` | Pauses the program (nothing else runs meanwhile) |
| `millis()` | Milliseconds since the board started, for timing without blocking |

```cpp
unsigned long previous = 0;

void loop() {
  if (millis() - previous >= 1000) {  // every second, without delay()
    previous = millis();
    // do something
  }
}
```

## Pins
| Function | What it does |
|---|---|
| `pinMode(pin, OUTPUT)` | Makes a pin an output (`INPUT`, `INPUT_PULLUP` for inputs) |
| `digitalWrite(pin, HIGH)` | Sets an output to `HIGH` or `LOW` |
| `digitalRead(pin)` | Returns `HIGH` or `LOW` |
| `analogRead(A0)` | Reads a voltage as 0–1023 |
| `analogWrite(pin, 0–255)` | PWM output on pins marked `~` |

## Serial
```cpp
void setup() {
  Serial.begin(9600);            // start serial at 9600 baud
}

void loop() {
  Serial.print("Value: ");       // print without a new line
  Serial.println(analogRead(A0)); // print with a new line
  if (Serial.available() > 0) {  // data received?
    char c = Serial.read();      // read one byte
  }
  delay(500);
}
```
Open **Tools > Serial Monitor** and pick the same baud rate to see the output.

## Data types
| Type | Holds | Example |
|---|---|---|
| `bool` | `true` / `false` | `bool on = true;` |
| `byte` | 0 to 255 | `byte level = 200;` |
| `int` | whole number (−32,768 to 32,767 on UNO) | `int count = 0;` |
| `long` | larger whole number | `long steps = 100000;` |
| `unsigned long` | 0 to about 4 billion; use for `millis()` | `unsigned long t = millis();` |
| `float` | decimal number | `float volts = 3.3;` |
| `char` | one character | `char letter = 'A';` |
| `String` | text | `String name = "Arduino";` |

## Functions
```cpp
int add(int a, int b) {   // return type, name, parameters
  return a + b;
}

int sum = add(2, 3);      // sum is 5
```

## Conditions and loops
```cpp
if (x > 10) {
  // ...
} else if (x > 5) {
  // ...
} else {
  // ...
}

for (int i = 0; i < 10; i++) {
  // runs 10 times
}

while (digitalRead(2) == HIGH) {
  // runs while the pin is HIGH
}
```

## Operators
| Arithmetic | Comparison | Logic | Compound |
|---|---|---|---|
| `+ - * /` | `==` equal | `&&` and | `x++` add 1 |
| `%` remainder | `!=` not equal | `\|\|` or | `x--` subtract 1 |
| `=` assign | `< > <= >=` | `!` not | `x += 5` |

```warning
`=` assigns and `==` compares. Writing `if (x = 5)` is a classic bug: it sets `x` to 5 and is always true.
```
