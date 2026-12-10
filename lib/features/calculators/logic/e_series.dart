import 'dart:math' as math;

/// Standard preferred-value series (IEC 60063).
abstract final class ESeries {
  static const e12 = [10, 12, 15, 18, 22, 27, 33, 39, 47, 56, 68, 82];

  /// E96 values; index + 1 is also the EIA-96 SMD code.
  static const e96 = [
    100,
    102,
    105,
    107,
    110,
    113,
    115,
    118,
    121,
    124,
    127,
    130,
    133,
    137,
    140,
    143,
    147,
    150,
    154,
    158,
    162,
    165,
    169,
    174,
    178,
    182,
    187,
    191,
    196,
    200,
    205,
    210,
    215,
    221,
    226,
    232,
    237,
    243,
    249,
    255,
    261,
    267,
    274,
    280,
    287,
    294,
    301,
    309,
    316,
    324,
    332,
    340,
    348,
    357,
    365,
    374,
    383,
    392,
    402,
    412,
    422,
    432,
    442,
    453,
    464,
    475,
    487,
    499,
    511,
    523,
    536,
    549,
    562,
    576,
    590,
    604,
    619,
    634,
    649,
    665,
    681,
    698,
    715,
    732,
    750,
    768,
    787,
    806,
    825,
    845,
    866,
    887,
    909,
    931,
    953,
    976,
  ];

  /// Smallest E12 value ≥ [value] (rounding up is the safe choice for
  /// current-limiting resistors).
  static double nextE12(double value) {
    if (value <= 0) return 0;
    final decade = math
        .pow(10, (math.log(value) / math.ln10 + 1e-9).floor())
        .toDouble();
    for (final base in e12) {
      final candidate = base / 10 * decade;
      if (candidate >= value * (1 - 1e-9)) return candidate;
    }
    return decade * 10;
  }

  /// Largest E12 value ≤ [value] (rounding down keeps enough current
  /// flowing, e.g. through a Zener's series resistor).
  static double prevE12(double value) {
    if (value <= 0) return 0;
    final decade = math
        .pow(10, (math.log(value) / math.ln10 + 1e-9).floor())
        .toDouble();
    for (final base in e12.reversed) {
      final candidate = base / 10 * decade;
      if (candidate <= value * (1 + 1e-9)) return candidate;
    }
    return decade;
  }
}
