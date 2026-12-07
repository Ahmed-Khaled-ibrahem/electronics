---
folder: logic
title: OR gate
summary: Y = A + B
tags: [logic, gate, or, 74hc32]
order: 2
---
![OR gate](images/gate-or.svg)

Output is 1 when **any** input is 1.

## Expression
`Y = A + B`

## Truth table
```truth
A B | Y
0 0 | 0
0 1 | 1
1 0 | 1
1 1 | 1
```

## Chip
The **74HC32** contains four OR gates (14-pin DIP, VCC on pin 14, GND on pin 7).
