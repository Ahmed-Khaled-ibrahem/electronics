import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:universal_ble/universal_ble.dart';

import '../../extensions/context_extensions.dart';
import '../../terminal/widgets/bluetooth_state_view.dart';
import '../ble_providers.dart';
import '../models/ble_scan_state.dart';

/// Explains why scanning can't run and offers the fix, or returns null when
/// Bluetooth is usable.
Widget? bleAvailabilityProblem(
  BuildContext context,
  WidgetRef ref, {
  required AvailabilityState? state,
  required ScanProblem? scanProblem,
}) {
  final l10n = context.l10n;
  final isIos = defaultTargetPlatform == TargetPlatform.iOS;

  if (state == AvailabilityState.unsupported) {
    return BluetoothStateView(
      icon: CupertinoIcons.bluetooth,
      title: l10n.bluetoothUnsupported,
      message: l10n.bluetoothUnsupportedHint,
    );
  }
  if (state == AvailabilityState.poweredOff) {
    return BluetoothStateView(
      icon: CupertinoIcons.bluetooth,
      title: l10n.bluetoothOff,
      message: isIos ? l10n.bluetoothOffHintIos : l10n.bluetoothOffHint,
      // Only Android lets apps switch Bluetooth on.
      actionLabel: defaultTargetPlatform == TargetPlatform.android
          ? l10n.turnOn
          : null,
      onAction: () => UniversalBle.enableBluetooth().catchError((_) => false),
    );
  }
  if (state == AvailabilityState.unauthorized ||
      scanProblem == ScanProblem.permissionDenied) {
    return BluetoothStateView(
      icon: CupertinoIcons.lock_shield,
      title: l10n.bluetoothDenied,
      message: l10n.bluetoothDeniedHint,
      actionLabel: l10n.allowAccess,
      onAction: ref.read(bleScanProvider.notifier).requestAccess,
    );
  }
  return null;
}
