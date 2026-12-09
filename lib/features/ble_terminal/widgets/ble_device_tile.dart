import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:universal_ble/universal_ble.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../ble_providers.dart';
import 'signal_bars.dart';

/// A scan result row: icon, name, id, UART badge, signal and RSSI.
class BleDeviceTile extends StatelessWidget {
  const BleDeviceTile({super.key, required this.device, required this.onTap});

  final BleDevice device;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final name = device.name;
    final uart = advertisesUart(device);

    return CupertinoListTile(
      onTap: onTap,
      leading: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: uart ? colors.primary : colors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Icon(
          uart
              ? CupertinoIcons.chat_bubble_text_fill
              : CupertinoIcons.bluetooth,
          size: 17,
          color: uart ? CupertinoColors.white : colors.onSurfaceVariant,
        ),
      ),
      title: Row(
        children: [
          Flexible(
            child: Text(
              (name == null || name.isEmpty)
                  ? context.l10n.unnamedDevice
                  : name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodyLarge,
            ),
          ),
          if (uart) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                border: Border.all(color: colors.primary),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                context.l10n.uartBadge,
                style: context.textTheme.labelSmall.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ],
      ),
      subtitle: Directionality(
        textDirection: TextDirection.ltr,
        child: Text(
          device.deviceId,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: monoStyle(size: 12, color: colors.onSurfaceVariant),
        ),
      ),
      additionalInfo: device.rssi == null
          ? null
          : Text(
              '${device.rssi}',
              style: monoStyle(size: 12, color: colors.onSurfaceVariant),
            ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SignalBars(rssi: device.rssi),
          const SizedBox(width: 6),
          const CupertinoListTileChevron(),
        ],
      ),
    );
  }
}
