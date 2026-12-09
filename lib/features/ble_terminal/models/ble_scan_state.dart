import 'package:universal_ble/universal_ble.dart';

/// Why scanning can't run right now.
enum ScanProblem { permissionDenied, failed }

class BleScanState {
  const BleScanState({
    this.scanning = false,
    this.devices = const [],
    this.showUnnamed = false,
    this.problem,
  });

  final bool scanning;

  /// Every device seen this scan, in first-seen order (stable list).
  final List<BleDevice> devices;
  final bool showUnnamed;
  final ScanProblem? problem;

  BleScanState copyWith({
    bool? scanning,
    List<BleDevice>? devices,
    bool? showUnnamed,
    ScanProblem? Function()? problem,
  }) => BleScanState(
    scanning: scanning ?? this.scanning,
    devices: devices ?? this.devices,
    showUnnamed: showUnnamed ?? this.showUnnamed,
    problem: problem == null ? this.problem : problem(),
  );
}
