---
folder: logic
title: XNOR gate
summary: Y = ¬(A ⊕ B)
tags: [logic, gate, xnor, 74hc7266]
order: 7
---
![XNOR gate](images/gate-xnor.svg)

Output is 1 when the inputs are **equal**: an equality comparator.

## Expression
`Y = ¬(A ⊕ B)`

## Truth table
```truth
A B | Y
0 0 | 1
0 1 | 0
1 0 | 0
1 1 | 1
```

## Chip
The **74HC7266** contains four XNOR gates (14-pin DIP, VCC on pin 14, GND on pin 7).
