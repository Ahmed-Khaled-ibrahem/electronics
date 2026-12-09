import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../animations/app_animations.dart';
import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../../widgets/app_card.dart';

/// Card explaining why scanning can't run (Bluetooth off, permission
/// missing, unsupported) with one action to fix it.
class BluetoothStateView extends StatelessWidget {
  const BluetoothStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      padding: EdgeInsets.all(AppSizes.xl.r),
      child: Column(
        children: [
          Icon(icon, size: 44.r, color: colors.primary).popIn(),
          AppSizes.md.verticalSpace,
          Text(
            title,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium,
          ),
          AppSizes.xs.verticalSpace,
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (actionLabel != null) ...[
            AppSizes.lg.verticalSpace,
            CupertinoButton.filled(
              sizeStyle: CupertinoButtonSize.medium,
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
