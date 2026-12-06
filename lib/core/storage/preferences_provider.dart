import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Synchronous access to [SharedPreferences].
///
/// The instance is created in `main()` before `runApp` and injected with
/// `sharedPreferencesProvider.overrideWithValue(prefs)`, so providers can read
/// persisted settings synchronously on the first frame.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in ProviderScope',
  ),
);
