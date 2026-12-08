import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/localization/generated/app_localizations.dart';

/// An entry in the home features grid.
///
/// [title] takes the localizations so the grid re-renders in the active
/// language. [routeName] is a go_router route name; null shows "Coming soon".
class AppFeature {
  const AppFeature({
    required this.id,
    required this.icon,
    required this.title,
    this.routeName,
  });

  final String id;
  final IconData icon;
  final String Function(AppLocalizations l10n) title;
  final String? routeName;
}
