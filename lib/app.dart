import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import 'core/localization/generated/app_localizations.dart';
import 'core/localization/locale_provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_mode_provider.dart';
import 'core/utils/responsive.dart';
import 'core/widgets/app_skeleton.dart';

class ElectronicsApp extends ConsumerStatefulWidget {
  const ElectronicsApp({super.key});

  @override
  ConsumerState<ElectronicsApp> createState() => _ElectronicsAppState();
}

class _ElectronicsAppState extends ConsumerState<ElectronicsApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // The native splash is held in main(). After the first frame has requested
    // the theme fonts, wait briefly for them so text doesn't swap fonts on screen.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      GoogleFonts.pendingFonts()
          .timeout(const Duration(milliseconds: 600))
          .catchError((_) => <void>[])
          .whenComplete(FlutterNativeSplash.remove);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Re-resolve the "System" language when the device language changes.
  @override
  void didChangeLocales(List<Locale>? locales) =>
      ref.invalidate(localeProvider);

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final screenType = ScreenType.fromWidth(MediaQuery.sizeOf(context).width);

    return ScreenUtilInit(
      designSize: screenType.designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) => CupertinoApp.router(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        debugShowCheckedModeBanner: false,
        routerConfig: router,
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        // cupertino_ui's delegates cover Widgets and Cupertino strings,
        // including RTL for Arabic.
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalCupertinoLocalizations.delegates,
        ],
        // The theme is installed here (not via `theme:`) because it also
        // carries our own color/text roles and must follow the system
        // brightness when the mode is "System".
        builder: (context, child) {
          final brightness = switch (themeMode) {
            AppThemeMode.light => Brightness.light,
            AppThemeMode.dark => Brightness.dark,
            AppThemeMode.system => MediaQuery.platformBrightnessOf(context),
          };
          return AppTheme(
            data: AppThemeData.build(brightness, locale.languageCode),
            // Honor the user's larger-text setting, but cap it so layouts
            // built for iOS sizes stay intact.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              child: AppSkeletonConfig(child: child!),
            ),
          );
        },
      ),
    );
  }
}
