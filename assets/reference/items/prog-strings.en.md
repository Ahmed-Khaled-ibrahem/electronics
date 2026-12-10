---
folder: learn-programming
title: Working with text (String)
summary: Join, compare, search and convert text
tags: [programming, string, text, serial]
order: 8
---
The `String` object stores text and has handy functions for working with it, which is useful when sending messages over Serial or reading commands.

## Create and join
```cpp
String greeting = "Hello";
String name = "Arduino";
String message = greeting + ", " + name + "!";  // "Hello, Arduino!"

int sensor = analogRead(A0);
String line = "A0 = " + String(sensor);          // numbers become text
message += " Bye.";                              // append
```

## Length, case and trimming
```cpp
String s = "  Hello World  ";
s.length();        // 15
s.trim();          // "Hello World" (removes spaces at both ends)
s.toUpperCase();   // "HELLO WORLD"
s.toLowerCase();   // "hello world"
```

## Compare and search
```cpp
String cmd = "led on";
cmd == "led on";          // true
cmd.equalsIgnoreCase("LED ON");  // true
cmd.startsWith("led");    // true
cmd.endsWith("off");      // false
cmd.indexOf("on");        // 4 (position), -1 if not found
cmd.substring(4);         // "on"
cmd.charAt(0);            // 'l'
cmd.replace("on", "off"); // cmd is now "led off"
```

## Convert text to a number
```cpp
String input = "123";
int value = input.toInt();       // 123
float f = String("3.14").toFloat();
```

## Example: commands from the Serial Monitor
Type `on` or `off` in the Serial Monitor (line ending: **Newline**):

```cpp
void setup() {
  Serial.begin(9600);
  pinMode(LED_BUILTIN, OUTPUT);
}

void loop() {
  if (Serial.available()) {
    String cmd = Serial.readStringUntil('\n');
    cmd.trim();
    if (cmd == "on") {
      digitalWrite(LED_BUILTIN, HIGH);
    } else if (cmd == "off") {
      digitalWrite(LED_BUILTIN, LOW);
    } else {
      Serial.println("Unknown: " + cmd);
    }
  }
}
```

```tip
This works with this app's BLE, Bluetooth and MQTT terminals too: they send text the same way.
```

```note
On boards with little memory (UNO: 2 KB), building many long Strings in `loop()` can fragment memory. For simple messages, `Serial.print()` the parts one after another instead.
```
