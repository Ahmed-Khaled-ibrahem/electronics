/// ESP32 MAC address helpers. The MAC is the board's id: it names the MQTT
/// topics both sides use, so the ESP32 sketch and the app must build them
/// the same way (see `assets/reference/items/mqtt-esp32.en.md`).
abstract final class MacAddress {
  static final _nonHex = RegExp('[^0-9A-F]');

  /// `aa:bb:cc-dd ee ff` → `AABBCCDDEEFF`, or null when it isn't 12 hex
  /// digits (or is all zeros).
  static String? normalize(String input) {
    final hex = input.toUpperCase().replaceAll(RegExp(r'[\s:\-.]'), '');
    if (hex.length != 12 || hex.contains(_nonHex)) return null;
    // All zeros is what WiFi.macAddress() returns before Wi-Fi starts on
    // ESP32 core 3.x, never a real board.
    if (hex == '000000000000') return null;
    return hex;
  }

  /// `AABBCCDDEEFF` → `AA:BB:CC:DD:EE:FF`.
  static String format(String normalized) =>
      [for (var i = 0; i < 12; i += 2) normalized.substring(i, i + 2)]
          .join(':');
}

/// Topic layout shared with the ESP32 sketch:
/// - `electronics-app/<MAC>/rx`: phone → board
/// - `electronics-app/<MAC>/tx`: board → phone
/// - `electronics-app/<MAC>/status`: retained `online` / `offline` (the
///   board's last will)
class MqttTopics {
  MqttTopics(String normalizedMac) : _base = '$prefix/$normalizedMac';

  static const prefix = 'electronics-app';

  final String _base;

  String get toDevice => '$_base/rx';
  String get fromDevice => '$_base/tx';
  String get status => '$_base/status';
}
