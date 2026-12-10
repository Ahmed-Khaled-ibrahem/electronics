import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../constants/app_constants.dart';
import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../models/ref_item_meta.dart';
import 'ref_image.dart';

/// The part's photo at the top of an article: full width on white, tap to
/// zoom. When the photo isn't bundled yet, a quiet placeholder takes its
/// place (debug builds also show the file name to add).
class PartPhoto extends StatelessWidget {
  const PartPhoto({super.key, required this.item});

  final RefItemMeta item;

  @override
  Widget build(BuildContext context) {
    final image = item.image;
    if (image == null) return const SizedBox.shrink();
    final title = item.title.resolve(
      Localizations.localeOf(context).languageCode,
    );

    if (item.imageExists) {
      return Hero(
        tag: HeroTags.partPhoto(item.id),
        child: RefImage(src: image, alt: title),
      );
    }

    final colors = context.colors;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.xl.h,
        horizontal: AppSizes.lg.w,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(CupertinoIcons.photo, size: 40.r, color: colors.outline),
          AppSizes.sm.verticalSpace,
          Text(
            context.l10n.photoComingSoon,
            style: context.textTheme.bodyMedium.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (kDebugMode) ...[
            AppSizes.xxs.verticalSpace,
            Text(
              'assets/reference/$image',
              textDirection: TextDirection.ltr,
              style: context.textTheme.labelSmall.copyWith(
                color: colors.outline,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
