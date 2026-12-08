import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

/// IEC 60062 resistor band colors.
enum BandColor {
  black(Color(0xFF1C1C1C), digit: 0, multiplierExp: 0, tempco: 250),
  brown(
    Color(0xFF7A4A24),
    digit: 1,
    multiplierExp: 1,
    tolerance: 1,
    tempco: 100,
  ),
  red(Color(0xFFD32F2F), digit: 2, multiplierExp: 2, tolerance: 2, tempco: 50),
  orange(
    Color(0xFFF57C00),
    digit: 3,
    multiplierExp: 3,
    tolerance: 0.05,
    tempco: 15,
  ),
  yellow(
    Color(0xFFFDD835),
    digit: 4,
    multiplierExp: 4,
    tolerance: 0.02,
    tempco: 25,
  ),
  green(
    Color(0xFF2E9D48),
    digit: 5,
    multiplierExp: 5,
    tolerance: 0.5,
    tempco: 20,
  ),
  blue(
    Color(0xFF1E6FD9),
    digit: 6,
    multiplierExp: 6,
    tolerance: 0.25,
    tempco: 10,
  ),
  violet(
    Color(0xFF8E3FC8),
    digit: 7,
    multiplierExp: 7,
    tolerance: 0.1,
    tempco: 5,
  ),
  grey(
    Color(0xFF8A8A8A),
    digit: 8,
    multiplierExp: 8,
    tolerance: 0.01,
    tempco: 1,
  ),
  white(Color(0xFFF7F7F7), digit: 9, multiplierExp: 9),
  gold(Color(0xFFD4AF37), multiplierExp: -1, tolerance: 5),
  silver(Color(0xFFC0C0C0), multiplierExp: -2, tolerance: 10);

  const BandColor(
    this.color, {
    this.digit,
    this.multiplierExp,
    this.tolerance,
    this.tempco,
  });

  final Color color;
  final int? digit;
  final int? multiplierExp;

  /// ± percent.
  final double? tolerance;

  /// ppm/K.
  final int? tempco;

  static List<BandColor> get digits =>
      values.where((c) => c.digit != null).toList();
  static List<BandColor> get multipliers =>
      values.where((c) => c.multiplierExp != null).toList();
  static List<BandColor> get tolerances =>
      values.where((c) => c.tolerance != null).toList();
  static List<BandColor> get tempcos =>
      values.where((c) => c.tempco != null).toList();
}

enum BandRole { digit, multiplier, tolerance, tempco }

/// Band roles for a 4, 5 or 6 band resistor.
List<BandRole> bandRoles(int count) => [
  for (var i = 0; i < (count == 4 ? 2 : 3); i++) BandRole.digit,
  BandRole.multiplier,
  BandRole.tolerance,
  if (count == 6) BandRole.tempco,
];

List<BandColor> optionsFor(BandRole role) => switch (role) {
  BandRole.digit => BandColor.digits,
  BandRole.multiplier => BandColor.multipliers,
  BandRole.tolerance => BandColor.tolerances,
  BandRole.tempco => BandColor.tempcos,
};

/// Resistance in ohms encoded by [bands].
double resistanceOf(List<BandColor> bands) {
  final roles = bandRoles(bands.length);
  var significand = 0;
  var exp = 0;
  for (var i = 0; i < bands.length; i++) {
    switch (roles[i]) {
      case BandRole.digit:
        significand = significand * 10 + (bands[i].digit ?? 0);
      case BandRole.multiplier:
        exp = bands[i].multiplierExp ?? 0;
      case BandRole.tolerance || BandRole.tempco:
        break;
    }
  }
  return significand * math.pow(10, exp).toDouble();
}

/// Bands for [ohms]; the value is rounded to the representable significant
/// digits. Returns null when it cannot be encoded (too small/large).
({List<BandColor> bands, double actual})? bandsFor(
  double ohms,
  int count, {
  required BandColor tolerance,
  BandColor tempco = BandColor.brown,
}) {
  if (ohms <= 0 || !ohms.isFinite) return null;
  final digits = count == 4 ? 2 : 3;
  var exp = (math.log(ohms) / math.ln10).floor() - (digits - 1);
  var significand = (ohms / math.pow(10, exp)).round();
  if (significand >= math.pow(10, digits)) {
    significand ~/= 10;
    exp++;
  }
  if (exp < -2 || exp > 9) return null;

  final digitColors = significand
      .toString()
      .padLeft(digits, '0')
      .split('')
      .map((d) => BandColor.digits[int.parse(d)])
      .toList();
  final multiplier = BandColor.multipliers.firstWhere(
    (c) => c.multiplierExp == exp,
  );
  final bands = [...digitColors, multiplier, tolerance, if (count == 6) tempco];
  return (bands: bands, actual: resistanceOf(bands));
}
