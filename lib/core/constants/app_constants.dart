/// App-wide constants that are not tied to a single feature.
abstract final class AppConstants {
  static const String appName = 'Electronics';

  /// Locales the app ships translations for (see `core/localization/arb`).
  static const String english = 'en';
  static const String arabic = 'ar';
}

/// Keys used for values persisted in [SharedPreferences].
abstract final class PrefsKeys {
  static const String themeMode = 'theme_mode';
  static const String languageCode = 'language_code';
}
