import 'package:material_symbols_icons/symbols.dart';

import '../../core/router/app_routes.dart';
import 'models/app_feature.dart';

/// Every feature shown on the home grid, in display order.
/// Add an entry here when a new feature is built.
final List<AppFeature> appFeatures = [
  AppFeature(
    id: 'calculators',
    icon: Symbols.calculate_rounded,
    title: (l10n) => l10n.calculators,
    routeName: AppRoutes.calculators,
  ),
  AppFeature(
    id: 'reference',
    icon: Symbols.menu_book_rounded,
    title: (l10n) => l10n.reference,
    routeName: AppRoutes.reference,
  ),
];
