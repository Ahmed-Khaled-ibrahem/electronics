import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../logic/awg.dart';

/// Cross-section of a wire (copper or aluminum core + insulation) that
/// smoothly resizes with the gauge. Size uses a square-root scale so thin
/// gauges stay visible.
class WireSectionView extends StatelessWidget {
  const WireSectionView({
    super.key,
    required this.gauge,
    required this.material,
  });

  final int gauge;
  final WireMaterial material;

  @override
  Widget build(BuildContext context) {
    final fraction = math.sqrt(Awg.diameterMm(gauge) / Awg.diameterMm(Awg.min));
    final core = material == WireMaterial.copper
        ? const [Color(0xFFFFC58A), Color(0xFFD9822B), Color(0xFF8C4A12)]
        : const [Color(0xFFF2F4F7), Color(0xFFB8BEC8), Color(0xFF7A828E)];

    return SizedBox(
      height: 170,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: fraction),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutBack,
        builder: (context, f, _) {
          final coreSize = 20 + 120 * f;
          return Center(
            child: Container(
              width: coreSize + 26,
              height: coreSize + 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const RadialGradient(
                  colors: [Color(0xFF3C3C46), Color(0xFF1E1E26)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: core[1].withValues(alpha: 0.35),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                width: coreSize,
                height: coreSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: const Alignment(-0.35, -0.35),
                    colors: core,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
