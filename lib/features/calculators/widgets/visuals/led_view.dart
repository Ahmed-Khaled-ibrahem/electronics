import 'package:flutter_animate/flutter_animate.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

/// A row of glowing LEDs. Glow strength follows [brightness] (0..1).
class LedView extends StatelessWidget {
  const LedView({
    super.key,
    required this.color,
    required this.count,
    required this.brightness,
    required this.on,
  });

  final Color color;
  final int count;
  final double brightness;
  final bool on;

  @override
  Widget build(BuildContext context) {
    final shown = count.clamp(1, 6);
    return Container(
      height: 170,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF101626), Color(0xFF070A12)],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < shown; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: _Led(color: color, glow: on ? brightness : 0)
                  .animate(key: ValueKey('$i-$shown'), delay: (60 * i).ms)
                  .slideY(
                    begin: 0.3,
                    end: 0,
                    duration: 300.ms,
                    curve: Curves.easeOutBack,
                  ),
            ),
          if (count > shown)
            Text(
              '+${count - shown}',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),
        ],
      ),
    );
  }
}

class _Led extends StatelessWidget {
  const _Led({required this.color, required this.glow});

  final Color color;
  final double glow;

  @override
  Widget build(BuildContext context) {
    final lit = glow > 0;
    final dome = Container(
      width: 34,
      height: 46,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(17),
          bottom: Radius.circular(4),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: lit
              ? [Color.lerp(color, CupertinoColors.white, 0.6)!, color]
              : [color.withValues(alpha: 0.35), color.withValues(alpha: 0.15)],
        ),
        boxShadow: lit
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.9 * glow),
                  blurRadius: 30 * glow + 6,
                  spreadRadius: 6 * glow,
                ),
                BoxShadow(
                  color: color.withValues(alpha: 0.5 * glow),
                  blurRadius: 60 * glow,
                ),
              ]
            : const [],
      ),
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        lit
            ? dome
                  .animate(onPlay: (c) => c.repeat(reverse: true))
                  .scaleXY(
                    begin: 1,
                    end: 1.04,
                    duration: 1400.ms,
                    curve: Curves.easeInOutSine,
                  )
            : dome,
        Container(
          width: 40,
          height: 5,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 3, height: 40, color: const Color(0xFFB0B0B0)),
            const SizedBox(width: 12),
            Container(width: 3, height: 32, color: const Color(0xFFB0B0B0)),
          ],
        ),
      ],
    );
  }
}
