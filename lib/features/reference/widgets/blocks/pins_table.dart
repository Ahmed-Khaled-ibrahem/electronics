import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../models/ref_block.dart';

/// "Pin → function" table from a ```pins block.
class PinsTable extends StatelessWidget {
  const PinsTable({super.key, required this.block});

  final PinsBlock block;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final headerStyle = context.textTheme.labelMedium.copyWith(
      color: colors.onSurfaceVariant,
      fontWeight: FontWeight.w700,
    );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          Container(
            color: colors.surfaceContainerHigh,
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.md.w,
              vertical: AppSizes.sm.h,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 110.w,
                  child: Text(l10n.pinColumn, style: headerStyle),
                ),
                Expanded(child: Text(l10n.functionColumn, style: headerStyle)),
              ],
            ),
          ),
          for (final (i, pin) in block.pins.indexed)
            Container(
              color: i.isOdd ? colors.surfaceContainerLow : null,
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.md.w,
                vertical: AppSizes.sm.h,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 110.w,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizes.sm.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusSm.r,
                          ),
                        ),
                        child: Text(
                          pin.name,
                          textDirection: TextDirection.ltr,
                          style: monoStyle(size: 14.sp, color: colors.primary),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      pin.description,
                      style: context.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
