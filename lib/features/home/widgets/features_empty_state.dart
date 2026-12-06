import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';

/// Shown while the features grid has no entries yet.
class FeaturesEmptyState extends StatelessWidget {
  const FeaturesEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.xl.w,
        vertical: AppSizes.xxl.h,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSizes.radiusXl.r),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Column(
        children: [
          Container(
                padding: EdgeInsets.all(AppSizes.lg.r),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Symbols.widgets_rounded,
                  fill: 1,
                  size: 36.r,
                  color: colors.onSecondaryContainer,
                ),
              )
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scaleXY(
                begin: 1,
                end: 1.08,
                duration: 1200.ms,
                curve: Curves.easeInOutSine,
              ),
          AppSizes.lg.verticalSpace,
          Text(
            context.l10n.featuresEmptyTitle,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          AppSizes.xs.verticalSpace,
          Text(
            context.l10n.featuresEmptySubtitle,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    ).fadeSlideIn(index: 5);
  }
}
