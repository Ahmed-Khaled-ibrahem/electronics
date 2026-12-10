import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:universal_ble/universal_ble.dart';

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

/// The adapter state: powered on/off, unauthorized, unsupported.
final bleAvailabilityProvider = StreamProvider.autoDispose<AvailabilityState>((
  ref,
) async* {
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

  @override
  BleScanState build() {
    ref.onDispose(() {
      _results?.cancel();
      _stopTimer?.cancel();
      _publishTimer?.cancel();
      if (state.scanning) UniversalBle.stopScan().ignore();
    });
    return const BleScanState();
  }

  Future<void> start() async {
    if (state.scanning) return;
    try {
      await UniversalBle.requestPermissions();
    } on Object {
      if (ref.mounted) {
        state = state.copyWith(problem: () => ScanProblem.permissionDenied);
      }
      return;
    }
    if (!ref.mounted) return;

    _devices.clear();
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
      _stopTimer?.cancel();
      _stopTimer = Timer(_scanDuration, stop);
    } on Object {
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
