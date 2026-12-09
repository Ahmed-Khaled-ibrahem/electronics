import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/classic_device.dart';

/// A paired-device row: serial modules get the accent icon.
class ClassicDeviceTile extends StatelessWidget {
  const ClassicDeviceTile({
    super.key,
    required this.device,
    required this.onTap,
  });

  final ClassicDevice device;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final serial = device.looksLikeSerialModule;
    return CupertinoListTile(
      onTap: onTap,
      leading: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: serial ? colors.primary : colors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Icon(
          serial
              ? CupertinoIcons.chat_bubble_text_fill
              : CupertinoIcons.bluetooth,
          size: 17,
          color: serial ? CupertinoColors.white : colors.onSurfaceVariant,
        ),
      ),
      title: Text(
        device.name.isEmpty ? context.l10n.unnamedDevice : device.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.bodyLarge,
      ),
      subtitle: Directionality(
        textDirection: TextDirection.ltr,
        child: Text(
          device.address,
          style: monoStyle(size: 12, color: colors.onSurfaceVariant),
        ),
      ),
      trailing: const CupertinoListTileChevron(),
    );
  }
}
