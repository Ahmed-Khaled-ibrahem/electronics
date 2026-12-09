import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:universal_ble/universal_ble.dart';

import '../../core/localization/generated/app_localizations.dart';
import '../../core/localization/locale_provider.dart';
import '../../core/terminal/models/terminal_status.dart';
import '../../core/terminal/terminal_log.dart';
import 'logic/uart_profiles.dart';
import 'models/ble_scan_state.dart';
import 'models/ble_session_state.dart';
import 'models/uart_channel.dart';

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

// ----------------------------------------------------------------- session

/// One connection to one device, keyed by device id. Connects when first
/// read and disconnects when the terminal screen is closed.
final bleSessionProvider = NotifierProvider.autoDispose
    .family<BleSessionNotifier, BleSessionState, String>(
      BleSessionNotifier.new,
    );

class BleSessionNotifier extends Notifier<BleSessionState> {
  BleSessionNotifier(this.deviceId);

  final String deviceId;

  /// Display name, set by the screen; used in status lines.
  String name = '';

  late final TerminalLog _log;
  StreamSubscription<bool>? _connection;
  StreamSubscription<Uint8List>? _values;

  /// True while we are the ones disconnecting, so it isn't reported as a
  /// lost connection.
  bool _closing = false;
  bool _connecting = false;

  AppLocalizations get _l10n =>
      lookupAppLocalizations(ref.read(localeProvider));

  @override
  BleSessionState build() {
    _log = TerminalLog(
      onChanged: (messages) {
        if (ref.mounted) state = state.copyWith(messages: messages);
      },
    );
    ref.onDispose(() {
      _closing = true;
      _log.dispose();
      _connection?.cancel();
      _values?.cancel();
      UniversalBle.disconnect(deviceId).catchError((_) {});
    });
    _connection = UniversalBle.connectionStream(deviceId).listen(_onConnection);
    Future(connect);
    return const BleSessionState();
  }

  Future<void> connect() async {
    if (!ref.mounted || _connecting) return;
    _connecting = true;
    _closing = false;
    state = state.copyWith(status: TerminalStatus.connecting);
    try {
      await UniversalBle.connect(
        deviceId,
        timeout: const Duration(seconds: 15),
      );
      if (!ref.mounted) return;

      var mtu = 23;
      try {
        mtu = await UniversalBle.requestMtu(deviceId, 247);
      } on Object {
        // Best effort: iOS negotiates by itself, some stacks refuse.
      }
      final services = await UniversalBle.discoverServices(deviceId);
      if (!ref.mounted) return;

      final channel = state.channel ?? pickUartChannel(services);
      state = state.copyWith(
        status: TerminalStatus.connected,
        services: services,
        mtu: mtu,
      );
      _log.addInfo(_l10n.connectedTo(name));
      if (channel == null) {
        _log.addError(_l10n.noUartFound);
      } else {
        await setChannel(channel);
      }
    } on Object catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(status: TerminalStatus.failed);
      _log.addError(_l10n.connectFailed(describeBleError(e)));
    } finally {
      _connecting = false;
    }
  }

  Future<void> disconnect() async {
    _closing = true;
    await _values?.cancel();
    _values = null;
    await UniversalBle.disconnect(deviceId).catchError((_) {});
    if (!ref.mounted) return;
    state = state.copyWith(status: TerminalStatus.disconnected);
    _log.addInfo(_l10n.disconnectedFrom(name));
  }

  /// Subscribes to [channel]'s notify characteristic and uses its write
  /// characteristic for sending. Used by auto-detection and the picker.
  Future<void> setChannel(UartChannel channel) async {
    final previous = state.channel;
    await _values?.cancel();
    if (previous != null) {
      UniversalBle.unsubscribe(
        deviceId,
        previous.notifyService,
        previous.notifyChar,
      ).ignore();
    }
    state = state.copyWith(channel: () => channel);

    _values = UniversalBle.characteristicValueStream(
      deviceId,
      channel.notifyChar,
      serviceId: channel.notifyService,
    ).listen(_log.addReceived);
    try {
      if (channel.useIndicate) {
        await UniversalBle.subscribeIndications(
          deviceId,
          channel.notifyService,
          channel.notifyChar,
        );
      } else {
        await UniversalBle.subscribeNotifications(
          deviceId,
          channel.notifyService,
          channel.notifyChar,
        );
      }
      _log.addInfo(
        _l10n.channelInfo(channel.profile ?? _l10n.customChannel, state.mtu),
      );
    } on Object catch (e) {
      if (ref.mounted) _log.addError(describeBleError(e));
    }
  }

  /// Writes [bytes], split into MTU-sized packets. Returns true on success.
  Future<bool> send(List<int> bytes) async {
    final channel = state.channel;
    if (!state.canSend || channel == null) return false;
    // ATT header is 3 bytes; stay under 512 (max attribute length).
    final chunkSize = (state.mtu - 3).clamp(20, 509);
    try {
      for (var i = 0; i < bytes.length; i += chunkSize) {
        final end = (i + chunkSize).clamp(0, bytes.length);
        await UniversalBle.write(
          deviceId,
          channel.writeService,
          channel.writeChar,
          Uint8List.fromList(bytes.sublist(i, end)),
          withoutResponse: channel.writeWithoutResponse,
        );
      }
      _log.addSent(bytes);
      return true;
    } on Object catch (e) {
      if (ref.mounted) _log.addError(_l10n.sendFailed(describeBleError(e)));
      return false;
    }
  }

  void clear() => _log.clear();

  void _onConnection(bool connected) {
    if (connected || _closing || !ref.mounted) return;
    if (state.status.isConnected) {
      _values?.cancel();
      _values = null;
      state = state.copyWith(status: TerminalStatus.disconnected);
      _log.addError(_l10n.connectionLost);
    }
  }
}
