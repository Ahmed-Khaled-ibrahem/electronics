import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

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

class _ElectronicsAppState extends ConsumerState<ElectronicsApp> {
  @override
  void initState() {
    super.initState();
    // The native splash is held in main() until the first Flutter frame.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => FlutterNativeSplash.remove(),
    );
  }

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
      builder: (context, _) => MaterialApp.router(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        debugShowCheckedModeBanner: false,
        routerConfig: router,
        theme: AppTheme.light(locale.languageCode),
        darkTheme: AppTheme.dark(locale.languageCode),
        themeMode: themeMode,
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        // material_ui's delegates (not flutter_localizations') cover Widgets,
        // Material and Cupertino strings, including RTL for Arabic.
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        builder: (context, child) => AppSkeletonConfig(child: child!),
      ),
    );
  }
}
