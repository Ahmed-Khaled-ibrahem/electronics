/// App-wide constants that are not tied to a single feature.
abstract final class AppConstants {
  static const String appName = 'Electronics';

  /// Locales the app ships translations for (see `core/localization/arb`).
  static const String english = 'en';
  static const String arabic = 'ar';

  static const String developerName = 'Ahmed Khaled';

  static const String contactEmail = 'Ahmedkhaledibrahem@gmail.com';
  static const String appStoreDeveloperUrl =
      'https://apps.apple.com/developer/id6847585819';

  /// This app's store identifiers, used for "Rate" and "Share".
  /// Android: the applicationId in android/app/build.gradle.kts.
  /// Apple: the numeric App Store ID.
  static const String androidPackageId = 'com.electronics.by.ahmed.electronics';
  static const String appStoreId = '6847585817';

  /// Set to true once the app is published on Google Play: it shows "Rate"
  /// on Android. Until then Android users get the APK from GitHub.
  static const bool isOnPlayStore = false;

  /// Where "Share" sends Android users.
  static const String androidDownloadUrl =
      'https://github.com/Ahmed-Khaled-ibrahem/electronics/releases/latest';

  static const String playStoreAppUrl =
      'https://play.google.com/store/apps/details?id=$androidPackageId';
  static const String appStoreAppUrl =
      'https://apps.apple.com/app/id$appStoreId';

  /// Same page, opened directly in the App Store app (iOS only).
  static const String appStoreReviewUrl =
      'itms-apps://apps.apple.com/app/id$appStoreId';
}

/// Keys used for values persisted in [SharedPreferences].
abstract final class PrefsKeys {
  static const String bluetoothPermissionAsked = 'bluetooth_permission_asked';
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
