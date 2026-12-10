import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';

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
    id: 'learn',
    icon: CupertinoIcons.lightbulb,
    title: (l10n) => l10n.learn,
    routeName: AppRoutes.learn,
  ),
  AppFeature(
    id: 'reference',
    icon: CupertinoIcons.book,
    title: (l10n) => l10n.reference,
    routeName: AppRoutes.reference,
  ),
  // BLE works everywhere universal_ble does, except the browser (Web
  // Bluetooth needs a different, chooser-based flow).
  if (!kIsWeb)
    AppFeature(
      id: 'ble',
      icon: CupertinoIcons.bluetooth,
      title: (l10n) => l10n.bleTerminal,
      routeName: AppRoutes.ble,
    ),
  // Gamepad over BLE UART: any project (robots, cars, lights, games).
  if (!kIsWeb)
    AppFeature(
      id: 'gamepad',
      icon: CupertinoIcons.gamecontroller,
      title: (l10n) => l10n.gamepad,
      routeName: AppRoutes.gamepad,
    ),
  // Bluetooth Classic SPP: Android only (iOS doesn't allow SPP).
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android)
    AppFeature(
      id: 'classic',
      icon: CupertinoIcons.antenna_radiowaves_left_right,
      title: (l10n) => l10n.classicTerminal,
      routeName: AppRoutes.classic,
    ),
  // MQTT over the internet: TCP on devices, WebSockets on web.
  AppFeature(
    id: 'mqtt',
    icon: CupertinoIcons.cloud,
    title: (l10n) => l10n.mqttTerminal,
    routeName: AppRoutes.mqtt,
  ),
];
