import 'dart:math' as math;

/// SI prefixes used by value inputs and result formatting.
enum SiPrefix {
  pico(-12, 'p'),
  nano(-9, 'n'),
  micro(-6, 'µ'),
  milli(-3, 'm'),
  none(0, ''),
  kilo(3, 'k'),
  mega(6, 'M'),
  giga(9, 'G'),
  tera(12, 'T');

  const SiPrefix(this.exponent, this.symbol);

  final int exponent;
  final String symbol;

  double get factor => math.pow(10, exponent).toDouble();

  static SiPrefix? fromLetter(String letter) => switch (letter) {
    'p' => pico,
    'n' => nano,
    'u' || 'µ' => micro,
    'm' => milli,
    'R' || 'r' => none,
    'k' || 'K' => kilo,
    'M' => mega,
    'G' => giga,
    'T' => tera,
    _ => null,
  };
}

/// Common prefix sets for value fields.
abstract final class Prefixes {
  static const resistance = [
    SiPrefix.milli,
    SiPrefix.none,
    SiPrefix.kilo,
    SiPrefix.mega,
  ];
  static const capacitance = [
    SiPrefix.pico,
    SiPrefix.nano,
    SiPrefix.micro,
    SiPrefix.milli,
    SiPrefix.none,
  ];
  static const inductance = [
    SiPrefix.nano,
    SiPrefix.micro,
    SiPrefix.milli,
    SiPrefix.none,
  ];
  static const voltage = [
    SiPrefix.micro,
    SiPrefix.milli,
    SiPrefix.none,
    SiPrefix.kilo,
  ];
  static const current = [
    SiPrefix.nano,
    SiPrefix.micro,
    SiPrefix.milli,
    SiPrefix.none,
  ];
  static const power = [
    SiPrefix.micro,
    SiPrefix.milli,
    SiPrefix.none,
    SiPrefix.kilo,
  ];
  static const frequency = [
    SiPrefix.none,
    SiPrefix.kilo,
    SiPrefix.mega,
    SiPrefix.giga,
  ];
  static const time = [
    SiPrefix.nano,
    SiPrefix.micro,
    SiPrefix.milli,
    SiPrefix.none,
  ];
}

/// Result of parsing user input such as `4.7`, `4k7`, `100n`, `4R7`.
typedef ParsedSi = ({double value, bool hasPrefix});

final _siPattern = RegExp(r'^(-?)(\d*[.,]?\d*)\s*([pnuµmRrkKMGT]?)(\d*)$');

/// Parses a number with an optional SI letter, including the "4k7" style
/// where the letter replaces the decimal point. Returns null if invalid.
ParsedSi? parseSi(String input) {
  final text = input.trim();
  if (text.isEmpty) return null;
  final match = _siPattern.firstMatch(text);
  if (match == null) return null;

  final sign = match.group(1)!;
  var number = match.group(2)!.replaceAll(',', '.');
  final letter = match.group(3)!;
  final tail = match.group(4)!;

  if (tail.isNotEmpty) {
    // "4k7" → 4.7k: only valid when there was no decimal point before.
    if (letter.isEmpty || number.contains('.')) return null;
    number = '$number.$tail';
  }
  if (number.isEmpty || number == '.') return null;
  final value = double.tryParse('$sign$number');
  if (value == null) return null;

  if (letter.isEmpty) return (value: value, hasPrefix: false);
  final prefix = SiPrefix.fromLetter(letter)!;
  return (value: value * prefix.factor, hasPrefix: true);
}

/// Formats a plain number with [sig] significant digits, no trailing zeros.
/// Very large/small numbers use scientific notation.
String formatPlain(double value, {int sig = 4}) {
  if (value == 0 || !value.isFinite) return value.isFinite ? '0' : '—';
  final rounded = double.parse(value.toStringAsPrecision(sig));
  final abs = rounded.abs();
  if (abs >= 1e-4 && abs < 1e12) {
    final magnitude = (math.log(abs) / math.ln10).floor();
    final decimals = (sig - 1 - magnitude).clamp(0, 12);
    return _trimZeros(rounded.toStringAsFixed(decimals));
  }
  final exp = rounded.toStringAsExponential(sig - 1);
  final parts = exp.split('e');
  return '${_trimZeros(parts[0])}e${parts[1].replaceAll('+', '')}';
}

String _trimZeros(String s) {
  if (!s.contains('.')) return s;
  s = s.replaceFirst(RegExp(r'0+$'), '');
  return s.endsWith('.') ? s.substring(0, s.length - 1) : s;
}

/// Picks the prefix from [allowed] that gives a mantissa in [1, 1000) when
/// possible. Returns the mantissa and the prefix.
(double, SiPrefix) splitSi(double value, List<SiPrefix> allowed) {
  if (value == 0 || allowed.length == 1) {
    final p = allowed.contains(SiPrefix.none) ? SiPrefix.none : allowed.first;
    return (value / p.factor, p);
  }
  final sorted = [...allowed]..sort((a, b) => a.exponent.compareTo(b.exponent));
  var chosen = sorted.first;
  for (final p in sorted) {
    if (value.abs() / p.factor >= 1 - 1e-9) chosen = p;
  }
  return (value / chosen.factor, chosen);
}

/// "4.7 kΩ"-style engineering formatting with any prefix from pico to tera.
String formatSi(double? value, String unit, {int sig = 4}) {
  if (value == null || !value.isFinite) return '—';
  final (mantissa, prefix) = splitSi(value, SiPrefix.values);
  var m = double.parse(mantissa.toStringAsPrecision(sig));
  var p = prefix;
  if (m.abs() >= 1000 && p != SiPrefix.tera) {
    m /= 1000;
    p = SiPrefix.values[p.index + 1];
  }
  return '${formatPlain(m, sig: sig)} ${p.symbol}$unit'.trim();
}
