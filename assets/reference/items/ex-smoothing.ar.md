---
title: تنعيم القراءات المشوّشة
summary: احسب متوسط آخر القراءات بمتوسط متحرك
---
تتقلب القراءات التناظرية بسبب التشويش الكهربائي. **المتوسط المتحرك** يحتفظ بآخر N قراءة في مصفوفة ويعرض متوسطها، فتحصل على قيمة مستقرة.

## الدائرة
مقاومة متغيرة (أو أي حساس تناظري): الساقان الطرفيتان إلى **5V** و**GND**، والوسطى إلى **A0**.

![الدائرة](images/learn/ex-smoothing-circuit.jpg)
![المخطط](images/learn/ex-smoothing-schematic.jpg)

## الكود
```cpp
const int numReadings = 10;

int readings[numReadings];  // the last 10 readings
int readIndex = 0;          // where the next reading goes
long total = 0;             // running total

void setup() {
  Serial.begin(9600);
  for (int i = 0; i < numReadings; i++) {
    readings[i] = 0;
  }
}

void loop() {
  total -= readings[readIndex];          // remove the oldest
  readings[readIndex] = analogRead(A0);  // read a new one
  total += readings[readIndex];          // add it
  readIndex = (readIndex + 1) % numReadings;  // wrap around

  int average = total / numReadings;
  Serial.println(average);
  delay(1);
}
```

## كيف يعمل
بدل جمع القيم العشر في كل مرة، يحتفظ البرنامج بمجموع متحرك `total`: اطرح القراءة التي ستُستبدل وأضف الجديدة. وتعيد `% numReadings` الفهرس إلى 0 بعد 9.

عدد قراءات أكبر يعطي نتيجة أنعم لكنها تستجيب أبطأ. افتح **Serial Plotter** وقارن `analogRead(A0)` بـ `average`.
