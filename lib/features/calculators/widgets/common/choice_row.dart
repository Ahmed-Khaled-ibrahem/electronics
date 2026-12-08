import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/pressable_scale.dart';
import 'calc_accent.dart';

typedef Choice<T> = ({T value, String label, Color? dot});

/// Horizontally scrolling chips with an animated selected state and an
/// optional colored dot (LED colors, band colors...).
class ChoiceRow<T> extends StatelessWidget {
  const ChoiceRow({
    super.key,
    required this.choices,
    required this.selected,
    required this.onChanged,
  });

  final List<Choice<T>> choices;
  final T? selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    final colors = context.colors;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (final (i, c) in choices.indexed) ...[
            if (i > 0) AppSizes.sm.horizontalSpace,
            PressableScale(
              onTap: () => onChanged(c.value),
              child: AnimatedContainer(
                duration: AppDurations.normal,
                curve: AppCurves.standard,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.md.w,
                  vertical: AppSizes.sm.h,
                ),
                decoration: BoxDecoration(
                  color: c.value == selected
                      ? accent.withValues(alpha: 0.16)
                      : colors.surfaceContainerHighest.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                  border: Border.all(
                    color: c.value == selected
                        ? accent
                        : const Color(0x00000000),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (c.dot != null) ...[
                      AnimatedContainer(
                        duration: AppDurations.normal,
                        width: 14.r,
                        height: 14.r,
                        decoration: BoxDecoration(
                          color: c.dot,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: colors.outline.withValues(alpha: 0.4),
                          ),
                          boxShadow: c.value == selected
                              ? [
                                  BoxShadow(
                                    color: c.dot!.withValues(alpha: 0.7),
                                    blurRadius: 8,
                                  ),
                                ]
                              : const [],
                        ),
                      ),
                      AppSizes.xs.horizontalSpace,
                    ],
                    Text(
                      c.label,
                      style: context.textTheme.labelLarge.copyWith(
                        color: c.value == selected
                            ? accent
                            : colors.onSurfaceVariant,
                        fontWeight: c.value == selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
