import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';

/// Unified full-area error state with an optional retry button.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, this.message, this.onRetry});

  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSizes.xl.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.exclamationmark_circle_fill,
              size: 56.r,
              color: context.colors.error,
            ).popIn(),
            AppSizes.lg.verticalSpace,
            Text(
              message ?? context.l10n.errorGeneric,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
            if (onRetry != null) ...[
              AppSizes.xl.verticalSpace,
              CupertinoButton.filled(
                onPressed: onRetry,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(CupertinoIcons.arrow_clockwise, size: 18),
                    AppSizes.sm.horizontalSpace,
                    Text(context.l10n.retry),
                  ],
                ),
              ),
            ],
          ],
        ).slideIn(),
      ),
    );
  }
}
