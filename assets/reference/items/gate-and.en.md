---
folder: logic
title: AND gate
summary: Y = A · B
tags: [logic, gate, and, 74hc08]
order: 1
---
![AND gate](images/gate-and.svg)

Output is 1 only when **all** inputs are 1.

## Expression
`Y = A · B`

## Truth table
```truth
A B | Y
0 0 | 0
0 1 | 0
1 0 | 0
1 1 | 1
```

## Chip
The **74HC08** contains four AND gates (14-pin DIP, VCC on pin 14, GND on pin 7).
