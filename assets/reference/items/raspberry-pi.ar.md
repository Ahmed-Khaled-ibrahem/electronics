---
title: أطراف Raspberry Pi الأربعون
summary: منفذ GPIO في Pi 2/3/4/5 وZero بأرقام BCM والأرقام الفعلية
---
الأرقام الفعلية داخل الدوائر: الأطراف الفردية في العمود الأيسر والزوجية في الأيمن، والطرف 1 هو الأقرب إلى الزاوية. البرمجة تستخدم عادةً **أرقام BCM ‏(GPIO)**.

![مخطط أطراف Raspberry Pi](images/pinout/raspberry-pi.png)

اضغط على المخطط لتكبيره.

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
