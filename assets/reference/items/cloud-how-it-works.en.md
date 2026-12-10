---
folder: learn-cloud
title: How Arduino Cloud works
summary: Devices, Things, variables and dashboards, and how data flows
tags: [cloud, iot, thing, variable, dashboard, concepts]
order: 2
---
Every Arduino Cloud project is made of a few building blocks.

| Concept | What it is |
|---|---|
| **Device** | Your board, registered in the Cloud with a unique **Device ID** |
| **Thing** | One project: a container that holds your variables and links to a device |
| **Cloud variable** | One value (a temperature, an on/off state) kept in sync between board and Cloud |
| **Sketch** | The program on the board, generated from your Thing's variables |
| **Dashboard** | A page of widgets |
| **Widget** | One control or display (switch, slider, gauge, chart) linked to a variable |

A Thing holds the variables of one project:

![A Thing and its variables](images/learn/cloud-thing-variables.jpg)

A widget is linked to one of those variables:

![A dashboard switch linked to a variable](images/learn/cloud-dashboard-switch.jpg)

## How data flows
When a cloud variable changes on either side, the platform copies the new value to the other side and to every open dashboard.

- **Read-only** variables are written by the board (sensor readings) and shown on dashboards.
- **Read & write** variables can also be changed from a dashboard (a switch or a slider), and the board reacts.
- The **update policy** says when the board sends a value: **on change**, or **every N seconds**.

## What the board does
1. **Starts**: `initProperties()` registers the variables, then `ArduinoCloud.begin()` starts the connection.
2. **Connects**: joins Wi-Fi and opens a secure link to the Cloud.
3. **Syncs**: board and Cloud agree on the latest value of each variable.
4. **Runs**: `ArduinoCloud.update()` in `loop()` sends and receives changes.
5. **Reconnects** automatically if the network drops.

```warning
Avoid long `delay()` calls in a Cloud sketch: while the board waits, `ArduinoCloud.update()` can't run and the connection may drop. Use `millis()` timing instead (see [Blink without delay](ref:ex-blink-without-delay)).
```
