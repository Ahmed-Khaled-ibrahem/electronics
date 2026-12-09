import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/electronic_part_art.dart';

/// The chip hovering in 3D above its ground shadow, at a fixed [size] so it
/// never changes with the text next to it.
///
/// One looping controller drives everything: the chip bobs up and down and
/// sways in perspective, and the shadow below shrinks, fades and slides as
/// the chip rises and tilts. Only a [Transform] rebuilds and the shadow is a
/// [CustomPainter] with `repaint:`, all behind a [RepaintBoundary].
class WelcomeLogo extends StatefulWidget {
  const WelcomeLogo({super.key, required this.size});

  final double size;

  /// Gap between the chip and its shadow, as a fraction of [size].
  static const _gap = 0.1;

  /// Shadow height, as a fraction of [size].
  static const _shadow = 0.16;

  /// Total laid-out height of the logo (chip + gap + shadow) for [size].
  static double heightFor(double size) => size * (1 + _gap + _shadow);

  @override
  State<WelcomeLogo> createState() => _WelcomeLogoState();
}

class _WelcomeLogoState extends State<WelcomeLogo>
    with SingleTickerProviderStateMixin {
  // One full sway; the bob runs twice per sway.
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final lift = size * 0.06;

    final art =
        Hero(
              tag: HeroTags.appLogo,
              child: ElectronicPartArt(size: size),
            )
            .animate(delay: AppDurations.normal)
            .scaleXY(
              begin: 0.85,
              end: 1,
              duration: AppDurations.slow,
              curve: AppCurves.emphasized,
            );

    return RepaintBoundary(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _controller,
            child: art,
            builder: (context, child) {
              final t = _controller.value * 2 * math.pi;
              final height = _height(_controller.value);
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0015) // perspective
                  ..translateByDouble(0, lift * (1 - 2 * height), 0, 1)
                  ..rotateX(0.18 * math.sin(t))
                  ..rotateY(0.26 * math.cos(t)),
                child: child,
              );
            },
          ),
          SizedBox(height: size * WelcomeLogo._gap),
          CustomPaint(
            size: Size(size * 0.7, size * WelcomeLogo._shadow),
            painter: _GroundShadowPainter(
              animation: _controller,
              color: context.colors.shadow,
            ),
          ),
        ],
      ),
    );
  }
}

/// How high the chip is at controller value [v]: 0 = lowest, 1 = highest.
double _height(double v) => 0.5 + 0.5 * math.sin(v * 4 * math.pi);

/// Blurred ellipse under the chip: tighter and darker when the chip is low,
/// wider and fainter when it is high, sliding against the sway.
class _GroundShadowPainter extends CustomPainter {
  _GroundShadowPainter({required this.animation, required this.color})
    : super(repaint: animation);

  final Animation<double> animation;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final height = _height(animation.value);
    final t = animation.value * 2 * math.pi;
    final scale = 1 - 0.3 * height;
    final rect = Rect.fromCenter(
      center: size.center(Offset(-size.width * 0.06 * math.cos(t), 0)),
      width: size.width * scale,
      height: size.height * scale,
    );
    canvas.drawOval(
      rect,
      Paint()
        ..color = color.withValues(alpha: 0.38 - 0.18 * height)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, size.height * 0.35),
    );
  }

  @override
  bool shouldRepaint(_GroundShadowPainter old) =>
      old.animation != animation || old.color != color;
}
