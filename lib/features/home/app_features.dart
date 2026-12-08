import 'package:cupertino_ui/cupertino_ui.dart';

import '../../core/router/app_routes.dart';
import 'models/app_feature.dart';

/// Every feature shown on the home grid, in display order.
/// Add an entry here when a new feature is built.
final List<AppFeature> appFeatures = [
  AppFeature(
    id: 'calculators',
    icon: CupertinoIcons.plus_slash_minus,
    title: (l10n) => l10n.calculators,
    routeName: AppRoutes.calculators,
  ),
  AppFeature(
    id: 'reference',
    icon: CupertinoIcons.book,
    title: (l10n) => l10n.reference,
    routeName: AppRoutes.reference,
  ),
];
