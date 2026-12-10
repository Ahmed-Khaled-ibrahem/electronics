import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/pressable_scale.dart';
import 'calc_accent.dart';

/// Labeled whole-number stepper: − value +, with the value rolling as it
/// changes.
class CountStepper extends StatelessWidget {
  const CountStepper({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 99,
  });

  final String label;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: context.textTheme.bodyMedium.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
        _StepButton(
          icon: CupertinoIcons.minus,
          tooltip: context.l10n.decrease,
          onTap: value > min ? () => onChanged(value - 1) : null,
        ),
        SizedBox(
          width: 48.w,
          child: AnimatedSwitcher(
            duration: AppDurations.normal,
            transitionBuilder: (child, a) =>
                ScaleTransition(scale: a, child: child),
            child: Text(
              '$value',
              key: ValueKey(value),
              textAlign: TextAlign.center,
              style: digitalStyle(size: 20.sp, color: accent),
            ),
          ),
        ),
        _StepButton(
          icon: CupertinoIcons.plus,
          tooltip: context.l10n.increase,
          onTap: value < max ? () => onChanged(value + 1) : null,
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.tooltip, this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final accent = CalcAccent.of(context);
    return Semantics(
      button: true,
      enabled: enabled,
      label: tooltip,
      child: PressableScale(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppDurations.normal,
          width: 36.r,
          height: 36.r,
          decoration: BoxDecoration(
            color: enabled
                ? accent.withValues(alpha: 0.14)
                : context.colors.surfaceContainerHighest.withValues(alpha: 0.5),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 18.r,
            color: enabled ? accent : context.colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
