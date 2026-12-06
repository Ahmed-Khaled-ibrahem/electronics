import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/section_header.dart';

class FeaturesHeader extends StatelessWidget {
  const FeaturesHeader({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return SectionHeader(
      title: context.l10n.featuresTitle,
      trailing: count == 0
          ? null
          : Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.sm.w,
                vertical: AppSizes.xxs.h,
              ),
              decoration: BoxDecoration(
                color: context.colors.secondaryContainer,
                borderRadius: BorderRadius.circular(AppSizes.radiusFull),
              ),
              child: Text(
                '$count',
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colors.onSecondaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ).popIn(delay: AppDurations.normal),
    ).fadeSlideIn(index: 4);
  }
}
