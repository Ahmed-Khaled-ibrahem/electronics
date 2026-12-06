import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../storage/preferences_provider.dart';
import 'generated/app_localizations.dart';

/// The active app language, persisted across launches.
///
/// On first launch it follows the device language when it is supported
/// (Arabic or English) and falls back to English otherwise.
final localeProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);

class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() {
    final saved = ref
        .read(sharedPreferencesProvider)
        .getString(PrefsKeys.languageCode);
    if (saved != null && _isSupported(saved)) return Locale(saved);

    final device = PlatformDispatcher.instance.locale.languageCode;
    return Locale(_isSupported(device) ? device : AppConstants.english);
  }

  Future<void> setLocale(Locale locale) async {
    if (locale == state || !_isSupported(locale.languageCode)) return;
    state = locale;
    await ref
        .read(sharedPreferencesProvider)
        .setString(PrefsKeys.languageCode, locale.languageCode);
  }

  static bool _isSupported(String code) =>
      AppLocalizations.supportedLocales.any((l) => l.languageCode == code);
}
