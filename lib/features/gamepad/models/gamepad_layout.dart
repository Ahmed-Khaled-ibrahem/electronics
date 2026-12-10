import '../../../core/localization/generated/app_localizations.dart';

/// Which controls the pad shows. All layouts also have Select and Start.
enum GamepadLayout {
  /// Analog stick on the left, A B X Y on the right: cars, drones, arms.
  joystickButtons,

  /// Four direction buttons on the left, A B X Y on the right: menus,
  /// games, step-by-step robots.
  dpadButtons,

  /// Two analog sticks: tank drive, pan/tilt, two-axis arms.
  twoJoysticks;

  String label(AppLocalizations l10n) => switch (this) {
    joystickButtons => l10n.layoutJoystickButtons,
    dpadButtons => l10n.layoutDpadButtons,
    twoJoysticks => l10n.layoutTwoJoysticks,
  };
}
