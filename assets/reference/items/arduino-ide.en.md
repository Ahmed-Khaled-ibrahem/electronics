---
folder: learn-start
title: Arduino IDE and your first upload
summary: Install the IDE, pick the board and port, and upload Blink
tags: [arduino, ide, upload, beginner, software]
order: 3
---
The **Arduino IDE** (Integrated Development Environment) is the free program you use to write code and upload it to the board. It works offline and supports every Arduino board. Programs written in it are called **sketches** and are saved as `.ino` files.

## 1. Install
Download **Arduino IDE 2** for Windows, macOS or Linux from arduino.cc/en/software and install it. Then connect your board with a USB cable and open the IDE.

## 2. Know the window

![Arduino IDE 2](images/learn/ide-v2.jpg)

1. **Toolbar**: Verify (✓), Upload (→), the board and port selector, and the Serial Monitor.
2. **Sidebar**: sketchbook, Boards Manager, Library Manager, debugger and search.
3. **Editor**: where you write code.
4. **Console controls** and the **output console**: messages, progress and full error text.

The bottom-right corner shows the selected board and port.

## 3. Select the board and port
Choose your board from the drop-down in the toolbar. If it is missing, install its package from the **Boards Manager** in the sidebar.

![Selecting a board and port](images/learn/ide-select-board.jpg)

## 4. Open an example
Go to **File > Examples > 01.Basics > Blink**.

![Opening the Blink example](images/learn/ide-open-example.jpg)

## 5. Upload
Click the **Upload** arrow. It takes a few seconds; don't unplug the board meanwhile. When the console says **Done uploading**, the small LED marked **L** starts blinking.

![The on-board LED blinking](images/learn/ide-blinking.gif)

```tip
Change both `delay(1000)` lines to `delay(100)` and upload again: the LED blinks much faster. You just changed a program!
```

If the upload fails, see [Troubleshooting uploads](ref:arduino-troubleshooting).
