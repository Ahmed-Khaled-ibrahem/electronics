---
folder: logic
title: NOR gate
summary: Y = ¬(A + B)
tags: [logic, gate, nor, 74hc02]
order: 5
---
![NOR gate](images/gate-nor.svg)

OR followed by NOT. Also universal.

## Expression
`Y = ¬(A + B)`

## Truth table
```truth
A B | Y
0 0 | 1
0 1 | 0
1 0 | 0
1 1 | 0
```

## Chip
The **74HC02** contains four NOR gates (14-pin DIP, VCC on pin 14, GND on pin 7).
