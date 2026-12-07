import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../../core/widgets/section_header.dart';
import '../models/reference_index.dart';
import '../reference_providers.dart';

/// Favorite items as a wrap of chips; hidden when there are none.
class FavoritesStrip extends ConsumerWidget {
  const FavoritesStrip({super.key, required this.index});

  final ReferenceIndex index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ids = ref.watch(referenceFavoritesProvider);
    final items = [for (final id in ids) ?index.items[id]];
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
                            AppRoutes.referenceItem,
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
                                  Symbols.star_rounded,
                                  fill: 1,
                                  size: AppSizes.iconSm.r,
                                  color: context.colors.primary,
                                ),
                                AppSizes.xs.horizontalSpace,
                                Text(
                                  item.title.resolve(lang),
                                  style: context.textTheme.labelLarge,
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
