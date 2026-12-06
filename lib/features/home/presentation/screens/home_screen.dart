import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/async_value_view.dart';
import '../../domain/tool_category.dart';
import '../providers/home_providers.dart';
import '../widgets/category_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final columns = responsiveValue(context, mobile: 1, tablet: 2, desktop: 3);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(toolCategoriesProvider.future),
        child: ListView(
          padding: EdgeInsets.all(AppSizes.lg.r),
          children: [
            Text(
              l10n.homeGreeting,
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ).fadeSlideIn(),
            AppSizes.xs.verticalSpace,
            Text(
              l10n.homeSubtitle,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ).fadeSlideIn(index: 1),
            AppSizes.xl.verticalSpace,
            AsyncValueView(
              value: ref.watch(toolCategoriesProvider),
              skeletonData: ToolCategory.placeholders,
              onRetry: () => ref.invalidate(toolCategoriesProvider),
              builder: (categories) => GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisSpacing: AppSizes.md.h,
                  crossAxisSpacing: AppSizes.md.w,
                  mainAxisExtent: 96.h.clamp(88, 120),
                ),
                itemBuilder: (context, i) => CategoryCard(
                  category: categories[i],
                  onTap: () => AppToast.info(l10n.comingSoon),
                ).fadeSlideIn(index: i),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
