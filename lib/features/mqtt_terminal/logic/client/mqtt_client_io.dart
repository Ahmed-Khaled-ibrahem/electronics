import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import '../../models/mqtt_broker.dart';

/// Plain TCP (phones, desktop).
MqttClient createMqttClient(MqttBroker broker, String clientId) =>
    MqttServerClient.withPort(broker.host, clientId, broker.port);
