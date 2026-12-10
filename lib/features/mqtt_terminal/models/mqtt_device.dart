import '../logic/mac_address.dart';

/// A saved ESP32: its MAC (normalized, `AABBCCDDEEFF`) and an optional name.
class MqttDevice {
  const MqttDevice({required this.mac, this.name = ''});

  final String mac;
  final String name;

  /// `AA:BB:CC:DD:EE:FF`, for display.
  String get formattedMac => MacAddress.format(mac);

  String get displayName => name.isEmpty ? formattedMac : name;

  Map<String, Object?> toJson() => {'mac': mac, 'name': name};

  static MqttDevice? fromJson(Object? json) {
    if (json is! Map) return null;
    final mac = MacAddress.normalize('${json['mac'] ?? ''}');
    if (mac == null) return null;
    final name = json['name'];
    return MqttDevice(mac: mac, name: name is String ? name : '');
  }

  MqttDevice copyWith({String? name}) =>
      MqttDevice(mac: mac, name: name ?? this.name);
}
