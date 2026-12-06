import 'package:material_ui/material_ui.dart';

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
