import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:universal_ble/universal_ble.dart';

import '../permissions/bluetooth_permission.dart';
import 'logic/uart_profiles.dart';
import 'models/ble_scan_state.dart';

// Shared by every BLE feature (terminal, gamepad): adapter state and
// scanning. Per-device connections live in each feature, on top of
// [BleUartLink].

/// Readable text for a BLE error (platform messages, not stack dumps).
String describeBleError(Object error) => switch (error) {
  UniversalBleException(:final message) => message,
  TimeoutException() => 'timeout',
  _ => error.toString(),
};

/// Whether Bluetooth access was granted. Never shows a dialog.
Future<bool> hasBlePermission() async {
  try {
    return await UniversalBle.hasPermissions();
  } on Object {
    return false;
  }
}

/// The adapter state: powered on/off, unauthorized, unsupported. Without
/// access it isn't read at all, because on iOS that shows the dialog.
final bleAvailabilityProvider = StreamProvider.autoDispose<AvailabilityState>((
  ref,
) async* {
  if (!await hasBlePermission()) {
    yield AvailabilityState.unauthorized;
    return;
  }
  yield await UniversalBle.getBluetoothAvailabilityState();
  yield* UniversalBle.availabilityStream;
});

// ---------------------------------------------------------------- scanning

/// Scan results. Auto-disposed with the scan screen, which stops the scan.
final bleScanProvider =
    NotifierProvider.autoDispose<BleScanNotifier, BleScanState>(
      BleScanNotifier.new,
    );

class BleScanNotifier extends Notifier<BleScanState> {
  static const _scanDuration = Duration(seconds: 20);

  /// Advertisements arrive many times a second per device; the list is
  /// rebuilt at most this often.
  static const _publishInterval = Duration(milliseconds: 400);

  final Map<String, BleDevice> _devices = {};
  StreamSubscription<BleDevice>? _results;
  Timer? _stopTimer;
  Timer? _publishTimer;

  /// Mirrors `state.scanning`: `state` can't be read inside `onDispose`.
  bool _scanning = false;

  /// A [start] is in progress.
  bool _starting = false;

  @override
  BleScanState build() {
    ref.onDispose(() {
      _results?.cancel();
      _stopTimer?.cancel();
      _publishTimer?.cancel();
      if (_scanning) UniversalBle.stopScan().ignore();
    });
    return const BleScanState();
  }

  /// Scans if Bluetooth access was already granted. Never shows the
  /// permission dialog; that is [requestAccess].
  Future<void> start() async {
    if (_starting || state.scanning) return;
    _starting = true;
    try {
      final allowed = await hasBlePermission();
      if (!ref.mounted) return;
      if (!allowed) {
        state = state.copyWith(problem: () => ScanProblem.permissionDenied);
        return;
      }
      // Access was just granted: the adapter state can be read now.
      if (state.problem == ScanProblem.permissionDenied) {
        ref.invalidate(bleAvailabilityProvider);
      }
      await _startScan();
    } finally {
      _starting = false;
    }
  }

  /// The user tapped "Allow access": asks, then scans if it was granted.
  Future<void> requestAccess() async {
    try {
      await ref
          .read(bluetoothPermissionProvider)
          .ask(UniversalBle.requestPermissions);
    } on Object {
      // Declined: start() shows the "access needed" card.
    }
    if (ref.mounted) await start();
  }

  Future<void> _startScan() async {
    _devices.clear();
    _scanning = true;
    state = state.copyWith(
      scanning: true,
      devices: const [],
      problem: () => null,
    );
    _results ??= UniversalBle.scanStream.listen(_onResult);
    try {
      await UniversalBle.startScan(
        platformConfig: PlatformConfig(
          // ESP32 and most UART modules use legacy (BLE 4.x) advertising.
          android: AndroidOptions(legacy: true),
        ),
      );
      if (!ref.mounted) {
        // The screen was closed while the scan was starting.
        UniversalBle.stopScan().ignore();
        return;
      }
      _stopTimer?.cancel();
      _stopTimer = Timer(_scanDuration, stop);
    } on Object {
      _scanning = false;
      if (ref.mounted) {
        state = state.copyWith(
          scanning: false,
          problem: () => ScanProblem.failed,
        );
      }
    }
  }

  Future<void> stop() async {
    _stopTimer?.cancel();
    if (!state.scanning) return;
    _scanning = false;
    state = state.copyWith(scanning: false);
    _publish();
    await UniversalBle.stopScan().catchError((_) {});
  }

  void toggleUnnamed() =>
      state = state.copyWith(showUnnamed: !state.showUnnamed);

  void _onResult(BleDevice device) {
    if (!state.scanning) return;
    final previous = _devices[device.deviceId];
    // Keep a known name when a later packet (e.g. without scan response)
    // arrives nameless.
    if (previous != null &&
        (device.name ?? '').isEmpty &&
        (previous.name ?? '').isNotEmpty) {
      device.name = previous.name;
    }
    _devices[device.deviceId] = device;
    _publishTimer ??= Timer(_publishInterval, _publish);
  }

  void _publish() {
    _publishTimer?.cancel();
    _publishTimer = null;
    if (ref.mounted) state = state.copyWith(devices: [..._devices.values]);
  }
}

/// Whether a scan result advertises one of the known UART services.
bool advertisesUart(BleDevice device) =>
    device.services.any(uartServiceIds.contains);
