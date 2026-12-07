import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../models/ref_folder.dart';
import 'ref_icons.dart';

/// Grid card for a folder: icon (shared Hero with the folder screen), title,
/// description and item count.
class FolderCard extends StatelessWidget {
  const FolderCard({super.key, required this.folder, required this.count});

  final RefFolder folder;
  final int count;

  static String heroTag(String id) => 'ref-folder-$id';

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final lang = Localizations.localeOf(context).languageCode;

    return PressableScale(
      onTap: () => context.pushNamed(
        AppRoutes.referenceFolder,
        pathParameters: {'folderId': folder.id},
      ),
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: EdgeInsets.all(AppSizes.md.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Hero(
                    tag: heroTag(folder.id),
                    child: Container(
                      padding: EdgeInsets.all(AppSizes.sm.r),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(
                          AppSizes.radiusMd.r,
                        ),
                      ),
                      child: Icon(
                        refIcon(folder.icon),
                        fill: 1,
                        size: AppSizes.iconMd.r,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    context.isRtl
                        ? Symbols.chevron_left_rounded
                        : Symbols.chevron_right_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
              const Spacer(),
              Text(
                folder.title.resolve(lang),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              AppSizes.xxs.verticalSpace,
              Text(
                folder.description.resolve(lang),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              AppSizes.sm.verticalSpace,
              Text(
                context.l10n.itemsCount(count),
                style: context.textTheme.labelMedium?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
