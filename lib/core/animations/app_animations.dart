import 'package:flutter_animate/flutter_animate.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

/// Shared motion tokens so every screen animates the same way.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);

  /// Delay between items in a staggered list entrance.
  static const Duration stagger = Duration(milliseconds: 60);
}

abstract final class AppCurves {
  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutBack;
}

/// Reusable flutter_animate presets.
///
/// Entrances never hide content: widgets are fully visible from the first
/// frame and only move/scale into place (no fade from transparent).
///
/// ```dart
/// Text('Hi').slideIn();
/// for (final (i, item) in items.indexed) ItemTile(item).slideIn(index: i);
/// ```
extension AppAnimateX on Widget {
  /// Slide up slightly while settling from a small scale. Pass [index] for a
  /// staggered list; the stagger is capped so deep items don't wait forever.
  Widget slideIn({int index = 0, Duration? delay}) {
    return animate(delay: delay ?? AppDurations.stagger * index.clamp(0, 8))
        .slideY(
          begin: 0.12,
          end: 0,
          duration: AppDurations.slow,
          curve: AppCurves.standard,
        )
        .scaleXY(
          begin: 0.97,
          end: 1,
          duration: AppDurations.slow,
          curve: AppCurves.standard,
        );
  }

  /// Pop in with a slight overshoot (badges, icons, empty states).
  Widget popIn({Duration delay = Duration.zero}) {
    return animate(delay: delay).scaleXY(
      begin: 0.85,
      end: 1,
      duration: AppDurations.normal,
      curve: AppCurves.emphasized,
    );
  }
}
