import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'calc_accent.dart';

/// The calculator's formula as a small pill at the top of its page.
/// (Name and icon are shown by the selector, so they are not repeated here.)
class CalcHeader extends StatelessWidget {
  const CalcHeader({super.key, required this.formula});

  final String formula;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.md.w,
          vertical: AppSizes.xs.h,
        ),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Text(
            formula,
            style: monoStyle(size: 14.sp, color: accent),
          ),
        ),
      ),
    );
  }
}
