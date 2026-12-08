import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_constants.dart';

/// The app's text styles, sized after the iOS type scale.
///
/// Fonts: the real system font (SF Pro / SF Arabic) on iPhone, iPad and Mac;
/// Inter (English) or Cairo (Arabic) from Google Fonts everywhere else.
/// Sizes are the iOS point sizes, shrunk slightly on very small phones and
/// never enlarged on tablets/desktop.
///
/// The style names keep the Material role names the UI uses
/// (`context.textTheme.titleMedium`), mapped to iOS styles:
///
/// | role | iOS style | size |
/// |---|---|---|
/// | headlineSmall | Title 1 | 28 bold |
/// | titleLarge | Title 2 | 22 bold |
/// | titleMedium | Headline | 17 semibold |
/// | titleSmall | Subheadline (semibold) | 15 |
/// | bodyLarge | Body | 17 |
/// | bodyMedium | Subheadline | 15 |
/// | bodySmall | Footnote | 13 |
/// | labelLarge | Callout (semibold) | 16 |
/// | labelMedium | Footnote (medium) | 13 |
/// | labelSmall | Caption 1 | 12 |
@immutable
class AppTextTheme {
  const AppTextTheme({
    required this.largeTitle,
    required this.headlineSmall,
    required this.titleLarge,
    required this.titleMedium,
    required this.titleSmall,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.labelLarge,
    required this.labelMedium,
    required this.labelSmall,
  });

  factory AppTextTheme.build({
    required String languageCode,
    required Color color,
  }) {
    final arabic = languageCode == AppConstants.arabic;
    final scale = ScreenUtil().scaleText.clamp(0.85, 1.0).toDouble();

    TextStyle style(double size, FontWeight weight) {
      final base = TextStyle(
        fontSize: size * scale,
        fontWeight: weight,
        color: color,
        height: arabic ? 1.45 : 1.3,
        // iOS tightens tracking as text gets larger.
        letterSpacing: arabic ? 0 : (size >= 17 ? -0.4 : -0.1),
      );
      if (useSystemFont) {
        return base.copyWith(
          fontFamily: size >= 20
              ? 'CupertinoSystemDisplay'
              : 'CupertinoSystemText',
        );
      }
      return arabic
          ? GoogleFonts.cairo(textStyle: base)
          : GoogleFonts.inter(textStyle: base);
    }

    return AppTextTheme(
      largeTitle: style(34, FontWeight.w700),
      headlineSmall: style(28, FontWeight.w700),
      titleLarge: style(22, FontWeight.w700),
      titleMedium: style(17, FontWeight.w600),
      titleSmall: style(15, FontWeight.w600),
      bodyLarge: style(17, FontWeight.w400),
      bodyMedium: style(15, FontWeight.w400),
      bodySmall: style(13, FontWeight.w400),
      labelLarge: style(16, FontWeight.w600),
      labelMedium: style(13, FontWeight.w500),
      labelSmall: style(12, FontWeight.w500),
    );
  }

  /// Apple platforms (not web) use the native SF fonts.
  static bool get useSystemFont =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  final TextStyle largeTitle;
  final TextStyle headlineSmall;
  final TextStyle titleLarge;
  final TextStyle titleMedium;
  final TextStyle titleSmall;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySmall;
  final TextStyle labelLarge;
  final TextStyle labelMedium;
  final TextStyle labelSmall;
}
