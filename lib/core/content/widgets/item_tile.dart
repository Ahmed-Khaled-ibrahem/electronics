import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../../router/app_routes.dart';
import '../../widgets/pressable_scale.dart';
import '../models/ref_item_meta.dart';
import 'favorite_button.dart';
import 'part_thumbnail.dart';
import 'tag_chip.dart';

/// List row for an item: photo thumbnail (when bundled), title, summary,
/// tags and a favorite toggle.
/// [folderLabel] is shown in search results to say where the item lives.
class ItemTile extends StatelessWidget {
  const ItemTile({super.key, required this.item, this.folderLabel});

  final RefItemMeta item;
  final String? folderLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final lang = Localizations.localeOf(context).languageCode;
    final summary = item.summary.resolve(lang);

    return PressableScale(
      onTap: () => context.pushNamed(
        AppRoutes.contentItem,
        pathParameters: {'itemId': item.id},
      ),
      child: Container(
        padding: EdgeInsetsDirectional.fromSTEB(
          AppSizes.lg.w,
          AppSizes.md.h,
          AppSizes.xs.w,
          AppSizes.md.h,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Row(
          children: [
            if (item.imageExists) ...[
              PartThumbnail(item: item),
              AppSizes.md.horizontalSpace,
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (folderLabel != null)
                    Text(
                      folderLabel!,
                      style: context.textTheme.labelSmall.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  Text(
                    item.title.resolve(lang),
                    style: context.textTheme.titleSmall.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (summary.isNotEmpty) ...[
                    AppSizes.xxs.verticalSpace,
                    Text(
                      summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if (item.tags.isNotEmpty) ...[
                    AppSizes.sm.verticalSpace,
                    Wrap(
                      spacing: AppSizes.xs.w,
                      runSpacing: AppSizes.xs.h,
                      children: [
                        for (final t in item.tags.take(4)) TagChip(label: t),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            FavoriteButton(itemId: item.id),
          ],
        ),
      ),
    );
  }
}
