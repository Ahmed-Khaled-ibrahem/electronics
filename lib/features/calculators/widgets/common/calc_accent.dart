import 'package:material_ui/material_ui.dart';

/// The single accent color used by every calculator: the theme's primary.
///
/// Kept as one lookup so the whole feature can be re-tinted in one place.
abstract final class CalcAccent {
  static Color of(BuildContext context) =>
      Theme.of(context).colorScheme.primary;
}
