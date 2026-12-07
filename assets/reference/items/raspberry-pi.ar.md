---
title: أطراف Raspberry Pi الأربعون
summary: منفذ GPIO في Pi 2/3/4/5 وZero بأرقام BCM والأرقام الفعلية
---
الأرقام الفعلية بين قوسين: الأطراف الفردية في العمود الأيسر والزوجية في الأيمن، والطرف 1 هو الأقرب إلى الزاوية. البرمجة تستخدم عادةً **أرقام BCM ‏(GPIO)**.

```pinout
name: RASPBERRY PI
package: board
left:
  - "3V3 (1) | power"
  - "GPIO2 SDA (3) | comm"
  - "GPIO3 SCL (5) | comm"
  - "GPIO4 (7) | gpio"
  - "GND (9) | ground"
  - "GPIO17 (11) | gpio"
  - "GPIO27 (13) | gpio"
  - "GPIO22 (15) | gpio"
  - "3V3 (17) | power"
  - "GPIO10 MOSI (19) | comm"
  - "GPIO9 MISO (21) | comm"
  - "GPIO11 SCLK (23) | comm"
  - "GND (25) | ground"
  - "ID_SD (27) | nc"
  - "GPIO5 (29) | gpio"
  - "GPIO6 (31) | gpio"
  - "GPIO13 PWM1 (33) | pwm"
  - "GPIO19 (35) | gpio"
  - "GPIO26 (37) | gpio"
  - "GND (39) | ground"
right:
  - "5V (2) | power"
  - "5V (4) | power"
  - "GND (6) | ground"
  - "GPIO14 TXD (8) | comm"
  - "GPIO15 RXD (10) | comm"
  - "GPIO18 PWM0 (12) | pwm"
  - "GND (14) | ground"
  - "GPIO23 (16) | gpio"
  - "GPIO24 (18) | gpio"
  - "GND (20) | ground"
  - "GPIO25 (22) | gpio"
  - "GPIO8 CE0 (24) | comm"
  - "GPIO7 CE1 (26) | comm"
  - "ID_SC (28) | nc"
  - "GND (30) | ground"
  - "GPIO12 PWM0 (32) | pwm"
  - "GND (34) | ground"
  - "GPIO16 (36) | gpio"
  - "GPIO20 (38) | gpio"
  - "GPIO21 (40) | gpio"
```

```warning
أطراف GPIO تعمل على **3.3 فولت ولا تتحمل 5 فولت**، ووصل 5 فولت بها قد يتلف اللوحة نهائيًا. اجعل تيار كل طرف صغيرًا (حوالي 16 مللي أمبير كحد أقصى).
```

```note
الطرفان 27 و28 ‏(ID_SD/ID_SC) محجوزان لذاكرة تعريف لوحات HAT. فعّل I2C وSPI والمنفذ التسلسلي من `sudo raspi-config` ← *Interface Options*.
```

```python
# وميض ليد على GPIO17 (الطرف الفعلي 11)
from gpiozero import LED
from time import sleep

led = LED(17)
while True:
    led.toggle()
    sleep(0.5)
```
