import 'e_series.dart';

enum SmdCodeType { threeDigit, fourDigit, eia96, rNotation, jumper }

typedef SmdResult = ({double ohms, SmdCodeType type, double tolerance});

const _eiaMultipliers = {
  'Z': 0.001,
  'Y': 0.01,
  'R': 0.01,
  'X': 0.1,
  'S': 0.1,
  'A': 1.0,
  'B': 10.0,
  'H': 10.0,
  'C': 100.0,
  'D': 1e3,
  'E': 1e4,
  'F': 1e5,
};

/// Decodes SMD resistor markings: `103`, `4702`, `4R7`, `R47`, `01C`, `000`.
SmdResult? decodeSmd(String raw) {
  final code = raw.trim().toUpperCase();
  if (code.isEmpty) return null;

  if (RegExp(r'^0+$').hasMatch(code)) {
    return (ohms: 0, type: SmdCodeType.jumper, tolerance: 0);
  }
  if (RegExp(r'^\d*R\d*$').hasMatch(code) && code.length >= 2) {
    final value = double.tryParse(code.replaceFirst('R', '.'));
    if (value == null) return null;
    return (
      ohms: value,
      type: SmdCodeType.rNotation,
      tolerance: code.length >= 4 ? 1 : 5,
    );
  }
  final eia = RegExp(r'^(\d{2})([ZYRXSABHCDEF])$').firstMatch(code);
  if (eia != null) {
    final index = int.parse(eia.group(1)!);
    if (index < 1 || index > 96) return null;
    final ohms = ESeries.e96[index - 1] * _eiaMultipliers[eia.group(2)!]!;
    return (ohms: ohms, type: SmdCodeType.eia96, tolerance: 1);
  }
  if (RegExp(r'^\d{3}$').hasMatch(code)) {
    final ohms = int.parse(code.substring(0, 2)) * _pow10(int.parse(code[2]));
    return (ohms: ohms, type: SmdCodeType.threeDigit, tolerance: 5);
  }
  if (RegExp(r'^\d{4}$').hasMatch(code)) {
    final ohms = int.parse(code.substring(0, 3)) * _pow10(int.parse(code[3]));
    return (ohms: ohms, type: SmdCodeType.fourDigit, tolerance: 1);
  }
  return null;
}

double _pow10(int exp) {
  var r = 1.0;
  for (var i = 0; i < exp; i++) {
    r *= 10;
  }
  return r;
}
