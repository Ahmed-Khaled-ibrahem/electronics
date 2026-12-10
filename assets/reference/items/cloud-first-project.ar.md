---
title: أول مشروع سحابي
summary: تحكّم في LED من لوحة معلومات ومن هاتفك خطوة بخطوة
---
في هذا المشروع تتحكم في الـ LED الموجود على لوحتك من لوحة معلومات على الويب ومن هاتفك.

## تحتاج إلى
- لوحة فيها Wi-Fi، مثل **UNO R4 WiFi** أو **Nano ESP32** أو Nano 33 IoT أو MKR WiFi 1010 (لوحات ESP32/ESP8266 من شركات أخرى تعمل أيضًا، بإعداد يدوي ومفتاح سري)
- كابل USB **لنقل البيانات**
- شبكة Wi-Fi بتردد **2.4 جيجاهرتز** (تردد 5 جيجاهرتز غير مدعوم)
- حاسوب مثبّت عليه **Arduino Cloud Agent** (تطلب منك السحابة تثبيته في المرة الأولى)

## 1. أنشئ حسابًا
سجّل في arduino.cc وافتح **app.arduino.cc**. الخطة المجانية تكفي.

## 2. أضف جهازك
وصّل اللوحة عبر USB، وافتح **Devices** واضغط **+ Device**. اختر **Arduino boards** فيتعرّف المعالج على لوحتك ويسجّلها.

![نافذة إعداد الجهاز](images/learn/cloud-device-setup.jpg)

أدخل اسم شبكة Wi-Fi وكلمة مرورها عند الطلب. (في Nano ESP32 تدخلهما لاحقًا في قسم **Network** الخاص بالجهاز.)

## 3. أنشئ Thing ومتغيرًا
افتح **Things** واضغط **+ Thing**، واربطه بجهازك من لوحة **Device**.

![إنشاء Thing](images/learn/cloud-thing-create.jpg)

اضغط **+ Variable** واختر **Boolean** وسمّه `led` واضبطه على **Read & Write**.

![اختيار نوع المتغير](images/learn/cloud-variable-type.jpg)

## 4. اكتب البرنامج وارفعه
تولّد السحابة برنامجًا يعرف المتغير `led` مسبقًا. افتح تبويب **Sketch** وأضف سطرين (معلَّمين أدناه بـ `add this`):

![البرنامج المولَّد](images/learn/cloud-sketch-editor.jpg)

```cpp
#include "thingProperties.h"

void setup() {
  Serial.begin(9600);
  delay(1500);
  initProperties();
  ArduinoCloud.begin(ArduinoIoTPreferredConnection);
  pinMode(LED_BUILTIN, OUTPUT);       // add this
}

void loop() {
  ArduinoCloud.update();
}

// runs automatically when 'led' changes in the Cloud
void onLedChange() {
  digitalWrite(LED_BUILTIN, led);     // add this
}
```

اضغط **Upload** ثم افتح **Serial Monitor** لمتابعة الاتصال. بعد دقيقة تقريبًا يظهر الجهاز **Online**.

## 5. ابنِ لوحة معلومات
افتح **Dashboards** وأنشئ واحدة، واضغط **Add > Switch** ثم **Link Variable** واختر `led`.

![ربط المفتاح بالمتغير](images/learn/cloud-widget-link.jpg)

بدّل المفتاح: سيتبعه الـ LED على لوحتك.

## 6. على هاتفك
ثبّت تطبيق **Arduino IoT Remote**، وسجّل الدخول بالحساب نفسه، وافتح لوحة معلوماتك.

## ينجح المشروع عندما…
- يكون الجهاز **Online**.
- يشغّل المفتاح الـ LED ويطفئه.
- يتحكم فيه تطبيق الهاتف أيضًا.

```tip
إن بقيت اللوحة غير متصلة: تحقق أن الشبكة بتردد 2.4 جيجاهرتز وأن كلمة المرور صحيحة، واقرأ الرسائل في الشاشة التسلسلية.
```
