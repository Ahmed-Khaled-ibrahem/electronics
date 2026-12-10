---
folder: learn-first-sketches
title: Play a melody
summary: Make sounds with tone() and a piezo buzzer
tags: [example, tone, buzzer, speaker, sound, array]
order: 11
---
`tone(pin, frequency, duration)` generates a square wave that a buzzer or small speaker turns into sound.

## You need
- Piezo buzzer, or an 8 Ω speaker with a 100 Ω resistor in series
- Jumper wires

## Circuit
Buzzer **+** to **pin 8**, the other leg to **GND**.

![Melody circuit](images/learn/ex-tone-melody-circuit.jpg)
![Melody schematic](images/learn/ex-tone-melody-schematic.jpg)

## Code
The example in **File > Examples > 02.Digital > toneMelody** includes a `pitches.h` tab with every note. This shortened version defines only the notes it uses:

```cpp
#define NOTE_G3 196
#define NOTE_A3 220
#define NOTE_B3 247
#define NOTE_C4 262

int melody[] = {
  NOTE_C4, NOTE_G3, NOTE_G3, NOTE_A3, NOTE_G3, 0, NOTE_B3, NOTE_C4
};

// 4 = quarter note, 8 = eighth note
int noteDurations[] = { 4, 8, 8, 4, 4, 4, 4, 4 };

void setup() {
  for (int thisNote = 0; thisNote < 8; thisNote++) {
    int noteDuration = 1000 / noteDurations[thisNote];
    tone(8, melody[thisNote], noteDuration);

    // a short gap between notes: 30 % of the note length
    int pauseBetweenNotes = noteDuration * 1.30;
    delay(pauseBetweenNotes);
    noTone(8);
  }
}

void loop() {
  // plays once; press reset to hear it again
}
```

## How it works
- `melody[]` and `noteDurations[]` are **arrays**: lists of values. Item `i` of one goes with item `i` of the other.
- A quarter note lasts 1000 / 4 = 250 ms; an eighth note 125 ms.
- A frequency of `0` is a rest (silence).
- `noTone(8)` stops the sound.

```note
Only one `tone()` can play at a time, and on the UNO it interferes with PWM on pins 3 and 11.
```
