import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/mqtt_device.dart';

/// A saved board: name (or MAC) over its MAC address.
class MqttDeviceTile extends StatelessWidget {
  const MqttDeviceTile({super.key, required this.device, required this.onTap});

  final MqttDevice device;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return CupertinoListTile(
      onTap: onTap,
      leading: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(7),
        ),
        child: const Icon(
          CupertinoIcons.cloud_fill,
          size: 17,
          color: CupertinoColors.white,
        ),
      ),
      title: Text(
        device.displayName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.bodyLarge,
      ),
      subtitle: device.name.isEmpty
          ? null
          : Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                device.formattedMac,
                style: monoStyle(size: 12, color: colors.onSurfaceVariant),
              ),
            ),
      trailing: const CupertinoListTileChevron(),
    );
  }
}
