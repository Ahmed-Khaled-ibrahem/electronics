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

  /// Thinnest gauge whose round-trip drop over [lengthM] (one way) at
  /// [currentA] stays within [maxDropV], or null if even 4/0 is too thin.
  static int? thinnestFor({
    required double lengthM,
    required double currentA,
    required double maxDropV,
    required WireMaterial material,
  }) {
    for (var g = max; g >= min; g--) {
      final drop = material.ohmsPerMeter(areaMm2(g)) * lengthM * 2 * currentA;
      if (drop <= maxDropV) return g;
    }
    return null;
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
