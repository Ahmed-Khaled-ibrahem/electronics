import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../animations/app_animations.dart';
import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../../router/app_routes.dart';
import '../../utils/responsive.dart';
import '../../widgets/pressable_scale.dart';
import '../../widgets/section_header.dart';
import '../models/reference_index.dart';
import '../content_providers.dart';

/// Favorite items of one [section] as a wrap of chips; hidden when none.
class FavoritesStrip extends ConsumerWidget {
  const FavoritesStrip({super.key, required this.index, required this.section});

  final ReferenceIndex index;
  final String section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ids = ref.watch(referenceFavoritesProvider);
    final items = [
      for (final id in ids)
        if (index.sectionOf(id) == section) ?index.items[id],
    ];
    final lang = Localizations.localeOf(context).languageCode;
    final padding = pageHorizontalPadding(context);

    return AnimatedSize(
      duration: AppDurations.normal,
      curve: AppCurves.standard,
      alignment: AlignmentDirectional.topStart,
      child: items.isEmpty
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: EdgeInsets.fromLTRB(padding, 0, padding, AppSizes.lg.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(title: context.l10n.favorites),
                  Wrap(
                    spacing: AppSizes.sm.w,
                    runSpacing: AppSizes.sm.h,
                    children: [
                      for (final (i, item) in items.indexed)
                        PressableScale(
                          key: ValueKey(item.id),
                          onTap: () => context.pushNamed(
                            AppRoutes.contentItem,
                            pathParameters: {'itemId': item.id},
                          ),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSizes.md.w,
                              vertical: AppSizes.sm.h,
                            ),
                            decoration: BoxDecoration(
                              color: context.colors.primary.withValues(
                                alpha: 0.08,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppSizes.radiusFull,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  CupertinoIcons.star,
                                  fill: 1,
                                  size: AppSizes.iconSm.r,
                                  color: context.colors.primary,
                                ),
                                AppSizes.xs.horizontalSpace,
                                Text(
                                  item.title.resolve(lang),
                                  style: context.textTheme.labelMedium,
                                ),
                              ],
                            ),
                          ),
                        ).popIn(delay: AppDurations.stagger * i.clamp(0, 8)),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
