import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/app_sharer.dart';
import '../../../core/utils/launcher.dart';
import '../../../core/widgets/app_card.dart';

/// "Enjoying the app?" card at the end of Home, with Rate (where
/// there is a store page) and Share buttons.
class EnjoyAppCard extends StatelessWidget {
  const EnjoyAppCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final text = context.textTheme;

    return AppCard(
      padding: EdgeInsets.all(AppSizes.lg.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  CupertinoIcons.heart_fill,
                  size: 22.r,
                  color: colors.primary,
                ),
              ).popIn(delay: AppDurations.slow),
              AppSizes.md.horizontalSpace,
              Expanded(
                child: Text(
                  l10n.enjoyAppTitle,
                  style: text.titleMedium.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          AppSizes.sm.verticalSpace,
          Text(
            Launcher.canRateApp
                ? l10n.enjoyAppBody
                : l10n.enjoyAppBodyShareOnly,
            style: text.bodyMedium.copyWith(color: colors.onSurfaceVariant),
          ),
          AppSizes.lg.verticalSpace,
          Row(
            children: [
              if (Launcher.canRateApp) ...[
                Expanded(
                  child: CupertinoButton.filled(
                    sizeStyle: CupertinoButtonSize.medium,
                    onPressed: () => Launcher.openRateApp(l10n),
                    child: _Label(
                      icon: CupertinoIcons.star_fill,
                      text: l10n.rateButton,
                    ),
                  ),
                ),
                AppSizes.sm.horizontalSpace,
              ],
              Expanded(
                // Builder: the share sheet anchors to this button on iPad/macOS.
                child: Builder(
                  builder: (buttonContext) => CupertinoButton.tinted(
                    sizeStyle: CupertinoButtonSize.medium,
                    onPressed: () => AppSharer.shareApp(buttonContext, l10n),
                    child: _Label(
                      icon: CupertinoIcons.square_arrow_up,
                      text: l10n.shareWithFriends,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 6),
        Flexible(
          child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
