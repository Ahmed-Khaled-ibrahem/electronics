import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/pressable_scale.dart';

typedef SelectorOption<T> = ({T value, IconData icon, String label});

/// A row of equally sized option cards with an animated selected state.
/// Used for theme and language selection.
class OptionSelector<T> extends StatelessWidget {
  const OptionSelector({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<SelectorOption<T>> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (i, option) in options.indexed) ...[
          if (i > 0) AppSizes.sm.horizontalSpace,
          Expanded(
            child: _OptionCard(
              option: option,
              selected: option.value == selected,
              onTap: () => onSelected(option.value),
            ),
          ),
        ],
      ],
    );
  }
}

class _OptionCard<T> extends StatelessWidget {
  const _OptionCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final SelectorOption<T> option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = selected ? colors.onPrimaryContainer : colors.onSurfaceVariant;

    return Semantics(
      selected: selected,
      button: true,
      label: option.label,
      child: PressableScale(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppDurations.normal,
          curve: AppCurves.standard,
          padding: EdgeInsets.symmetric(
            vertical: AppSizes.lg.h,
            horizontal: AppSizes.xs.w,
          ),
          decoration: BoxDecoration(
            color: selected
                ? colors.primaryContainer
                : colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
            border: Border.all(
              color: selected
                  ? colors.primary
                  : colors.outlineVariant.withValues(alpha: 0.6),
              width: selected ? 2 : 1,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedScale(
                    scale: selected ? 1.15 : 1,
                    duration: AppDurations.normal,
                    curve: AppCurves.emphasized,
                    child: Icon(option.icon, fill: selected ? 1 : 0, color: fg),
                  ),
                  AppSizes.sm.verticalSpace,
                  AnimatedDefaultTextStyle(
                    duration: AppDurations.normal,
                    style: context.textTheme.labelLarge!.copyWith(
                      color: fg,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                    child: Text(
                      option.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              PositionedDirectional(
                top: -AppSizes.sm.h,
                end: 0,
                child: AnimatedSwitcher(
                  duration: AppDurations.normal,
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: selected
                      ? Icon(
                          Symbols.check_circle_rounded,
                          key: const ValueKey(true),
                          fill: 1,
                          size: AppSizes.iconSm.r,
                          color: colors.primary,
                        )
                      : const SizedBox.shrink(key: ValueKey(false)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
