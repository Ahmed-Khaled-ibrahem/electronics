import 'package:universal_ble/universal_ble.dart';

import '../models/uart_channel.dart';

/// A known "serial over BLE" layout.
class _UartProfile {
  const _UartProfile(this.name, this.service, this.notify, this.write);

  final String name;
  final String service;
  final String notify;
  final String write;
}

/// UUIDs are compared in universal_ble's normalized form (full 128-bit,
/// lower case), so 16-bit ids are expanded here too.
final List<_UartProfile> _profiles = [
  const _UartProfile(
    'Nordic UART',
    '6e400001-b5a3-f393-e0a9-e50e24dcca9e',
    '6e400003-b5a3-f393-e0a9-e50e24dcca9e',
    '6e400002-b5a3-f393-e0a9-e50e24dcca9e',
  ),
  _UartProfile(
    'HM-10',
    BleUuidParser.string('ffe0'),
    BleUuidParser.string('ffe1'),
    BleUuidParser.string('ffe1'),
  ),
  const _UartProfile(
    'Microchip UART',
    '49535343-fe7d-4ae5-8fa9-9fafd205e455',
    '49535343-1e4d-4bd9-ba61-23c647249616',
    '49535343-8841-43f4-a8d4-ecbe34729bb3',
  ),
];

/// Advertised service ids that mark a device as a serial bridge in the
/// scan list.
final Set<String> uartServiceIds = {for (final p in _profiles) p.service};

/// Standard GATT services that never carry user data.
final Set<String> _systemServices = {
  for (final id in ['1800', '1801', '180a', '180f']) BleUuidParser.string(id),
};

bool isWritable(BleCharacteristic c) =>
    c.properties.contains(CharacteristicProperty.write) ||
    c.properties.contains(CharacteristicProperty.writeWithoutResponse);

bool isNotifiable(BleCharacteristic c) =>
    c.properties.contains(CharacteristicProperty.notify) ||
    c.properties.contains(CharacteristicProperty.indicate);

/// Builds a channel from two characteristics; flags are derived from their
/// properties.
UartChannel channelFor({
  required String notifyService,
  required BleCharacteristic notify,
  required String writeService,
  required BleCharacteristic write,
  String? profile,
}) => UartChannel(
  profile: profile,
  notifyService: notifyService,
  notifyChar: notify.uuid,
  useIndicate: !notify.properties.contains(CharacteristicProperty.notify),
  writeService: writeService,
  writeChar: write.uuid,
  writeWithoutResponse: write.properties.contains(
    CharacteristicProperty.writeWithoutResponse,
  ),
);

/// Picks the serial channel: a known profile first, otherwise the first
/// notify + write characteristics of a non-system service (preferring both
/// in the same service). Null when the device has none.
UartChannel? pickUartChannel(List<BleService> services) {
  BleCharacteristic? find(BleService s, String uuid) {
    for (final c in s.characteristics) {
      if (c.uuid == uuid) return c;
    }
    return null;
  }

  for (final profile in _profiles) {
    for (final s in services.where((s) => s.uuid == profile.service)) {
      final notify = find(s, profile.notify);
      final write = find(s, profile.write);
      if (notify != null && write != null) {
        return channelFor(
          profile: profile.name,
          notifyService: s.uuid,
          notify: notify,
          writeService: s.uuid,
          write: write,
        );
      }
    }
  }

  final candidates = services.where((s) => !_systemServices.contains(s.uuid));
  for (final s in candidates) {
    final notify = s.characteristics.where(isNotifiable).firstOrNull;
    final write = s.characteristics.where(isWritable).firstOrNull;
    if (notify != null && write != null) {
      return channelFor(
        notifyService: s.uuid,
        notify: notify,
        writeService: s.uuid,
        write: write,
      );
    }
  }
  return null;
}
