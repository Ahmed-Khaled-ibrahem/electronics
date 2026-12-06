import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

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
/// ```dart
/// Text('Hi').fadeSlideIn();
/// for (final (i, item) in items.indexed) ItemTile(item).fadeSlideIn(index: i);
/// ```
extension AppAnimateX on Widget {
  /// Fade in while sliding up slightly. Pass [index] for a staggered list;
  /// the stagger is capped so items deep in long lists don't wait forever.
  Widget fadeSlideIn({int index = 0, Duration? delay}) {
    return animate(delay: delay ?? AppDurations.stagger * index.clamp(0, 8))
        .fadeIn(duration: AppDurations.normal, curve: AppCurves.standard)
        .slideY(
          begin: 0.15,
          end: 0,
          duration: AppDurations.normal,
          curve: AppCurves.standard,
        );
  }

  /// Pop in with a slight overshoot (badges, icons, empty states).
  Widget popIn({Duration delay = Duration.zero}) {
    return animate(delay: delay)
        .fadeIn(duration: AppDurations.fast)
        .scaleXY(
          begin: 0.8,
          end: 1,
          duration: AppDurations.normal,
          curve: AppCurves.emphasized,
        );
  }
}
