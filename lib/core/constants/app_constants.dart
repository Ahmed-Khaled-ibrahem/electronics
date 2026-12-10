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

  /// This app's store identifiers, used for "Rate" and "Share".
  /// Android: the applicationId in android/app/build.gradle.kts.
  /// Apple: the numeric App Store ID (placeholder until the app is listed).
  static const String androidPackageId = 'com.electronics.by.ahmed.electronics';
  static const String appStoreId = '0000000000';

  static const String playStoreAppUrl =
      'https://play.google.com/store/apps/details?id=$androidPackageId';
  static const String appStoreAppUrl =
      'https://apps.apple.com/app/id$appStoreId';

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
  static const String gamepadLayout = 'gamepad_layout';
}

/// Hero tags shared between screens.
abstract final class HeroTags {
  static const String appLogo = 'hero-app-logo';

  /// A reference part's photo, flown from its list thumbnail to the article.
  static String partPhoto(String itemId) => 'hero-part-$itemId';
}
