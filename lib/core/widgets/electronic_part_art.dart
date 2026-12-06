import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:material_ui/material_ui.dart';

/// Animated chip illustration: a microcontroller with circuit traces and
/// current pulses running along them, plus a breathing lightning bolt.
///
/// Performance: a single [AnimationController] drives the painter through
/// `repaint:`, so no widget rebuilds happen per frame, and the
/// [RepaintBoundary] keeps the repaints from spreading to the parent.
/// Tickers stop automatically when the route is hidden (TickerMode).
class ElectronicPartArt extends StatefulWidget {
  const ElectronicPartArt({super.key, required this.size, this.animate = true});

  final double size;
  final bool animate;

  @override
  State<ElectronicPartArt> createState() => _ElectronicPartArtState();
}

class _ElectronicPartArtState extends State<ElectronicPartArt>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  );

  @override
  void initState() {
    super.initState();
    if (widget.animate) _controller.repeat();
  }

  @override
  void didUpdateWidget(ElectronicPartArt oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.square(widget.size),
        painter: _ChipPainter(
          progress: _controller,
          body: colors.primary,
          bodyHighlight: Color.lerp(colors.primary, colors.tertiary, 0.6)!,
          trace: colors.primary.withValues(alpha: 0.35),
          pulse: colors.tertiary,
          bolt: colors.onPrimary,
        ),
      ),
    );
  }
}

class _ChipPainter extends CustomPainter {
  _ChipPainter({
    required this.progress,
    required this.body,
    required this.bodyHighlight,
    required this.trace,
    required this.pulse,
    required this.bolt,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final Color body;
  final Color bodyHighlight;
  final Color trace;
  final Color pulse;
  final Color bolt;

  static const int _pinsPerSide = 3;

  // Geometry depends only on size, so it is built once and reused every frame.
  Size? _geometrySize;
  final List<_Trace> _traces = [];

  void _buildGeometry(Size size) {
    if (_geometrySize == size) return;
    _geometrySize = size;
    _traces.clear();

    final s = size.width;
    final c = Offset(s / 2, s / 2);
    final half = s * 0.22;
    final pinLen = s * 0.06;
    final pinW = s * 0.035;

    // Four sides: outward direction and the axis the pins are spread along.
    const sides = [
      (Offset(0, -1), Offset(1, 0)),
      (Offset(1, 0), Offset(0, 1)),
      (Offset(0, 1), Offset(-1, 0)),
      (Offset(-1, 0), Offset(0, -1)),
    ];
    for (final (out, along) in sides) {
      for (var p = 0; p < _pinsPerSide; p++) {
        final offset = (p - (_pinsPerSide - 1) / 2) * half * 0.6;
        final pinBase = c + out * half + along * offset;
        final pinTip = pinBase + out * pinLen;
        // Trace: straight out, then a 45° bend, ending in a pad.
        final bend = pinTip + out * (s * 0.06);
        final end = bend + (out + along * (p.isEven ? 1.0 : -1.0)) * (s * 0.07);
        final path = Path()
          ..moveTo(pinTip.dx, pinTip.dy)
          ..lineTo(bend.dx, bend.dy)
          ..lineTo(end.dx, end.dy);
        final pinRect = Rect.fromCenter(
          center: Offset.lerp(pinBase, pinTip, 0.5)!,
          width: out.dx != 0 ? pinLen : pinW,
          height: out.dy != 0 ? pinLen : pinW,
        );
        _traces.add(
          _Trace(
            path: path,
            metric: path.computeMetrics().first,
            pad: end,
            pin: RRect.fromRectAndRadius(pinRect, Radius.circular(pinW / 3)),
          ),
        );
      }
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    _buildGeometry(size);
    final s = size.width;
    final c = Offset(s / 2, s / 2);
    final half = s * 0.22;
    final t = progress.value;

    final tracePaint = Paint()
      ..color = trace
      ..strokeWidth = s * 0.012
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final padPaint = Paint()..color = trace;
    final pinPaint = Paint()..color = body.withValues(alpha: 0.85);
    final pulsePaint = Paint()
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.012);

    for (var i = 0; i < _traces.length; i++) {
      final tr = _traces[i];
      canvas.drawPath(tr.path, tracePaint);
      canvas.drawCircle(tr.pad, s * 0.018, padPaint);
      canvas.drawRRect(tr.pin, pinPaint);

      // Current pulse travelling outward along the trace, staggered per pin.
      final phase = (t + i * 0.137) % 1.0;
      final tangent = tr.metric.getTangentForOffset(tr.metric.length * phase);
      if (tangent != null) {
        pulsePaint.color = pulse.withValues(alpha: math.sin(phase * math.pi));
        canvas.drawCircle(tangent.position, s * 0.016, pulsePaint);
      }
    }

    // Chip body with a soft gradient and glow.
    final bodyRect = Rect.fromCenter(
      center: c,
      width: half * 2,
      height: half * 2,
    );
    final bodyRRect = RRect.fromRectAndRadius(
      bodyRect,
      Radius.circular(s * 0.05),
    );
    canvas.drawRRect(
      bodyRRect.inflate(s * 0.01),
      Paint()
        ..color = body.withValues(alpha: 0.35)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.04),
    );
    canvas.drawRRect(
      bodyRRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [bodyHighlight, body],
        ).createShader(bodyRect),
    );

    // Pin-1 marker.
    canvas.drawCircle(
      bodyRect.topLeft + Offset(s * 0.045, s * 0.045),
      s * 0.012,
      Paint()..color = bolt.withValues(alpha: 0.6),
    );

    // Breathing lightning bolt.
    final breathe = 0.75 + 0.25 * math.sin(t * 2 * math.pi);
    final k = half / 100;
    final boltPath = Path()
      ..moveTo(c.dx + 12 * k, c.dy - 70 * k)
      ..lineTo(c.dx - 36 * k, c.dy + 8 * k)
      ..lineTo(c.dx - 2 * k, c.dy + 8 * k)
      ..lineTo(c.dx - 12 * k, c.dy + 70 * k)
      ..lineTo(c.dx + 36 * k, c.dy - 8 * k)
      ..lineTo(c.dx + 2 * k, c.dy - 8 * k)
      ..close();
    canvas.drawPath(boltPath, Paint()..color = bolt.withValues(alpha: breathe));
  }

  @override
  bool shouldRepaint(_ChipPainter old) =>
      old.body != body ||
      old.bodyHighlight != bodyHighlight ||
      old.trace != trace ||
      old.pulse != pulse ||
      old.bolt != bolt;
}

class _Trace {
  _Trace({
    required this.path,
    required this.metric,
    required this.pad,
    required this.pin,
  });

  final Path path;
  final PathMetric metric;
  final Offset pad;
  final RRect pin;
}
