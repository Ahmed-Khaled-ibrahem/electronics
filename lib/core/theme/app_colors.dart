import 'package:material_ui/material_ui.dart';

/// Brand seed for the Material 3 [ColorScheme].
abstract final class AppPalette {
  static const Color seed = Color(0xFF0B6BCB);

  /// Native splash background colors; keep in sync with flutter_native_splash.yaml.
  static const Color splashLight = Color(0xFFFFFFFF);
  static const Color splashDark = Color(0xFF101418);
}

/// Semantic colors that [ColorScheme] does not cover (toasts, status, skeletons).
///
/// Read with `context.appColors`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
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
    success: Color(0xFF1B873F),
    onSuccess: Color(0xFFFFFFFF),
    warning: Color(0xFFB25E00),
    onWarning: Color(0xFFFFFFFF),
    info: Color(0xFF0B6BCB),
    onInfo: Color(0xFFFFFFFF),
    skeletonBase: Color(0xFFE3E7EC),
    skeletonHighlight: Color(0xFFF4F6F8),
    signal: Color(0xFF1E88FF),
  );

  static const AppColors dark = AppColors(
    success: Color(0xFF4CC87A),
    onSuccess: Color(0xFF00210D),
    warning: Color(0xFFFFB35C),
    onWarning: Color(0xFF2E1500),
    info: Color(0xFF7DB8FF),
    onInfo: Color(0xFF001C3A),
    skeletonBase: Color(0xFF232A31),
    skeletonHighlight: Color(0xFF2F3740),
    signal: Color(0xFF64B5FF),
  );

  @override
  AppColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? onWarning,
    Color? info,
    Color? onInfo,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? signal,
  }) {
    return AppColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      signal: signal ?? this.signal,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      info: Color.lerp(info, other.info, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      signal: Color.lerp(signal, other.signal, t)!,
    );
  }
}
