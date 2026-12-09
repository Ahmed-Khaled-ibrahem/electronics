import 'package:flutter/services.dart';

import 'models/classic_device.dart';

/// Adapter state reported by the native side.
enum ClassicState { unsupported, off, unauthorized, on }

/// Something that happened on the open socket.
sealed class ClassicEvent {
  const ClassicEvent();
}

class ClassicData extends ClassicEvent {
  const ClassicData(this.bytes);
  final Uint8List bytes;
}

class ClassicDisconnected extends ClassicEvent {
  const ClassicDisconnected(this.message);
  final String? message;
}

/// Dart side of `BluetoothClassicHandler.kt` (Android only): Bluetooth
/// Classic SPP over RFCOMM, as used by HC-05 / HC-06 and ESP32
/// `BluetoothSerial`.
abstract final class ClassicBluetooth {
  static const _methods = MethodChannel('electronics/bt_classic');
  static const _events = EventChannel('electronics/bt_classic/events');

  /// Socket events. One native listener is shared by every subscriber.
  static final Stream<ClassicEvent> events = _events
      .receiveBroadcastStream()
      .map<ClassicEvent>((raw) {
        final map = raw as Map<Object?, Object?>;
        return switch (map['type']) {
          'data' => ClassicData(map['bytes']! as Uint8List),
          _ => ClassicDisconnected(map['message'] as String?),
        };
      })
      .asBroadcastStream();

  static Future<ClassicState> state() async {
    final name = await _methods.invokeMethod<String>('getState');
    return ClassicState.values.asNameMap()[name] ?? ClassicState.unsupported;
  }

  static Future<bool> requestPermission() async =>
      await _methods.invokeMethod<bool>('requestPermission') ?? false;

  static Future<bool> requestEnable() async =>
      await _methods.invokeMethod<bool>('requestEnable') ?? false;

  static Future<void> openSettings() => _methods.invokeMethod('openSettings');

  static Future<List<ClassicDevice>> bondedDevices() async {
    final list = await _methods.invokeListMethod<Map<Object?, Object?>>(
      'bondedDevices',
    );
    return [
      for (final m in list ?? const <Map<Object?, Object?>>[])
        ClassicDevice(
          name: m['name'] as String? ?? '',
          address: m['address']! as String,
        ),
    ];
  }

  static Future<void> connect(String address) =>
      _methods.invokeMethod('connect', {'address': address});

  static Future<void> write(List<int> bytes) =>
      _methods.invokeMethod('write', {'bytes': Uint8List.fromList(bytes)});

  static Future<void> disconnect() => _methods.invokeMethod('disconnect');
}

/// Platform error text without the `PlatformException(...)` wrapper.
String describeClassicError(Object error) => switch (error) {
  PlatformException(:final message, :final code) => message ?? code,
  _ => error.toString(),
};
