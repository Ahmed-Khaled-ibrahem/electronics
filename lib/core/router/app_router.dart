import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/home/home_screen.dart';
import '../../features/settings/settings_screen.dart';
import 'app_routes.dart';
import 'not_found_screen.dart';
import 'page_transitions.dart';

/// Root navigator; also used by `AppToast` to reach the overlay without a context.
final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// The app's [GoRouter]. Created once; don't `ref.watch` changing state here
/// or the navigation stack gets rebuilt.
///
/// Screens reached from home are child routes of home, so back navigation
/// and the URL (`/settings`) work naturally. Use [fadeSlidePage] for new routes.
final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.homePath,
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      GoRoute(
        path: AppRoutes.homePath,
        name: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: AppRoutes.settingsPath,
            name: AppRoutes.settings,
            pageBuilder: (context, state) =>
                fadeSlidePage(state, const SettingsScreen()),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
