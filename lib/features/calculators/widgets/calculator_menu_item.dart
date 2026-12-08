import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../models/calculator_type.dart';

/// One row of the calculator pull-down menu: icon, title, short description,
/// and a check mark on the current calculator.
///
/// Returns a [CupertinoMenuItem] directly (not a wrapper widget) so the menu
/// can lay out its leading column and separators natively.
CupertinoMenuItem calculatorMenuItem(
  BuildContext context, {
  required CalculatorType type,
  required bool selected,
  required VoidCallback onTap,
}) {
  final colors = context.colors;
  final l10n = context.l10n;
  return CupertinoMenuItem(
    onPressed: onTap,
    leading: Icon(
      type.icon,
      size: 20,
      color: selected ? colors.primary : colors.onSurface,
    ),
    trailing: selected
        ? Icon(CupertinoIcons.checkmark_alt, size: 18, color: colors.primary)
        : null,
    subtitle: Text(
      type.description(l10n),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
    child: Text(
      type.title(l10n),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
        color: selected ? colors.primary : null,
      ),
    ),
  );
}
