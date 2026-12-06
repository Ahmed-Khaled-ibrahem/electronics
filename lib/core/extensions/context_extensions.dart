import 'package:material_ui/material_ui.dart';

import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';

/// Shortcuts used throughout the UI layer.
extension BuildContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
  AppColors get appColors => theme.extension<AppColors>()!;

  bool get isDark => theme.brightness == Brightness.dark;
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
}
