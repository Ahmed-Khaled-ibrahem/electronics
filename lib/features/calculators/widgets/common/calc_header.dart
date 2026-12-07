import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../models/calculator_type.dart';
import 'calc_accent.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Title row with a tonal icon badge and an optional formula pill.
class CalcHeader extends StatelessWidget {
  const CalcHeader({super.key, required this.type, this.formula});

  final CalculatorType type;
  final String? formula;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    final l10n = context.l10n;

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(AppSizes.md.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
            color: accent.withValues(alpha: 0.12),
          ),
          child: Icon(type.icon, fill: 1, color: accent, size: 28.r),
        ).popIn(),
        AppSizes.md.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                type.title(l10n),
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                type.description(l10n),
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              if (formula != null) ...[
                AppSizes.xs.verticalSpace,
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.sm.w,
                    vertical: 2.h,
                  ),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                    border: Border.all(color: accent.withValues(alpha: 0.3)),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      formula!,
                      style: monoStyle(size: 13.sp, color: accent),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
