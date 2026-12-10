import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';

/// A round (or rounded-square) gamepad button. Reports press and release
/// separately, reacts on touch-down (no tap delay) and works alongside
/// other fingers on other controls.
class PadButton extends StatefulWidget {
  const PadButton({
    super.key,
    required this.size,
    required this.onChanged,
    required this.semanticLabel,
    this.label,
    this.icon,
    this.enabled = true,
    this.square = false,
  });

  final double size;
  final ValueChanged<bool> onChanged;
  final String semanticLabel;
  final String? label;
  final IconData? icon;
  final bool enabled;
  final bool square;

  @override
  State<PadButton> createState() => _PadButtonState();
}

class _PadButtonState extends State<PadButton> {
  int? _pointer;

  bool get _pressed => _pointer != null;

  void _down(PointerDownEvent e) {
    if (!widget.enabled || _pressed) return;
    setState(() => _pointer = e.pointer);
    HapticFeedback.selectionClick();
    widget.onChanged(true);
  }

  void _up(PointerEvent e) {
    if (e.pointer != _pointer) return;
    setState(() => _pointer = null);
    widget.onChanged(false);
  }

  @override
  void didUpdateWidget(PadButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Disabled mid-press (link dropped): release it.
    if (!widget.enabled && _pressed) {
      _pointer = null;
      widget.onChanged(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = widget.size;
    final fg = _pressed ? colors.onPrimary : colors.primary;
    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.semanticLabel,
      child: Listener(
        onPointerDown: _down,
        onPointerUp: _up,
        onPointerCancel: _up,
        child: AnimatedScale(
          scale: _pressed ? 0.9 : 1,
          duration: AppDurations.fast,
          curve: AppCurves.standard,
          child: AnimatedContainer(
            duration: AppDurations.fast,
            width: s,
            height: s,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _pressed ? colors.primary : colors.surfaceContainerHigh,
              shape: widget.square ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: widget.square
                  ? BorderRadius.circular(s * 0.22)
                  : null,
              border: Border.all(
                color: _pressed
                    ? colors.primary
                    : colors.outlineVariant.withValues(alpha: 0.8),
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withValues(
                    alpha: _pressed ? 0.05 : 0.14,
                  ),
                  blurRadius: _pressed ? 2 : 8,
                  offset: Offset(0, _pressed ? 1 : 3),
                ),
              ],
            ),
            child: widget.icon != null
                ? Icon(widget.icon, size: s * 0.42, color: fg)
                : Text(
                    widget.label ?? '',
                    style: context.textTheme.titleMedium.copyWith(
                      color: fg,
                      fontWeight: FontWeight.w800,
                      fontSize: s * 0.34,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
