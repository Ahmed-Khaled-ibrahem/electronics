import 'package:cupertino_ui/cupertino_ui.dart';

import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

/// Shortcuts used throughout the UI layer.
extension BuildContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  AppThemeData get theme => AppTheme.of(this);
  AppScheme get colors => theme.colors;
  AppTextTheme get textTheme => theme.textTheme;
  AppColors get appColors => theme.appColors;

  bool get isDark => colors.brightness == Brightness.dark;
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
}
