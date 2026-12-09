import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../animations/app_animations.dart';
import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';

/// Placeholder shown before the first message.
class TerminalEmpty extends StatelessWidget {
  const TerminalEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSizes.xl.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.chat_bubble_2,
              size: 52.r,
              color: colors.outline,
            ).popIn(),
            AppSizes.md.verticalSpace,
            Text(
              context.l10n.terminalEmptyTitle,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
            AppSizes.xs.verticalSpace,
            Text(
              context.l10n.terminalEmptyHint,
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
