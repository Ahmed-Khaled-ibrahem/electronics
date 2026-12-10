import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

/// Magnitude response (dB) of a first-order low- or high-pass filter over
/// fc/100..fc×100 on a log axis, drawn progressively by [progress]. Marks the
/// −3 dB cutoff and, when given, the signal frequency.
class BodeCurvePainter extends CustomPainter {
  BodeCurvePainter({
    required this.progress,
    required this.color,
    required this.highPass,
    required this.active,
    this.signalDecades,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final Color color;
  final bool highPass;
  final bool active;

  /// log10(f / fc) of the signal frequency, or null.
  final double? signalDecades;

  static const _minDb = -40.0;
  static const _maxDb = 3.0;

  /// Gain in dB at u = log10(f / fc).
  double gainDb(double u) {
    final x = math.pow(10, u).toDouble();
    final mag = highPass ? x / math.sqrt(1 + x * x) : 1 / math.sqrt(1 + x * x);
    return 20 * math.log(mag) / math.ln10;
  }

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 16.0;
    final w = size.width - pad * 2;
    final h = size.height - pad * 2 - 14;
    Offset point(double u) {
      final db = gainDb(u).clamp(_minDb, _maxDb);
      return Offset(
        pad + w * (u + 2) / 4,
        pad + h * (_maxDb - db) / (_maxDb - _minDb),
      );
    }

    final faint = Paint()
      ..color = CupertinoColors.white.withValues(alpha: 0.25)
      ..strokeWidth = 1;

    // −3 dB line and the decade labels.
    final y3 = pad + h * (_maxDb + 3) / (_maxDb - _minDb);
    for (var x = pad; x < pad + w; x += 8) {
      canvas.drawLine(Offset(x, y3), Offset(x + 4, y3), faint);
    }
    _label(canvas, '−3 dB', Offset(pad + 2, y3 - 14), const Color(0x8AFFFFFF));
    for (final (u, text) in [
      (-2, 'fc/100'),
      (-1, 'fc/10'),
      (0, 'fc'),
      (1, '10fc'),
      (2, '100fc'),
    ]) {
      final x = pad + w * (u + 2) / 4;
      final tp = _layout(text, const Color(0x8AFFFFFF));
      tp.paint(
        canvas,
        Offset((x - tp.width / 2).clamp(0, size.width - tp.width), pad + h + 4),
      );
      if (u == 0) {
        for (var y = pad; y < pad + h; y += 6) {
          canvas.drawLine(Offset(x, y), Offset(x, y + 3), faint);
        }
      }
    }
    if (!active) return;

    final end = -2 + progress.value * 4;
    final path = Path()..moveTo(point(-2).dx, point(-2).dy);
    for (var u = -2.0; u <= end; u += 0.04) {
      final p = point(u);
      path.lineTo(p.dx, p.dy);
    }
    canvas
      ..drawPath(
        path,
        Paint()
          ..color = color.withValues(alpha: 0.5)
          ..strokeWidth = 6
          ..style = PaintingStyle.stroke
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      )
      ..drawPath(
        path,
        Paint()
          ..color = color
          ..strokeWidth = 2.5
          ..style = PaintingStyle.stroke,
      );

    if (progress.value >= 0.5) {
      canvas.drawCircle(point(0), 4, Paint()..color = color);
    }
    final s = signalDecades;
    if (s != null && progress.isCompleted) {
      final p = point(s.clamp(-2.0, 2.0));
      canvas
        ..drawCircle(p, 6, Paint()..color = CupertinoColors.white)
        ..drawCircle(p, 3.5, Paint()..color = color);
    }
  }

  TextPainter _layout(String text, Color color) => TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(color: color, fontSize: 10),
    ),
    textDirection: TextDirection.ltr,
  )..layout();

  void _label(Canvas canvas, String text, Offset at, Color color) =>
      _layout(text, color).paint(canvas, at);

  @override
  bool shouldRepaint(BodeCurvePainter old) =>
      old.color != color ||
      old.highPass != highPass ||
      old.active != active ||
      old.signalDecades != signalDecades;
}
