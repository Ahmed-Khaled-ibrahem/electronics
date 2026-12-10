/// App-wide constants that are not tied to a single feature.
abstract final class AppConstants {
  static const String appName = 'Electronics';

  /// Locales the app ships translations for (see `core/localization/arb`).
  static const String english = 'en';
  static const String arabic = 'ar';

  static const String developerName = 'Ahmed Khaled';

  static const String contactEmail = 'Ahmedkhaledibrahem@gmail.com';
  static const String appStoreDeveloperUrl =
      'https://apps.apple.com/developer/id0000000000';
  static const String playStoreDeveloperUrl =
      'https://play.google.com/store/apps/developer?id=Ahmed+Khaled';
}

/// Keys used for values persisted in [SharedPreferences].
abstract final class PrefsKeys {
  static const String themeMode = 'theme_mode';
  static const String language = 'language';
  static const String referenceFavorites = 'reference_favorites';
  static const String terminalSettings = 'terminal_settings';
  static const String mqttDevices = 'mqtt_devices';
  static const String mqttBroker = 'mqtt_broker';
}

/// Hero tags shared between screens.
abstract final class HeroTags {
  static const String appLogo = 'hero-app-logo';
}
