import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';

/// The attribution line of a folder with adapted content (`credit:` in
/// `folders.yaml`), shown under its item list and at the end of its articles.
class CreditNote extends StatelessWidget {
  const CreditNote({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final color = context.colors.onSurfaceVariant;
    return Padding(
      padding: EdgeInsets.only(top: AppSizes.lg.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(CupertinoIcons.info_circle, size: 14.r, color: color),
          AppSizes.xs.horizontalSpace,
          Expanded(
            child: Text(
              text,
              style: context.textTheme.bodySmall.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
