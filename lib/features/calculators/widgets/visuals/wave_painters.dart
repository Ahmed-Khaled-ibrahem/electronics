import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

/// Scrolling square wave with the given duty cycle (555 astable), or a
/// trigger + one-shot output pair (555 monostable).
class SquareWavePainter extends CustomPainter {
  SquareWavePainter({
    required this.phase,
    required this.duty,
    required this.color,
    required this.monostable,
    required this.active,
  }) : super(repaint: phase);

  final Animation<double> phase;
  final double duty;
  final Color color;
  final bool monostable;
  final bool active;

  @override
  void paint(Canvas canvas, Size size) {
    if (!active) return;
    const cycles = 3.0;
    final period = size.width / cycles;
    final shift = phase.value * period;

    void trace(
      double top,
      double bottom,
      double highFraction,
      Color c, {
      double stroke = 2.5,
    }) {
      final path = Path();
      for (
        var start = -period - shift;
        start < size.width + period;
        start += period
      ) {
        final highEnd = start + period * highFraction;
        path
          ..moveTo(start, bottom)
          ..lineTo(start, top)
          ..lineTo(highEnd, top)
          ..lineTo(highEnd, bottom)
          ..lineTo(start + period, bottom);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = c.withValues(alpha: 0.45)
          ..strokeWidth = stroke * 3
          ..style = PaintingStyle.stroke
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = c
          ..strokeWidth = stroke
          ..style = PaintingStyle.stroke,
      );
    }

    if (monostable) {
      // Short trigger pulses (active low) on top, output pulse below.
      final path = Path();
      final mid = size.height * 0.3;
      for (
        var start = -period - shift;
        start < size.width + period;
        start += period
      ) {
        path
          ..moveTo(start, size.height * 0.12)
          ..lineTo(start + period * 0.08, size.height * 0.12)
          ..lineTo(start + period * 0.08, mid)
          ..lineTo(start + period * 0.12, mid)
          ..lineTo(start + period * 0.12, size.height * 0.12)
          ..lineTo(start + period, size.height * 0.12);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = const Color(0xB3FFFFFF)
          ..strokeWidth = 1.8
          ..style = PaintingStyle.stroke,
      );
      canvas.save();
      canvas.translate(period * 0.08, 0);
      trace(size.height * 0.5, size.height * 0.88, 0.55, color);
      canvas.restore();
    } else {
      trace(
        size.height * 0.22,
        size.height * 0.78,
        duty.clamp(0.02, 0.98),
        color,
      );
    }
  }

  @override
  bool shouldRepaint(SquareWavePainter old) =>
      old.duty != duty ||
      old.color != color ||
      old.monostable != monostable ||
      old.active != active;
}

/// Input and output sine waves for an amplifier with [gain].
class SineWavesPainter extends CustomPainter {
  SineWavesPainter({
    required this.phase,
    required this.gain,
    required this.inputColor,
    required this.outputColor,
    required this.active,
  }) : super(repaint: phase);

  final Animation<double> phase;
  final double gain;
  final Color inputColor;
  final Color outputColor;
  final bool active;

  @override
  void paint(Canvas canvas, Size size) {
    if (!active) return;
    final mid = size.height / 2;
    final maxAmp = size.height * 0.4;
    final scale = math.max(1.0, gain.abs());
    final inAmp = maxAmp / scale;
    final outAmp = maxAmp * gain / scale;
    final shift = phase.value * 2 * math.pi;

    Path wave(double amp) {
      final path = Path();
      for (var x = 0.0; x <= size.width; x += 3) {
        final y = mid - amp * math.sin(x / size.width * 4 * math.pi - shift);
        x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      return path;
    }

    final out = wave(outAmp);
    canvas.drawPath(
      out,
      Paint()
        ..color = outputColor.withValues(alpha: 0.45)
        ..strokeWidth = 7
        ..style = PaintingStyle.stroke
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawPath(
      out,
      Paint()
        ..color = outputColor
        ..strokeWidth = 2.6
        ..style = PaintingStyle.stroke,
    );
    canvas.drawPath(
      wave(inAmp),
      Paint()
        ..color = inputColor
        ..strokeWidth = 1.8
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(SineWavesPainter old) =>
      old.gain != gain ||
      old.inputColor != inputColor ||
      old.outputColor != outputColor ||
      old.active != active;
}
