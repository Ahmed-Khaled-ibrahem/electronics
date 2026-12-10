import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../constants/app_constants.dart';
import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../data/reference_repository.dart';
import '../models/ref_item_meta.dart';

/// Small square photo of a part at the start of its list row. Flies into
/// the article's photo (shared [Hero]). Decoded at thumbnail size.
class PartThumbnail extends StatelessWidget {
  const PartThumbnail({super.key, required this.item});

  final RefItemMeta item;

  @override
  Widget build(BuildContext context) {
    final size = 56.r;
    final pixels = (size * MediaQuery.devicePixelRatioOf(context)).round();
    return Hero(
      tag: HeroTags.partPhoto(item.id),
      child: Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        padding: EdgeInsets.all(AppSizes.xxs.r),
        decoration: BoxDecoration(
          color: CupertinoColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusMd.r),
          border: Border.all(color: context.colors.outlineVariant),
        ),
        child: Image.asset(
          '${ReferenceRepository.root}/${item.image}',
          fit: BoxFit.contain,
          cacheWidth: pixels,
          errorBuilder: (_, _, _) =>
              Icon(CupertinoIcons.photo, color: context.colors.outline),
        ),
      ),
    );
  }
}
