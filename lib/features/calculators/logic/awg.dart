import 'dart:math' as math;

/// American Wire Gauge. Gauges 4/0..1/0 are represented as -3..0.
abstract final class Awg {
  static const int min = -3;
  static const int max = 40;

  static double diameterMm(int gauge) =>
      0.127 * math.pow(92, (36 - gauge) / 39);

  static double areaMm2(int gauge) {
    final d = diameterMm(gauge);
    return math.pi * d * d / 4;
  }

  static String label(int gauge) => gauge <= 0 ? '${1 - gauge}/0' : '$gauge';
}

enum WireMaterial {
  copper(1.724e-8),
  aluminum(2.82e-8);

  const WireMaterial(this.resistivity);

  /// Ω·m at 20 °C.
  final double resistivity;

  /// Ω per meter for a wire of [areaMm2].
  double ohmsPerMeter(double areaMm2) => resistivity / (areaMm2 * 1e-6);
}
