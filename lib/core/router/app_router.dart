import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../features/ble_terminal/ble_session_screen.dart';
import '../../features/ble_terminal/ble_terminal_screen.dart';
import '../../features/calculators/calculators_screen.dart';
import '../../features/classic_terminal/classic_session_screen.dart';
import '../../features/classic_terminal/classic_terminal_screen.dart';
import '../../features/gamepad/gamepad_screen.dart';
import '../../features/gamepad/gamepad_session_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/learn/learn_screen.dart';
import '../../features/mqtt_terminal/mqtt_session_screen.dart';
import '../../features/mqtt_terminal/mqtt_terminal_screen.dart';
import '../content/folder_screen.dart';
import '../content/item_screen.dart';
import '../../features/reference/reference_screen.dart';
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
    // Screen names as breadcrumbs in Sentry reports.
    observers: [SentryNavigatorObserver()],
    routes: [
      GoRoute(
        path: AppRoutes.homePath,
        name: AppRoutes.home,
        pageBuilder: (context, state) => iosPage(state, const HomeScreen()),
        routes: [
          GoRoute(
            path: AppRoutes.calculatorsPath,
            name: AppRoutes.calculators,
            pageBuilder: (context, state) =>
                iosPage(state, const CalculatorsScreen()),
          ),
          GoRoute(
            path: AppRoutes.learnPath,
            name: AppRoutes.learn,
            pageBuilder: (context, state) =>
                iosPage(state, const LearnScreen()),
          ),
          GoRoute(
            path: AppRoutes.referencePath,
            name: AppRoutes.reference,
            pageBuilder: (context, state) =>
                iosPage(state, const ReferenceScreen()),
          ),
          GoRoute(
            path: AppRoutes.contentFolderPath,
            name: AppRoutes.contentFolder,
            pageBuilder: (context, state) => iosPage(
              state,
              FolderScreen(folderId: state.pathParameters['folderId']!),
            ),
          ),
          GoRoute(
            path: AppRoutes.contentItemPath,
            name: AppRoutes.contentItem,
            pageBuilder: (context, state) => iosPage(
              state,
              ItemScreen(itemId: state.pathParameters['itemId']!),
            ),
          ),
          GoRoute(
            path: AppRoutes.blePath,
            name: AppRoutes.ble,
            pageBuilder: (context, state) =>
                iosPage(state, const BleTerminalScreen()),
            routes: [
              GoRoute(
                path: AppRoutes.bleSessionPath,
                name: AppRoutes.bleSession,
                pageBuilder: (context, state) => iosPage(
                  state,
                  BleSessionScreen(
                    deviceId: state.pathParameters['deviceId']!,
                    name: state.uri.queryParameters['name'],
                  ),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.gamepadPath,
            name: AppRoutes.gamepad,
            pageBuilder: (context, state) =>
                iosPage(state, const GamepadScreen()),
            routes: [
              GoRoute(
                path: AppRoutes.gamepadSessionPath,
                name: AppRoutes.gamepadSession,
                pageBuilder: (context, state) => iosPage(
                  state,
                  GamepadSessionScreen(
                    deviceId: state.pathParameters['deviceId']!,
                    name: state.uri.queryParameters['name'],
                  ),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.classicPath,
            name: AppRoutes.classic,
            pageBuilder: (context, state) =>
                iosPage(state, const ClassicTerminalScreen()),
            routes: [
              GoRoute(
                path: AppRoutes.classicSessionPath,
                name: AppRoutes.classicSession,
                pageBuilder: (context, state) => iosPage(
                  state,
                  ClassicSessionScreen(
                    address: state.pathParameters['address']!,
                    name: state.uri.queryParameters['name'],
                  ),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.mqttPath,
            name: AppRoutes.mqtt,
            pageBuilder: (context, state) =>
                iosPage(state, const MqttTerminalScreen()),
            routes: [
              GoRoute(
                path: AppRoutes.mqttSessionPath,
                name: AppRoutes.mqttSession,
                pageBuilder: (context, state) => iosPage(
                  state,
                  MqttSessionScreen(
                    mac: state.pathParameters['mac']!.toUpperCase(),
                    name: state.uri.queryParameters['name'],
                  ),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.settingsPath,
            name: AppRoutes.settings,
            pageBuilder: (context, state) =>
                iosPage(state, const SettingsScreen()),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
