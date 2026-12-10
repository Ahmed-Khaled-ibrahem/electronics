import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/error/error_provider_observer.dart';
import 'core/error/error_reporting.dart';
import 'core/storage/preferences_provider.dart';

Future<void> main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: binding);

  if (kDebugMode) Animate.restartOnHotReload = true;

  final prefs = await SharedPreferences.getInstance();

  await ErrorReporting.init(
    () => runApp(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        observers: const [ErrorProviderObserver()],
        child: const ElectronicsApp(),
      ),
    ),
  );
}
