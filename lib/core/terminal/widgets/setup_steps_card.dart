import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../../router/app_routes.dart';
import '../../widgets/app_card.dart';

/// "How to connect" card: numbered steps and a button that opens the full
/// setup article in Reference ([guideItemId]).
class SetupStepsCard extends StatelessWidget {
  const SetupStepsCard({
    super.key,
    required this.steps,
    required this.guideItemId,
  });

  final List<String> steps;
  final String guideItemId;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.textTheme;
    return AppCard(
      padding: EdgeInsets.all(AppSizes.lg.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.howToConnect, style: text.titleMedium),
          AppSizes.md.verticalSpace,
          for (final (i, step) in steps.indexed)
            Padding(
              padding: EdgeInsets.only(bottom: AppSizes.sm.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${i + 1}',
                      style: text.labelSmall.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  AppSizes.md.horizontalSpace,
                  Expanded(child: Text(step, style: text.bodyMedium)),
                ],
              ),
            ),
          AppSizes.xs.verticalSpace,
          CupertinoButton.tinted(
            sizeStyle: CupertinoButtonSize.medium,
            onPressed: () => context.pushNamed(
              AppRoutes.referenceItem,
              pathParameters: {'itemId': guideItemId},
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(CupertinoIcons.book, size: 18),
                const SizedBox(width: 6),
                Text(context.l10n.setupGuide),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
