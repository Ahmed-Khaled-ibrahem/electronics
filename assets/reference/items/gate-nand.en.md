---
folder: logic
title: NAND gate
summary: Y = ¬(A · B)
tags: [logic, gate, nand, 74hc00]
order: 4
---
![NAND gate](images/gate-nand.svg)

AND followed by NOT. **Universal**: any logic can be built from NAND gates alone.

## Expression
`Y = ¬(A · B)`

## Truth table
```truth
A B | Y
0 0 | 1
0 1 | 1
1 0 | 1
1 1 | 0
```

## Chip
The **74HC00** contains four NAND gates (14-pin DIP, VCC on pin 14, GND on pin 7).
