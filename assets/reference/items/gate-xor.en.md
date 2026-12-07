---
folder: logic
title: XOR gate
summary: Y = A ⊕ B
tags: [logic, gate, xor, 74hc86]
order: 6
---
![XOR gate](images/gate-xor.svg)

Output is 1 when the inputs are **different**: used in adders and parity checks.

## Expression
`Y = A ⊕ B`

## Truth table
```truth
A B | Y
0 0 | 0
0 1 | 1
1 0 | 1
1 1 | 0
```

## Chip
The **74HC86** contains four XOR gates (14-pin DIP, VCC on pin 14, GND on pin 7).
