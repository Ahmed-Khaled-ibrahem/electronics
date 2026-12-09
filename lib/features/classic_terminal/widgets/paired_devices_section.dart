import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/section_header.dart';
import '../classic_bluetooth.dart';
import '../models/classic_device.dart';
import 'classic_device_tile.dart';

/// "Paired devices" list (or an empty card) and the button that opens
/// Android's Bluetooth settings to pair a new module.
class PairedDevicesSection extends StatelessWidget {
  const PairedDevicesSection({super.key, required this.devices});

  final List<ClassicDevice> devices;

  void _open(BuildContext context, ClassicDevice device) {
    context.pushNamed(
      AppRoutes.classicSession,
      pathParameters: {'address': device.address},
      queryParameters: {if (device.name.isNotEmpty) 'name': device.name},
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.pairedDevices),
        if (devices.isEmpty)
          AppCard(
            padding: EdgeInsets.all(AppSizes.xl.r),
            child: Column(
              children: [
                Icon(
                  CupertinoIcons.link,
                  size: 40.r,
                  color: colors.outline,
                ).popIn(),
                AppSizes.md.verticalSpace,
                Text(
                  l10n.noPairedDevices,
                  style: context.textTheme.titleMedium,
                ),
                AppSizes.xs.verticalSpace,
                Text(
                  l10n.noPairedDevicesHint,
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodySmall.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          )
        else
          CupertinoListSection.insetGrouped(
            margin: EdgeInsets.zero,
            backgroundColor: colors.surface,
            children: [
              for (final (i, device) in devices.indexed)
                ClassicDeviceTile(
                  key: ValueKey(device.address),
                  device: device,
                  onTap: () => _open(context, device),
                ).slideIn(index: i),
            ],
          ),
        AppSizes.md.verticalSpace,
        CupertinoButton.tinted(
          sizeStyle: CupertinoButtonSize.medium,
          onPressed: ClassicBluetooth.openSettings,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(CupertinoIcons.add_circled, size: 18),
              const SizedBox(width: 6),
              Text(l10n.pairNewDevice),
            ],
          ),
        ),
      ],
    );
  }
}
