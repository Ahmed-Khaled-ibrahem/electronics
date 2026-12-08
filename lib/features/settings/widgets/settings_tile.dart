import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import 'settings_icon.dart';

/// An iOS settings row: tinted icon, title, optional subtitle, trailing icon.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailingIcon,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final IconData? trailingIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return CupertinoListTile(
      onTap: onTap,
      leading: SettingsIcon(icon: icon),
      title: Text(title, style: context.textTheme.bodyLarge),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle!,
              style: context.textTheme.bodySmall.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
      trailing: trailingIcon == null
          ? const CupertinoListTileChevron()
          : Icon(trailingIcon, size: 18, color: colors.outline),
    );
  }
}
