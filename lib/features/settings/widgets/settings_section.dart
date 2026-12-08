import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';

/// iOS "inset grouped" list section with a small header, like the system
/// Settings app.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    super.key,
    required this.header,
    required this.children,
  });

  final String header;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return CupertinoListSection.insetGrouped(
      margin: EdgeInsets.zero,
      backgroundColor: context.colors.surface,
      header: Text(
        header,
        style: context.textTheme.bodySmall.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
      children: children,
    );
  }
}
