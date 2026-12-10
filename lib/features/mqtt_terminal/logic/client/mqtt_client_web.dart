import 'package:mqtt_client/mqtt_browser_client.dart';
import 'package:mqtt_client/mqtt_client.dart';

import '../../models/mqtt_broker.dart';

/// Browsers can only open WebSockets: `wss://host:wsPort/mqtt`.
MqttClient createMqttClient(MqttBroker broker, String clientId) =>
    MqttBrowserClient.withPort(
      'wss://${broker.host}/mqtt',
      clientId,
      broker.wsPort,
    )..websocketProtocols = MqttClientConstants.protocolsSingleDefault;
