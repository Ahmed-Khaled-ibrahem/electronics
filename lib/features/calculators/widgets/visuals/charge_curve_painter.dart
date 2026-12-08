import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

/// Exponential rise 1 − e^(−t/τ) over 0..5τ, drawn progressively by
/// [progress], with markers at each τ.
class ChargeCurvePainter extends CustomPainter {
  ChargeCurvePainter({
    required this.progress,
    required this.color,
    required this.active,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final Color color;
  final bool active;

  static const _labels = ['63%', '86%', '95%', '98%', '99%'];

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 16.0;
    final w = size.width - pad * 2;
    final h = size.height - pad * 2 - 14;
    Offset point(double x) =>
        Offset(pad + w * x / 5, pad + h * (1 - (1 - math.exp(-x))));

    // τ markers.
    final marker = Paint()
      ..color = CupertinoColors.white.withValues(alpha: 0.25)
      ..strokeWidth = 1;
    for (var t = 1; t <= 5; t++) {
      final p = point(t.toDouble());
      for (var y = p.dy; y < pad + h; y += 6) {
        canvas.drawLine(Offset(p.dx, y), Offset(p.dx, y + 3), marker);
      }
      final tp = TextPainter(
        text: TextSpan(
          text: '$tτ',
          style: const TextStyle(color: Color(0x8AFFFFFF), fontSize: 10),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(p.dx - tp.width / 2, pad + h + 4));
      if (active && progress.value * 5 >= t) {
        final lp = TextPainter(
          text: TextSpan(
            text: _labels[t - 1],
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        lp.paint(canvas, Offset(p.dx - lp.width - 3, p.dy + 4));
        canvas.drawCircle(p, 3.5, Paint()..color = color);
      }
    }
    if (!active) return;

    final end = progress.value * 5;
    final path = Path()..moveTo(point(0).dx, point(0).dy);
    for (var x = 0.0; x <= end; x += 0.05) {
      final p = point(x);
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color.withValues(alpha: 0.5)
        ..strokeWidth = 6
        ..style = PaintingStyle.stroke
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke,
    );
    canvas.drawCircle(point(end), 5, Paint()..color = CupertinoColors.white);
  }

  @override
  bool shouldRepaint(ChargeCurvePainter old) =>
      old.color != color || old.active != active;
}
