import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';

/// Screen-width breakpoints and the ScreenUtil design size for each.
///
/// Phones scale against a phone design, tablets against a tablet design and
/// desktop/web against a desktop design, so `.w`/`.h`/`.sp` values do not
/// blow up on large screens.
enum ScreenType {
  mobile(Size(375, 812)),
  tablet(Size(834, 1194)),
  desktop(Size(1440, 1024));

  const ScreenType(this.designSize);

  final Size designSize;

  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 1024;

  static ScreenType fromWidth(double width) {
    if (width >= desktopBreakpoint) return ScreenType.desktop;
    if (width >= tabletBreakpoint) return ScreenType.tablet;
    return ScreenType.mobile;
  }

  static ScreenType of(BuildContext context) =>
      fromWidth(MediaQuery.sizeOf(context).width);
}

/// The ScreenUtil design size for a window of [size].
///
/// The phone and tablet designs are portrait. Scaling a landscape window
/// (a rotated phone, an open or rotated foldable) against them would shrink
/// every spacing and icon to fit the short side, so landscape uses the window
/// itself as the design: a scale of 1. 700 is the minimum height ScreenUtil
/// assumes in `splitScreenMode`.
Size designSizeFor(Size size) {
  final type = ScreenType.fromWidth(size.width);
  if (type != ScreenType.desktop && size.width > size.height) {
    return Size(size.width, math.max(size.height, 700));
  }
  return type.designSize;
}

/// True on a phone, foldable or tablet whose window is at least tablet wide:
/// tablets, open foldables and phones in landscape. False on desktop.
bool isWideMobileDevice(BuildContext context) =>
    (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android) &&
    ScreenType.of(context) != ScreenType.mobile;

/// Picks a value per screen type, falling back to smaller types.
T responsiveValue<T>(
  BuildContext context, {
  required T mobile,
  T? tablet,
  T? desktop,
}) {
  return switch (ScreenType.of(context)) {
    ScreenType.desktop => desktop ?? tablet ?? mobile,
    ScreenType.tablet => tablet ?? mobile,
    ScreenType.mobile => mobile,
  };
}

/// Max width for page content on wide screens (tablet landscape, desktop, web).
const double kMaxContentWidth = 1000;

/// Horizontal page padding that also centers content wider than
/// [kMaxContentWidth]. Use it in slivers/lists instead of a fixed padding.
double pageHorizontalPadding(BuildContext context, {double min = 16}) {
  final width = MediaQuery.sizeOf(context).width;
  final centered = (width - kMaxContentWidth) / 2;
  return centered > min ? centered : min;
}
