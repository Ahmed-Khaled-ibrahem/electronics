import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/theme/app_text_styles.dart';

/// A ceramic disc capacitor with its code printed on the disc.
class CapacitorView extends StatelessWidget {
  const CapacitorView({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Legs.
          Positioned(
            top: 100,
            child: Row(
              children: [
                for (var i = 0; i < 2; i++) ...[
                  if (i == 1) const SizedBox(width: 36),
                  Container(
                    width: 5,
                    height: 90,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFE0E0E0), Color(0xFF8A8A8A)],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          // Disc.
          Container(
            width: 136,
            height: 124,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.elliptical(68, 62)),
              gradient: const RadialGradient(
                center: Alignment(-0.35, -0.45),
                radius: 0.9,
                colors: [
                  Color(0xFFF2A65A),
                  Color(0xFFC96A1E),
                  Color(0xFF8E4512),
                ],
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x61000000),
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: AppDurations.normal,
              transitionBuilder: (child, a) => FadeTransition(
                opacity: a,
                child: ScaleTransition(
                  scale: Tween(begin: 0.7, end: 1.0).animate(a),
                  child: child,
                ),
              ),
              child: Text(
                code.isEmpty ? '?' : code,
                key: ValueKey(code),
                style: monoStyle(
                  size: code.length > 4 ? 24 : 32,
                  color: const Color(0xFF3A1A05),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
