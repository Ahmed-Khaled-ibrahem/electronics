import 'package:cupertino_ui/cupertino_ui.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Everything visual for one brightness + language: iOS color roles, text
/// styles, semantic colors, and the matching [CupertinoThemeData].
///
/// Must be built inside `ScreenUtilInit` (text sizes use ScreenUtil).
@immutable
class AppThemeData {
  const AppThemeData._(
    this.colors,
    this.textTheme,
    this.appColors,
    this.cupertino,
  );

  factory AppThemeData.build(Brightness brightness, String languageCode) {
    final colors = brightness == Brightness.dark
        ? AppScheme.dark
        : AppScheme.light;
    final text = AppTextTheme.build(
      languageCode: languageCode,
      color: colors.onSurface,
    );
    final cupertino = CupertinoThemeData(
      brightness: brightness,
      primaryColor: colors.primary,
      primaryContrastingColor: colors.onPrimary,
      scaffoldBackgroundColor: colors.surface,
      barBackgroundColor: colors.bar,
      textTheme: CupertinoTextThemeData(
        primaryColor: colors.primary,
        textStyle: text.bodyLarge,
        actionTextStyle: text.bodyLarge.copyWith(color: colors.primary),
        actionSmallTextStyle: text.bodyMedium.copyWith(color: colors.primary),
        navTitleTextStyle: text.titleMedium,
        navLargeTitleTextStyle: text.largeTitle,
        navActionTextStyle: text.bodyLarge.copyWith(color: colors.primary),
        tabLabelTextStyle: text.labelSmall.copyWith(fontSize: 10),
        pickerTextStyle: text.bodyLarge.copyWith(fontSize: 21),
        dateTimePickerTextStyle: text.bodyLarge.copyWith(fontSize: 21),
      ),
    );
    return AppThemeData._(
      colors,
      text,
      brightness == Brightness.dark ? AppColors.dark : AppColors.light,
      cupertino,
    );
  }

  final AppScheme colors;
  final AppTextTheme textTheme;
  final AppColors appColors;
  final CupertinoThemeData cupertino;
}

/// Installs [AppThemeData] (and the matching [CupertinoTheme]) for the
/// subtree. Read it through `context.colors`, `context.textTheme`,
/// `context.appColors`.
class AppTheme extends StatelessWidget {
  const AppTheme({super.key, required this.data, required this.child});

  final AppThemeData data;
  final Widget child;

  static AppThemeData of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_AppThemeScope>()!.data;

  @override
  Widget build(BuildContext context) {
    return _AppThemeScope(
      data: data,
      child: CupertinoTheme(
        data: data.cupertino,
        child: DefaultTextStyle(
          style: data.textTheme.bodyLarge,
          child: IconTheme(
            data: IconThemeData(color: data.colors.primary, size: 24),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _AppThemeScope extends InheritedWidget {
  const _AppThemeScope({required this.data, required super.child});

  final AppThemeData data;

  @override
  bool updateShouldNotify(_AppThemeScope oldWidget) => oldWidget.data != data;
}
