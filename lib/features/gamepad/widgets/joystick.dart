import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/extensions/context_extensions.dart';
import 'joystick_painter.dart';

/// Analog stick. Reports x and y in −100…100 (right and up are positive)
/// while dragged, and 0, 0 when released, as the knob springs back.
///
/// Performance: the knob lives in a [ValueNotifier] that repaints the
/// painter directly; dragging never rebuilds widgets.
class Joystick extends StatefulWidget {
  const Joystick({
    super.key,
    required this.size,
    required this.onChanged,
    required this.semanticLabel,
    this.enabled = true,
  });

  final double size;
  final void Function(int x, int y) onChanged;
  final String semanticLabel;
  final bool enabled;

  @override
  State<Joystick> createState() => _JoystickState();
}

class _JoystickState extends State<Joystick>
    with SingleTickerProviderStateMixin {
  /// Small moves near the center count as zero.
  static const _deadZone = 6;

  final _knob = ValueNotifier(Offset.zero);
  late final AnimationController _spring = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  )..addListener(_onSpring);
  Offset _releasedAt = Offset.zero;
  int? _pointer;

  void _onSpring() {
    final t = Curves.easeOutBack.transform(_spring.value);
    _knob.value = Offset.lerp(_releasedAt, Offset.zero, t)!;
  }

  void _down(PointerDownEvent e) {
    if (!widget.enabled || _pointer != null) return;
    _pointer = e.pointer;
    _spring.stop();
    HapticFeedback.lightImpact();
    _move(e.localPosition);
  }

  void _drag(PointerMoveEvent e) {
    if (e.pointer == _pointer) _move(e.localPosition);
  }

  void _up(PointerEvent e) {
    if (e.pointer != _pointer) return;
    _release();
  }

  void _release() {
    _pointer = null;
    _releasedAt = _knob.value;
    _spring.forward(from: 0);
    widget.onChanged(0, 0);
  }

  void _move(Offset local) {
    final r = widget.size / 2;
    final travel = r * (1 - JoystickPainter.knobFraction);
    var d = (local - Offset(r, r)) / travel;
    if (d.distance > 1) d = d / d.distance;
    _knob.value = d;
    int axis(double v) {
      final n = (v * 100).round();
      return n.abs() < _deadZone ? 0 : n;
    }

    widget.onChanged(axis(d.dx), axis(-d.dy));
  }

  @override
  void didUpdateWidget(Joystick oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.enabled && _pointer != null) _release();
  }

  @override
  void dispose() {
    _spring.dispose();
    _knob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      label: widget.semanticLabel,
      enabled: widget.enabled,
      child: Listener(
        onPointerDown: _down,
        onPointerMove: _drag,
        onPointerUp: _up,
        onPointerCancel: _up,
        child: RepaintBoundary(
          child: CustomPaint(
            size: Size.square(widget.size),
            painter: JoystickPainter(
              knob: _knob,
              base: colors.surfaceContainerHigh,
              ring: colors.outlineVariant,
              accent: colors.primary,
              shadow: colors.shadow.withValues(alpha: 0.25),
            ),
          ),
        ),
      ),
    );
  }
}
