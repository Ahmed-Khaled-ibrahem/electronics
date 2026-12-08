import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/extensions/context_extensions.dart';

/// Battery that continuously drains and refills, with color shifting from
/// green to red as it empties. Runs only while [active].
class BatteryView extends StatefulWidget {
  const BatteryView({super.key, required this.active, required this.label});

  final bool active;
  final String label;

  @override
  State<BatteryView> createState() => _BatteryViewState();
}

class _BatteryViewState extends State<BatteryView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drain = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );

  @override
  void initState() {
    super.initState();
    if (widget.active) _drain.repeat();
  }

  @override
  void didUpdateWidget(BatteryView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !_drain.isAnimating) _drain.repeat();
    if (!widget.active && _drain.isAnimating) _drain.stop();
  }

  @override
  void dispose() {
    _drain.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _BatteryPainter(
            drain: _drain,
            outline: context.colors.onSurface,
            label: widget.label,
          ),
        ),
      ),
    );
  }
}

class _BatteryPainter extends CustomPainter {
  _BatteryPainter({
    required this.drain,
    required this.outline,
    required this.label,
  }) : super(repaint: drain);

  final Animation<double> drain;
  final Color outline;
  final String label;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height * 0.8;
    final w = (h * 2.1).clamp(0.0, size.width * 0.8);
    final body = Rect.fromCenter(
      center: size.center(Offset.zero),
      width: w,
      height: h,
    );
    final radius = Radius.circular(h * 0.18);

    // Level: hold full briefly, drain, hold empty briefly.
    final t = drain.value;
    final level = t < 0.1 ? 1.0 : (t > 0.9 ? 0.06 : 1 - (t - 0.1) / 0.8 * 0.94);
    final color = Color.lerp(
      const Color(0xFFEF4444),
      const Color(0xFF22C55E),
      Curves.easeIn.transform(level),
    )!;

    final inner = body.deflate(h * 0.08);
    final fill = Rect.fromLTWH(
      inner.left,
      inner.top,
      inner.width * level,
      inner.height,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(fill, Radius.circular(h * 0.1)),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color.lerp(color, CupertinoColors.white, 0.35)!, color],
        ).createShader(fill),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(fill.inflate(2), Radius.circular(h * 0.1)),
      Paint()
        ..color = color.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );

    final stroke = Paint()
      ..color = outline.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    canvas.drawRRect(RRect.fromRectAndRadius(body, radius), stroke);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          body.right + 2,
          body.center.dy - h * 0.18,
          h * 0.12,
          h * 0.36,
        ),
        const Radius.circular(4),
      ),
      Paint()..color = outline.withValues(alpha: 0.8),
    );

    final tp = TextPainter(
      text: TextSpan(
        text: '${(level * 100).round()}%',
        style: TextStyle(
          color: outline,
          fontSize: h * 0.26,
          fontWeight: FontWeight.w900,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, body.center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_BatteryPainter old) =>
      old.outline != outline || old.label != label;
}
