import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import 'calc_accent.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'si_controller.dart';

/// Numeric input with a tappable SI-prefix + unit pill (e.g. "kΩ").
///
/// [highlighted] marks a value that was calculated rather than typed: the
/// field glows and shows a small badge.
class ValueField extends StatelessWidget {
  const ValueField({
    super.key,
    required this.controller,
    required this.unit,
    this.label,
    this.onChanged,
    this.highlighted = false,
    this.color,
    this.allowNegative = false,
  });

  final SiController controller;
  final String unit;
  final String? label;
  final VoidCallback? onChanged;
  final bool highlighted;
  final Color? color;
  final bool allowNegative;

  @override
  Widget build(BuildContext context) {
    final accent = color ?? CalcAccent.of(context);
    final colors = context.colors;
    final l10n = context.l10n;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final invalid = controller.isInvalid;
        final borderColor = invalid
            ? colors.error
            : highlighted
            ? accent
            : colors.outlineVariant.withValues(alpha: 0.7);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (label != null || highlighted)
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: AppSizes.xs.w,
                  bottom: AppSizes.xs.h,
                ),
                child: Row(
                  children: [
                    if (label != null)
                      Flexible(
                        child: Text(
                          label!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.labelMedium.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    AnimatedSwitcher(
                      duration: AppDurations.normal,
                      transitionBuilder: (child, a) =>
                          ScaleTransition(scale: a, child: child),
                      child: highlighted
                          ? Padding(
                              key: const ValueKey(true),
                              padding: EdgeInsetsDirectional.only(
                                start: AppSizes.xs.w,
                              ),
                              child: Icon(
                                CupertinoIcons.sparkles,
                                size: 14.r,
                                color: accent,
                                fill: 1,
                              ),
                            )
                          : const SizedBox.shrink(key: ValueKey(false)),
                    ),
                  ],
                ),
              ),
            AnimatedContainer(
              duration: AppDurations.normal,
              curve: AppCurves.standard,
              decoration: BoxDecoration(
                color: highlighted
                    ? accent.withValues(alpha: 0.12)
                    : colors.surfaceContainerHighest.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
                border: Border.all(
                  color: borderColor,
                  width: highlighted || invalid ? 1.6 : 1,
                ),
                boxShadow: highlighted
                    ? [
                        BoxShadow(
                          color: accent.withValues(alpha: 0.25),
                          blurRadius: 14,
                        ),
                      ]
                    : const [],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CupertinoTextField(
                      controller: controller.text,
                      onChanged: (_) => onChanged?.call(),
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                        signed: allowNegative,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[0-9.,\-pnuµmRrkKMGT]'),
                        ),
                      ],
                      style: digitalStyle(
                        size: 17.sp,
                        color: colors.onSurface,
                        weight: FontWeight.w600,
                      ),
                      cursorColor: accent,
                      placeholder: '0',
                      placeholderStyle: digitalStyle(
                        size: 17.sp,
                        color: colors.outline,
                        weight: FontWeight.w400,
                      ),
                      decoration: null,
                      padding: EdgeInsetsDirectional.fromSTEB(
                        AppSizes.lg.w,
                        AppSizes.md.h,
                        AppSizes.sm.w,
                        AppSizes.md.h,
                      ),
                    ),
                  ),
                  _PrefixButton(
                    controller: controller,
                    unit: unit,
                    accent: accent,
                    onChanged: onChanged,
                  ),
                ],
              ),
            ),
            AnimatedSize(
              duration: AppDurations.fast,
              child: invalid
                  ? Padding(
                      padding: EdgeInsetsDirectional.only(
                        start: AppSizes.xs.w,
                        top: AppSizes.xs.h,
                      ),
                      child: Text(
                        l10n.invalidInput,
                        style: context.textTheme.labelSmall.copyWith(
                          color: colors.error,
                        ),
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        );
      },
    );
  }
}

class _PrefixButton extends StatelessWidget {
  const _PrefixButton({
    required this.controller,
    required this.unit,
    required this.accent,
    this.onChanged,
  });

  final SiController controller;
  final String unit;
  final Color accent;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final pill = Container(
      margin: EdgeInsetsDirectional.only(end: AppSizes.sm.w),
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.md.w,
        vertical: AppSizes.sm.h,
      ),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSizes.radiusMd.r),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: AppDurations.fast,
              transitionBuilder: (child, a) => FadeTransition(
                opacity: a,
                child: SlideTransition(
                  position: Tween(
                    begin: const Offset(0, 0.4),
                    end: Offset.zero,
                  ).animate(a),
                  child: child,
                ),
              ),
              child: Text(
                '${controller.prefix.symbol}$unit',
                key: ValueKey(controller.prefix),
                style: context.textTheme.labelLarge.copyWith(
                  color: accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (controller.prefixes.length > 1)
              Icon(
                CupertinoIcons.chevron_up_chevron_down,
                size: 16.r,
                color: accent,
              ),
          ],
        ),
      ),
    );

    if (controller.prefixes.length <= 1) return pill;

    // Native iOS pull-down menu with the available SI prefixes.
    return CupertinoMenuAnchor(
      menuChildren: [
        for (final p in controller.prefixes)
          CupertinoMenuItem(
            onPressed: () {
              controller.prefix = p;
              onChanged?.call();
            },
            trailing: p == controller.prefix
                ? Icon(CupertinoIcons.checkmark_alt, size: 18, color: accent)
                : null,
            child: Text(
              '${p.symbol}$unit',
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontWeight: p == controller.prefix
                    ? FontWeight.w700
                    : FontWeight.w400,
                color: p == controller.prefix ? accent : null,
              ),
            ),
          ),
      ],
      builder: (context, menu, _) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => menu.isOpen ? menu.close() : menu.open(),
        child: pill,
      ),
    );
  }
}
