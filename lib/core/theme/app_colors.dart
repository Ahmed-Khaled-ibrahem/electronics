import 'package:cupertino_ui/cupertino_ui.dart';

/// Native splash background colors; keep in sync with flutter_native_splash.yaml
/// (they match the iOS grouped background, so the splash blends into the app).
abstract final class AppPalette {
  static const Color splashLight = Color(0xFFF2F2F7);
  static const Color splashDark = Color(0xFF000000);
}

/// The app's color roles, filled with iOS system colors.
///
/// The role names mirror the Material ones the UI was written against
/// (`primary`, `onSurfaceVariant`, `outlineVariant`, ...), mapped to their
/// iOS meaning:
///
/// | role | iOS color |
/// |---|---|
/// | primary | systemBlue (the single accent) |
/// | surface | systemGroupedBackground (page background) |
/// | surfaceContainerLow | secondarySystemGroupedBackground (cards, fields) |
/// | surfaceContainerHigh/Highest | tertiary fills |
/// | onSurface / onSurfaceVariant | label / secondaryLabel |
/// | outline / outlineVariant | systemGray / opaque separator |
/// | error | systemRed |
///
/// Read with `context.colors`.
@immutable
class AppScheme {
  const AppScheme({
    required this.brightness,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.tertiary,
    required this.tertiaryContainer,
    required this.surface,
    required this.surfaceContainerLow,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.shadow,
    required this.bar,
  });

  final Brightness brightness;
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color tertiary;
  final Color tertiaryContainer;
  final Color surface;
  final Color surfaceContainerLow;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color shadow;

  /// Translucent navigation/tab bar background.
  final Color bar;

  static const light = AppScheme(
    brightness: Brightness.light,
    primary: Color(0xFF007AFF),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE3EEFF),
    onPrimaryContainer: Color(0xFF0062CC),
    secondaryContainer: Color(0xFFE5E5EA),
    onSecondaryContainer: Color(0xFF1C1C1E),
    tertiary: Color(0xFF5856D6),
    tertiaryContainer: Color(0xFFEAEAFB),
    surface: Color(0xFFF2F2F7),
    surfaceContainerLow: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFE5E5EA),
    surfaceContainerHighest: Color(0xFFD1D1D6),
    onSurface: Color(0xFF000000),
    onSurfaceVariant: Color(0xFF6C6C70),
    outline: Color(0xFF8E8E93),
    outlineVariant: Color(0xFFC6C6C8),
    error: Color(0xFFFF3B30),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFE5E3),
    onErrorContainer: Color(0xFF8A1C14),
    shadow: Color(0xFF000000),
    bar: Color(0xF0F9F9F9),
  );

  static const dark = AppScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF0A84FF),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF0B2A4F),
    onPrimaryContainer: Color(0xFF8CC3FF),
    secondaryContainer: Color(0xFF2C2C2E),
    onSecondaryContainer: Color(0xFFFFFFFF),
    tertiary: Color(0xFF5E5CE6),
    tertiaryContainer: Color(0xFF23224A),
    surface: Color(0xFF000000),
    surfaceContainerLow: Color(0xFF1C1C1E),
    surfaceContainerHigh: Color(0xFF2C2C2E),
    surfaceContainerHighest: Color(0xFF3A3A3C),
    onSurface: Color(0xFFFFFFFF),
    onSurfaceVariant: Color(0xFF98989F),
    outline: Color(0xFF8E8E93),
    outlineVariant: Color(0xFF38383A),
    error: Color(0xFFFF453A),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFF4A1512),
    onErrorContainer: Color(0xFFFFB4AB),
    shadow: Color(0xFF000000),
    bar: Color(0xF01D1D1D),
  );
}

/// Semantic colors beyond [AppScheme] (toasts, status, skeletons, circuit art).
///
/// Read with `context.appColors`.
@immutable
class AppColors {
  const AppColors({
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.onWarning,
    required this.info,
    required this.onInfo,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.signal,
  });

  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color onWarning;
  final Color info;
  final Color onInfo;
  final Color skeletonBase;
  final Color skeletonHighlight;

  /// Electric blue for current/signal pulses in circuit illustrations.
  final Color signal;

  static const AppColors light = AppColors(
    success: Color(0xFF34C759),
    onSuccess: Color(0xFFFFFFFF),
    warning: Color(0xFFFF9500),
    onWarning: Color(0xFFFFFFFF),
    info: Color(0xFF007AFF),
    onInfo: Color(0xFFFFFFFF),
    skeletonBase: Color(0xFFE5E5EA),
    skeletonHighlight: Color(0xFFF2F2F7),
    signal: Color(0xFF1E88FF),
  );

  static const AppColors dark = AppColors(
    success: Color(0xFF30D158),
    onSuccess: Color(0xFF000000),
    warning: Color(0xFFFF9F0A),
    onWarning: Color(0xFF000000),
    info: Color(0xFF0A84FF),
    onInfo: Color(0xFFFFFFFF),
    skeletonBase: Color(0xFF1C1C1E),
    skeletonHighlight: Color(0xFF2C2C2E),
    signal: Color(0xFF64B5FF),
  );
}
