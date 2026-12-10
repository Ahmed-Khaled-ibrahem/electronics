import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';

/// Draws a joystick: base, guide ring, cross-hair and the knob at [knob]
/// (a unit-circle offset). Repaints only when [knob] changes.
class JoystickPainter extends CustomPainter {
  JoystickPainter({
    required this.knob,
    required this.base,
    required this.ring,
    required this.accent,
    required this.shadow,
  }) : super(repaint: knob);

  final ValueListenable<Offset> knob;
  final Color base, ring, accent, shadow;

  /// Knob radius as a fraction of the base radius.
  static const knobFraction = 0.38;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide / 2;
    final c = size.center(Offset.zero);
    final travel = r * (1 - knobFraction);
    final line = Paint()
      ..color = ring
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas
      ..drawCircle(c, r, Paint()..color = base)
      ..drawCircle(c, r - 0.6, line)
      ..drawCircle(c, travel, line)
      ..drawLine(c - Offset(travel, 0), c + Offset(travel, 0), line)
      ..drawLine(c - Offset(0, travel), c + Offset(0, travel), line);

    final k = c + knob.value * travel;
    final kr = r * knobFraction;
    // A faint trail from the center shows the direction.
    if (knob.value != Offset.zero) {
      canvas.drawLine(
        c,
        k,
        Paint()
          ..color = accent.withValues(alpha: 0.35)
          ..strokeWidth = kr * 0.5
          ..strokeCap = StrokeCap.round,
      );
    }
    canvas
      ..drawCircle(
        k + const Offset(0, 3),
        kr,
        Paint()
          ..color = shadow
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      )
      ..drawCircle(k, kr, Paint()..color = accent)
      ..drawCircle(
        k,
        kr * 0.55,
        Paint()
          ..color = const Color(0x33FFFFFF)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
  }

  @override
  bool shouldRepaint(JoystickPainter old) =>
      old.base != base ||
      old.ring != ring ||
      old.accent != accent ||
      old.shadow != shadow ||
      old.knob != knob;
}
