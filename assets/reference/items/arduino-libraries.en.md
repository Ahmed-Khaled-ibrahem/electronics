---
folder: learn-start
title: Installing libraries
summary: Add ready-made code for sensors, displays and more
tags: [arduino, library, ide, beginner]
order: 5
---
A **library** is ready-made code that adds features to your sketches, usually to work with a specific piece of hardware (a sensor, a display, a motor driver) or to handle data. Some libraries come with the IDE; thousands more can be installed in a few clicks.

## Install a library in the Arduino IDE
1. Open **Sketch > Include Library > Manage Libraries…** (or the books icon in the sidebar).

![Opening the Library Manager](images/learn/lib-manager-1.jpg)

2. **Search** for the library you need, for example `DHT sensor`, and pick a version.

![Library search results](images/learn/lib-manager-2.jpg)

3. Click **Install** and wait. An **Installed** label appears next to it.

## Use it
Add the library's header at the top of your sketch, either by typing it or with **Sketch > Include Library**:

```cpp
#include <Servo.h>

Servo myServo;

void setup() {
  myServo.attach(9);
}

void loop() {
  myServo.write(90);
}
```

```tip
Almost every library installs examples too: look under **File > Examples > (library name)**. Starting from an example is the fastest way to learn a new library.
```

## In Arduino Cloud
In the online Cloud Editor, open the **Libraries** tab of a sketch, search, and press **Include**. Popular libraries are already available there without installing.
