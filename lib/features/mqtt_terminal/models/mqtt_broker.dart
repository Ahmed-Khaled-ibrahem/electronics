import 'dart:convert';

/// The MQTT broker both the app and the ESP32 connect to.
///
/// Phones and desktop use plain TCP on [port]; the browser can only open
/// WebSockets, so web uses `wss://host:wsPort/mqtt`.
class MqttBroker {
  const MqttBroker({
    required this.host,
    required this.port,
    required this.wsPort,
  });

  final String host;
  final int port;
  final int wsPort;

  /// Free public broker by HiveMQ: no account, TCP 1883, WebSocket TLS 8884.
  static const fallback = MqttBroker(
    host: 'broker.hivemq.com',
    port: 1883,
    wsPort: 8884,
  );

  String encode() => jsonEncode({'host': host, 'port': port, 'wsPort': wsPort});

  static MqttBroker decode(String? raw) {
    if (raw == null) return fallback;
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      final host = (json['host'] as String).trim();
      if (host.isEmpty) return fallback;
      return MqttBroker(
        host: host,
        port: json['port'] as int,
        wsPort: json['wsPort'] as int,
      );
    } on Object {
      return fallback;
    }
  }
}
