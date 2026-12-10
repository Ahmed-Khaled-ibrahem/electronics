import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:universal_ble/universal_ble.dart';

import '../../animations/app_animations.dart';
import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_icon_button.dart';
import '../../widgets/section_header.dart';
import '../ble_providers.dart';
import 'ble_device_tile.dart';

/// "Nearby devices" header (with the unnamed-devices filter) and the
/// grouped list of scan results. UART devices first, then named ones.
/// Tapping a device stops the scan and calls [onOpen].
class BleDeviceSection extends ConsumerWidget {
  const BleDeviceSection({super.key, required this.onOpen});

  final void Function(BleDevice device) onOpen;

  void _open(WidgetRef ref, BleDevice device) {
    ref.read(bleScanProvider.notifier).stop();
    onOpen(device);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scan = ref.watch(bleScanProvider);
    final colors = context.colors;
    final l10n = context.l10n;

    int rank(BleDevice d) => advertisesUart(d)
        ? 0
        : (d.name ?? '').isNotEmpty
        ? 1
        : 2;
    final devices = [
      for (final d in scan.devices)
        if (scan.showUnnamed || (d.name ?? '').isNotEmpty || advertisesUart(d))
          d,
    ];
    // Stable sort keeps first-seen order inside each group.
    final indexed = devices.indexed.toList()
      ..sort((a, b) {
        final byRank = rank(a.$2).compareTo(rank(b.$2));
        return byRank != 0 ? byRank : a.$1.compareTo(b.$1);
      });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: l10n.nearbyDevices,
          trailing: AppIconButton(
            icon: Icon(
              scan.showUnnamed
                  ? CupertinoIcons.line_horizontal_3_decrease_circle
                  : CupertinoIcons.line_horizontal_3_decrease_circle_fill,
            ),
            semanticLabel: scan.showUnnamed
                ? l10n.hideUnnamed
                : l10n.showUnnamed,
            onPressed: ref.read(bleScanProvider.notifier).toggleUnnamed,
          ),
        ),
        if (indexed.isEmpty)
          AppCard(
            padding: EdgeInsets.all(AppSizes.xl.r),
            child: Column(
              children: [
                if (scan.scanning) ...[
                  const CupertinoActivityIndicator(),
                  AppSizes.md.verticalSpace,
                  Text(l10n.scanning, style: context.textTheme.bodyMedium),
                ] else ...[
                  Icon(
                    CupertinoIcons.antenna_radiowaves_left_right,
                    size: 40.r,
                    color: colors.outline,
                  ).popIn(),
                  AppSizes.md.verticalSpace,
                  Text(
                    l10n.noDevicesFound,
                    style: context.textTheme.titleMedium,
                  ),
                  AppSizes.xs.verticalSpace,
                  Text(
                    l10n.noDevicesHint,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          )
        else
          CupertinoListSection.insetGrouped(
            margin: EdgeInsets.zero,
            backgroundColor: colors.surface,
            children: [
              for (final (i, device) in indexed)
                BleDeviceTile(
                  key: ValueKey(device.deviceId),
                  device: device,
                  onTap: () => _open(ref, device),
                ).slideIn(index: i),
            ],
          ),
      ],
    );
  }
}
