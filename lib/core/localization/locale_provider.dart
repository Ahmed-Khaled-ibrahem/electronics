import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../storage/preferences_provider.dart';

/// The user's language choice. [system] follows the device language.
enum AppLanguage {
  system(null),
  english(AppConstants.english),
  arabic(AppConstants.arabic);

  const AppLanguage(this.code);

  final String? code;
}

/// The persisted language choice (System / English / Arabic).
final appLanguageProvider = NotifierProvider<AppLanguageNotifier, AppLanguage>(
  AppLanguageNotifier.new,
);

class AppLanguageNotifier extends Notifier<AppLanguage> {
  @override
  AppLanguage build() {
    final saved = ref
        .read(sharedPreferencesProvider)
        .getString(PrefsKeys.language);
    return AppLanguage.values.asNameMap()[saved] ?? AppLanguage.system;
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (language == state) return;
    state = language;
    await ref
        .read(sharedPreferencesProvider)
        .setString(PrefsKeys.language, language.name);
  }
}

/// The locale actually in use. For [AppLanguage.system] it resolves the device
/// language (Arabic or English, else English). `ElectronicsApp` invalidates
/// this when the device language changes.
final localeProvider = Provider<Locale>((ref) {
  final code = ref.watch(appLanguageProvider).code;
  if (code != null) return Locale(code);

  for (final device in PlatformDispatcher.instance.locales) {
    if (device.languageCode == AppConstants.arabic ||
        device.languageCode == AppConstants.english) {
      return Locale(device.languageCode);
    }
  }
  return const Locale(AppConstants.english);
});
