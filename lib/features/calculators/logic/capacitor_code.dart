import 'dart:math' as math;

typedef CapacitorResult = ({double farads, String? tolerance});

const _toleranceLetters = {
  'B': '±0.1 pF',
  'C': '±0.25 pF',
  'D': '±0.5 pF',
  'F': '±1%',
  'G': '±2%',
  'J': '±5%',
  'K': '±10%',
  'M': '±20%',
  'Z': '+80/−20%',
};

/// Decodes capacitor markings: `104`, `104K`, `229` (2.2 pF), `47`, `4n7`, `2u2`.
CapacitorResult? decodeCapacitor(String raw) {
  var code = raw.trim().replaceAll(' ', '');
  if (code.isEmpty) return null;

  String? tolerance;
  final last = code[code.length - 1].toUpperCase();
  if (code.length > 1 &&
      _toleranceLetters.containsKey(last) &&
      RegExp(r'\d').hasMatch(code[code.length - 2])) {
    tolerance = _toleranceLetters[last];
    code = code.substring(0, code.length - 1);
  }

  // Letter as decimal point: 4n7, 2u2, p47, 1µ0.
  final letter = RegExp(r'^(\d*)([pnuµ])(\d*)$').firstMatch(code.toLowerCase());
  if (letter != null) {
    final number = double.tryParse(
      '${letter.group(1)!.isEmpty ? '0' : letter.group(1)}.${letter.group(3)!.isEmpty ? '0' : letter.group(3)}',
    );
    if (number == null) return null;
    final factor = switch (letter.group(2)) {
      'p' => 1e-12,
      'n' => 1e-9,
      _ => 1e-6,
    };
    return (farads: number * factor, tolerance: tolerance);
  }

  if (!RegExp(r'^\d{1,3}$').hasMatch(code)) return null;
  if (code.length <= 2) {
    return (farads: int.parse(code) * 1e-12, tolerance: tolerance);
  }
  final significand = int.parse(code.substring(0, 2));
  final m = int.parse(code[2]);
  final multiplier = switch (m) {
    8 => 0.01,
    9 => 0.1,
    6 || 7 => null,
    _ => math.pow(10, m).toDouble(),
  };
  if (multiplier == null) return null;
  return (farads: significand * multiplier * 1e-12, tolerance: tolerance);
}
