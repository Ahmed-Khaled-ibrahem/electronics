import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';

/// Google Fonts per language: Cairo for Arabic, Inter for English.
///
/// Font sizes come from the Material 3 type scale and are scaled with
/// ScreenUtil (clamped so text stays readable on tiny phones and does not
/// balloon on tablets). Use `context.textTheme.*` in widgets instead of
/// hard-coding sizes.
abstract final class AppTypography {
  static TextTheme textTheme(String languageCode, TextTheme base) {
    final isArabic = languageCode == AppConstants.arabic;
    // ThemeData's text theme carries colors only; sizes come from the M3 type
    // scale ("tall" geometry gives Arabic script more line height).
    final geometry = isArabic
        ? Typography.tall2021
        : Typography.englishLike2021;
    final scale = ScreenUtil().scaleText.clamp(0.9, 1.2).toDouble();
    final scaled = geometry.merge(base).apply(fontSizeFactor: scale);
    return isArabic
        ? GoogleFonts.cairoTextTheme(scaled)
        : GoogleFonts.interTextTheme(scaled);
  }
}
