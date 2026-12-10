import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/extensions/context_extensions.dart';

/// Two parallel branches (R1 on top, R2 below) with charge dots flowing
/// through each at a speed proportional to its share of the current.
/// Animates only while [active].
class CurrentSplitView extends StatefulWidget {
  const CurrentSplitView({
    super.key,
    required this.share1,
    required this.color,
    required this.active,
  });

  /// Fraction of the total current through R1 (0..1).
  final double share1;
  final Color color;
  final bool active;

  @override
  State<CurrentSplitView> createState() => _CurrentSplitViewState();
}

class _CurrentSplitViewState extends State<CurrentSplitView>
    with SingleTickerProviderStateMixin {
  // Used as a clock: value × 1000 = seconds elapsed. A long period means the
  // dots never visibly jump when the controller wraps.
  late final AnimationController _flow = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1000),
  );

  @override
  void initState() {
    super.initState();
    if (widget.active) _flow.repeat();
  }

  @override
  void didUpdateWidget(CurrentSplitView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !_flow.isAnimating) _flow.repeat();
    if (!widget.active && _flow.isAnimating) _flow.stop();
  }

  @override
  void dispose() {
    _flow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        height: 140,
        child: RepaintBoundary(
          child: CustomPaint(
            size: Size.infinite,
            painter: _SplitPainter(
              flow: _flow,
              share1: widget.share1.clamp(0.0, 1.0),
              color: widget.color,
              wire: context.colors.onSurfaceVariant.withValues(alpha: 0.6),
              body: context.colors.surfaceContainerHighest,
              label: context.colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

class _SplitPainter extends CustomPainter {
  _SplitPainter({
    required this.flow,
    required this.share1,
    required this.color,
    required this.wire,
    required this.body,
    required this.label,
  }) : super(repaint: flow);

  final Animation<double> flow;
  final double share1;
  final Color color, wire, body, label;

  static const _dots = 7;

  /// Branch lengths per second at full current.
  static const _speed = 0.6;

  @override
  void paint(Canvas canvas, Size size) {
    final seconds = flow.value * 1000;
    final w = size.width, h = size.height;
    final left = w * 0.12, right = w * 0.88;
    final top = h * 0.22, bottom = h * 0.78, mid = h / 2;

    final wirePaint = Paint()
      ..color = wire
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Rails: in on the left, out on the right, two branches between.
    canvas
      ..drawLine(Offset(0, mid), Offset(left, mid), wirePaint)
      ..drawLine(Offset(right, mid), Offset(w, mid), wirePaint)
      ..drawLine(Offset(left, top), Offset(left, bottom), wirePaint)
      ..drawLine(Offset(right, top), Offset(right, bottom), wirePaint);

    for (final (y, name, share) in [
      (top, 'R1', share1),
      (bottom, 'R2', 1 - share1),
    ]) {
      canvas.drawLine(Offset(left, y), Offset(right, y), wirePaint);
      final box = Rect.fromCenter(
        center: Offset(w / 2, y),
        width: w * 0.22,
        height: 22,
      );
      canvas
        ..drawRRect(
          RRect.fromRectAndRadius(box, const Radius.circular(5)),
          Paint()..color = body,
        )
        ..drawRRect(
          RRect.fromRectAndRadius(box, const Radius.circular(5)),
          wirePaint,
        );
      final tp = TextPainter(
        text: TextSpan(
          text: name,
          style: TextStyle(
            color: label,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, box.center - Offset(tp.width / 2, tp.height / 2));

      // Dots: speed ∝ share, size grows a little with share.
      if (share <= 0) continue;
      final dot = Paint()..color = color;
      final radius = 2.5 + 2 * share;
      final travel = right - left;
      for (var k = 0; k < _dots; k++) {
        final t = (seconds * _speed * share + k / _dots) % 1.0;
        final x = left + travel * t;
        if ((x - box.center.dx).abs() < box.width / 2 + radius) continue;
        canvas.drawCircle(Offset(x, y), radius, dot);
      }
    }

    // Feed dots on the input and output stubs (full current).
    final feed = Paint()..color = color;
    for (var k = 0; k < 2; k++) {
      final t = (seconds * _speed * 2 + k / 2) % 1.0;
      canvas
        ..drawCircle(Offset(left * t, mid), 4.5, feed)
        ..drawCircle(Offset(right + (w - right) * t, mid), 4.5, feed);
    }
  }

  @override
  bool shouldRepaint(_SplitPainter old) =>
      old.share1 != share1 ||
      old.color != color ||
      old.wire != wire ||
      old.body != body ||
      old.label != label;
}
