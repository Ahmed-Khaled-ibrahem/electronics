import 'dart:async';
import 'dart:typed_data';

import 'package:universal_ble/universal_ble.dart';

import 'logic/uart_profiles.dart';
import 'models/uart_channel.dart';

/// A serial-style link to one BLE device: connect, raise the MTU, discover
/// services, pick the UART channel, subscribe to incoming bytes and write
/// outgoing bytes in MTU-sized chunks.
///
/// Plain Dart, no UI or state management: each feature's session notifier
/// owns one and turns its events into state and log lines.
class BleUartLink {
  BleUartLink(this.deviceId, {required this.onBytes, required this.onLost}) {
    _connection = UniversalBle.connectionStream(deviceId).listen((connected) {
      if (connected || _closing || !_connected) return;
      _connected = false;
      _values?.cancel();
      _values = null;
      onLost();
    });
  }

  final String deviceId;

  /// Bytes received on the channel's notify characteristic.
  final void Function(Uint8List bytes) onBytes;

  /// The link dropped without us closing it.
  final void Function() onLost;

  int mtu = 23;
  List<BleService> services = const [];
  UartChannel? channel;

  StreamSubscription<bool>? _connection;
  StreamSubscription<Uint8List>? _values;
  bool _connected = false;

  /// True while we close the link ourselves, so it isn't reported as lost.
  bool _closing = false;

  bool get isConnected => _connected;

  /// Connects and discovers services. Returns the channel to use: the
  /// [preferred] one, else an auto-detected UART, else null (connected but
  /// nothing to talk to). Throws on failure.
  Future<UartChannel?> connect({UartChannel? preferred}) async {
    _closing = false;
    await UniversalBle.connect(deviceId, timeout: const Duration(seconds: 15));
    try {
      mtu = await UniversalBle.requestMtu(deviceId, 247);
    } on Object {
      // Best effort: iOS negotiates by itself, some stacks refuse.
    }
    services = await UniversalBle.discoverServices(deviceId);
    _connected = true;
    return preferred ?? pickUartChannel(services);
  }

  /// Subscribes to [next]'s notify characteristic and uses its write
  /// characteristic for sending. Throws if subscribing fails.
  Future<void> setChannel(UartChannel next) async {
    final previous = channel;
    await _values?.cancel();
    if (previous != null) {
      UniversalBle.unsubscribe(
        deviceId,
        previous.notifyService,
        previous.notifyChar,
      ).ignore();
    }
    channel = next;
    _values = UniversalBle.characteristicValueStream(
      deviceId,
      next.notifyChar,
      serviceId: next.notifyService,
    ).listen(onBytes);
    if (next.useIndicate) {
      await UniversalBle.subscribeIndications(
        deviceId,
        next.notifyService,
        next.notifyChar,
      );
    } else {
      await UniversalBle.subscribeNotifications(
        deviceId,
        next.notifyService,
        next.notifyChar,
      );
    }
  }

  /// Writes [bytes], split into MTU-sized packets. Throws on failure.
  Future<void> write(List<int> bytes) async {
    final c = channel;
    if (!_connected || c == null) throw StateError('not connected');
    // ATT header is 3 bytes; stay under 512 (max attribute length).
    final chunkSize = (mtu - 3).clamp(20, 509);
    for (var i = 0; i < bytes.length; i += chunkSize) {
      final end = (i + chunkSize).clamp(0, bytes.length);
      await UniversalBle.write(
        deviceId,
        c.writeService,
        c.writeChar,
        Uint8List.fromList(bytes.sublist(i, end)),
        withoutResponse: c.writeWithoutResponse,
      );
    }
  }

  Future<void> disconnect() async {
    _closing = true;
    _connected = false;
    await _values?.cancel();
    _values = null;
    await UniversalBle.disconnect(deviceId).catchError((_) {});
  }

  /// Closes everything. The link can't be used afterwards.
  void dispose() {
    _closing = true;
    _connected = false;
    _connection?.cancel();
    _values?.cancel();
    UniversalBle.disconnect(deviceId).catchError((_) {});
  }
}
