---
folder: learn-start
title: Troubleshooting uploads
summary: Fix the most common "upload failed" problems
tags: [arduino, upload, error, port, driver, beginner]
order: 6
---
Uploading involves the board, the cable, drivers and the IDE settings. If any of them is wrong, the upload fails. Check these in order.

## 1. Board and port
- Make sure the board selected in the IDE matches your hardware (an UNO must be set to **Arduino UNO**).
- Check the **port**. If it isn't listed, restart the IDE with the board plugged in.
  - **macOS**: something like `/dev/cu.usbmodem…` or `/dev/cu.usbserial-…`
  - **Linux**: `/dev/ttyACM0` or `/dev/ttyUSB0`
  - **Windows**: a `COM` port; check **Device Manager > Ports** to see which one.

```tip
Unplug the board and open the port list, then plug it in and open the list again. The entry that appeared is your board.
```

## 2. Cable and drivers
- Some USB cables only carry power. If no port appears at all, try another cable.
- Boards with a CH340 or CP210x USB chip (many clones) need that chip's driver on Windows and older macOS versions.
- On **Linux**, give your user access to serial ports, then log out and back in:

```bash
sudo usermod -a -G dialout $USER
```

## 3. Read the error
Turn on **File > Preferences > Show verbose output during upload**, upload again, and read the last red lines in the console. Copy the error and search for it in the Arduino Help Center (support.arduino.cc) or the forum.

## Common messages
| Message | Usually means |
|---|---|
| `Port not found` / `No such file` | Wrong port, or the board is unplugged |
| `programmer is not responding` / `not in sync` | Wrong board selected, or something is connected to pins 0/1 (RX/TX) |
| `Access is denied` / `Permission denied` | Another program (e.g. a Serial Monitor) is using the port |
| `was not declared in this scope` | A typo or a missing `#include` in your code |

## Asking for help
Include your operating system, board, what you were doing before it stopped working, and the verbose error output (pasted as code).
