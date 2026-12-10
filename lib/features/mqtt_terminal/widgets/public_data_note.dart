import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/app_card.dart';

/// Warning that MQTT traffic goes through a public broker, unencrypted and
/// readable by anyone who knows the board's MAC address.
class PublicDataNote extends StatelessWidget {
  const PublicDataNote({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final warning = context.appColors.warning;
    return AppCard(
      padding: EdgeInsets.all(AppSizes.lg.r),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(CupertinoIcons.lock_open_fill, color: warning, size: 22),
          AppSizes.md.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.mqttPublicTitle,
                  style: context.textTheme.titleMedium,
                ),
                AppSizes.xs.verticalSpace,
                Text(
                  l10n.mqttPublicBody,
                  style: context.textTheme.bodySmall.copyWith(
                    color: context.colors.onSurfaceVariant,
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
