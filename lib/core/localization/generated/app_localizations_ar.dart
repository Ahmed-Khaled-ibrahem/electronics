// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'إلكترونيات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get welcomeTitle => 'أهلًا بك 👋';

  @override
  String get welcomeSubtitle => 'عدّتك المتنقلة للدوائر والمكونات والبرمجة.';

  @override
  String get featuresTitle => 'المميزات';

  @override
  String get featuresEmptyTitle => 'الأدوات في الطريق';

  @override
  String get featuresEmptySubtitle =>
      'ستظهر هنا الحاسبات والمراجع والدروس قريبًا.';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsAbout => 'حول التطبيق';

  @override
  String get systemDefault => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get moreApps => 'تطبيقات أخرى للمطوّر';

  @override
  String get moreAppsSubtitle => 'اكتشف تطبيقات أخرى على المتجر';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String version(String version) {
    return 'الإصدار $version';
  }

  @override
  String get craftedBy => 'صُنع بعناية بواسطة';

  @override
  String get couldNotOpenLink => 'تعذّر فتح الرابط';

  @override
  String get emailCopied => 'تم نسخ البريد الإلكتروني';

  @override
  String get errorGeneric => 'حدث خطأ ما';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get pageNotFound => 'الصفحة غير موجودة';

  @override
  String get goHome => 'العودة للرئيسية';
}
