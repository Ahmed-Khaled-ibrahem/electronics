import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/tool_category.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category, this.onTap});

  final ToolCategory category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (
      IconData icon,
      String title,
      String description,
    ) = switch (category.type) {
      ToolCategoryType.calculators => (
        Symbols.calculate_rounded,
        l10n.categoryCalculators,
        l10n.categoryCalculatorsDesc,
      ),
      ToolCategoryType.reference => (
        Symbols.menu_book_rounded,
        l10n.categoryReference,
        l10n.categoryReferenceDesc,
      ),
      ToolCategoryType.learning => (
        Symbols.school_rounded,
        l10n.categoryLearning,
        l10n.categoryLearningDesc,
      ),
      ToolCategoryType.tools => (
        Symbols.build_rounded,
        l10n.categoryTools,
        l10n.categoryToolsDesc,
      ),
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSizes.lg.r),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppSizes.md.r),
                decoration: BoxDecoration(
                  color: context.colors.primaryContainer,
                  borderRadius: BorderRadius.circular(AppSizes.radiusMd.r),
                ),
                child: Icon(
                  icon,
                  fill: 1,
                  size: AppSizes.iconMd.r,
                  color: context.colors.onPrimaryContainer,
                ),
              ),
              AppSizes.lg.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    AppSizes.xxs.verticalSpace,
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              AppSizes.sm.horizontalSpace,
              Icon(
                context.isRtl
                    ? Symbols.chevron_left_rounded
                    : Symbols.chevron_right_rounded,
                color: context.colors.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
