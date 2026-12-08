import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../storage/preferences_provider.dart';

/// Light, dark, or follow the device.
enum AppThemeMode { system, light, dark }

/// The user's light/dark/system choice, persisted across launches.
final themeModeProvider = NotifierProvider<ThemeModeNotifier, AppThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<AppThemeMode> {
  @override
  AppThemeMode build() {
    final saved = ref
        .read(sharedPreferencesProvider)
        .getString(PrefsKeys.themeMode);
    return AppThemeMode.values.asNameMap()[saved] ?? AppThemeMode.system;
  }

  Future<void> setThemeMode(AppThemeMode mode) async {
    if (mode == state) return;
    state = mode;
    await ref
        .read(sharedPreferencesProvider)
        .setString(PrefsKeys.themeMode, mode.name);
  }
}
