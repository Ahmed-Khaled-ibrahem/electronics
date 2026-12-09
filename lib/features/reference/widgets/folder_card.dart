import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../models/ref_folder.dart';
import 'ref_icons.dart';
import '../../../core/widgets/app_card.dart';

/// Grid card for a folder: icon, title,
/// description and item count.
class FolderCard extends StatelessWidget {
  const FolderCard({super.key, required this.folder, required this.count});

  final RefFolder folder;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final lang = Localizations.localeOf(context).languageCode;

    return PressableScale(
      onTap: () => context.pushNamed(
        AppRoutes.referenceFolder,
        pathParameters: {'folderId': folder.id},
      ),
      child: AppCard(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.md.r),
          // spaceBetween (not a Spacer) pins the count to the bottom when the
          // grid stretches the card, and still measures at unbounded height.
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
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
                      const Spacer(),
                      Icon(
                        context.isRtl
                            ? CupertinoIcons.chevron_left
                            : CupertinoIcons.chevron_right,
                        size: 16,
                        color: colors.outline,
                      ),
                    ],
                  ),
                  AppSizes.md.verticalSpace,
                  Text(
                    folder.title.resolve(lang),
                    style: context.textTheme.titleSmall,
                  ),
                  AppSizes.xxs.verticalSpace,
                  Text(
                    folder.description.resolve(lang),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(top: AppSizes.sm.r),
                child: Text(
                  context.l10n.itemsCount(count),
                  style: context.textTheme.labelMedium.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
