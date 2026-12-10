import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mqtt_client/mqtt_client.dart';

import '../../core/constants/app_constants.dart';
import '../../core/localization/generated/app_localizations.dart';
import '../../core/localization/locale_provider.dart';
import '../../core/storage/preferences_provider.dart';
import '../../core/terminal/models/terminal_status.dart';
import '../../core/terminal/terminal_log.dart';
import 'logic/client/mqtt_client_factory.dart';
import 'logic/mac_address.dart';
import 'models/mqtt_broker.dart';
import 'models/mqtt_device.dart';
import 'models/mqtt_session_state.dart';

/// The broker, persisted. Defaults to the free public HiveMQ broker.
final mqttBrokerProvider = NotifierProvider<MqttBrokerNotifier, MqttBroker>(
  MqttBrokerNotifier.new,
);

class MqttBrokerNotifier extends Notifier<MqttBroker> {
  @override
  MqttBroker build() => MqttBroker.decode(
    ref.read(sharedPreferencesProvider).getString(PrefsKeys.mqttBroker),
  );

  void set(MqttBroker broker) {
    state = broker;
    ref
        .read(sharedPreferencesProvider)
        .setString(PrefsKeys.mqttBroker, broker.encode());
  }
}

/// Saved ESP32 boards (MAC + name), persisted, newest first.
final mqttDevicesProvider =
    NotifierProvider<MqttDevicesNotifier, List<MqttDevice>>(
      MqttDevicesNotifier.new,
    );

class MqttDevicesNotifier extends Notifier<List<MqttDevice>> {
  @override
  List<MqttDevice> build() {
    final raw = ref
        .read(sharedPreferencesProvider)
        .getString(PrefsKeys.mqttDevices);
    if (raw == null) return const [];
    try {
      return [
        for (final item in jsonDecode(raw) as List) ?MqttDevice.fromJson(item),
      ];
    } on Object {
      return const [];
    }
  }

  /// Adds [device], or renames it when its MAC is already saved.
  void save(MqttDevice device) {
    _set([device, ...state.where((d) => d.mac != device.mac)]);
  }

  void remove(String mac) => _set(state.where((d) => d.mac != mac).toList());

  void _set(List<MqttDevice> devices) {
    state = devices;
    ref
        .read(sharedPreferencesProvider)
        .setString(
          PrefsKeys.mqttDevices,
          jsonEncode([for (final d in devices) d.toJson()]),
        );
  }
}

/// One MQTT chat with a board, keyed by its normalized MAC. Connects to the
/// broker when first read and disconnects when the terminal is closed.
final mqttSessionProvider = NotifierProvider.autoDispose
    .family<MqttSessionNotifier, MqttSessionState, String>(
      MqttSessionNotifier.new,
    );

class MqttSessionNotifier extends Notifier<MqttSessionState> {
  MqttSessionNotifier(this.mac);

  final String mac;

  /// Display name, set by the screen; used in status lines.
  String name = '';

  late final TerminalLog _log;
  late final MqttTopics _topics = MqttTopics(mac);
  MqttClient? _client;
  StreamSubscription<List<MqttReceivedMessage<MqttMessage>>>? _updates;
  bool _connecting = false;

  /// True while we close the connection ourselves, so `onDisconnected`
  /// doesn't report it as lost.
  bool _closing = false;

  AppLocalizations get _l10n =>
      lookupAppLocalizations(ref.read(localeProvider));

  @override
  MqttSessionState build() {
    _log = TerminalLog(
      onChanged: (messages) {
        if (ref.mounted) state = state.copyWith(messages: messages);
      },
    );
    ref.onDispose(() {
      _log.dispose();
      _close();
    });
    Future(connect);
    return const MqttSessionState();
  }

  Future<void> connect() async {
    if (!ref.mounted || _connecting) return;
    _connecting = true;
    _close();
    state = state.copyWith(
      status: TerminalStatus.connecting,
      presence: DevicePresence.unknown,
    );

    final broker = ref.read(mqttBrokerProvider);
    final client = createMqttClient(broker, _clientId())
      ..logging(on: false)
      ..setProtocolV311()
      ..keepAlivePeriod = 30
      ..connectTimeoutPeriod = 8000;
    client.onDisconnected = _onDisconnected;
    _client = client;
    _log.addInfo(_l10n.mqttConnectingTo(broker.host));

    try {
      await client.connect();
      if (!ref.mounted || _client != client) return;
      if (client.connectionStatus?.state != MqttConnectionState.connected) {
        throw StateError('${client.connectionStatus?.returnCode}');
      }
      _updates = client.updates?.listen(_onMessages);
      client
        ..subscribe(_topics.fromDevice, MqttQos.atMostOnce)
        ..subscribe(_topics.status, MqttQos.atMostOnce);
      state = state.copyWith(status: TerminalStatus.connected);
      _log.addInfo(_l10n.mqttListening(MacAddress.format(mac)));
    } on Object catch (e) {
      if (!ref.mounted || _client != client) return;
      _close();
      state = state.copyWith(status: TerminalStatus.failed);
      _log.addError(_l10n.connectFailed(_describe(e)));
    } finally {
      _connecting = false;
    }
  }

  void disconnect() {
    _close();
    if (!ref.mounted) return;
    state = state.copyWith(
      status: TerminalStatus.disconnected,
      presence: DevicePresence.unknown,
    );
    _log.addInfo(_l10n.disconnectedFrom(name));
  }

  /// Publishes [bytes] to the board's `rx` topic. Returns true on success.
  Future<bool> send(List<int> bytes) async {
    final client = _client;
    if (client == null || !state.status.isConnected) return false;
    try {
      final payload = MqttClientPayloadBuilder();
      for (final b in bytes) {
        payload.addByte(b);
      }
      client.publishMessage(
        _topics.toDevice,
        MqttQos.atMostOnce,
        payload.payload!,
      );
      _log.addSent(bytes);
      return true;
    } on Object catch (e) {
      if (ref.mounted) _log.addError(_l10n.sendFailed(_describe(e)));
      return false;
    }
  }

  void clear() => _log.clear();

  void _onMessages(List<MqttReceivedMessage<MqttMessage>> messages) {
    if (!ref.mounted) return;
    for (final m in messages) {
      final publish = m.payload;
      if (publish is! MqttPublishMessage) continue;
      final bytes = publish.payload.message.toList();
      if (m.topic == _topics.status) {
        _onPresence(utf8.decode(bytes, allowMalformed: true).trim());
      } else {
        _log.addReceived(bytes);
      }
    }
  }

  void _onPresence(String value) {
    final presence = switch (value.toLowerCase()) {
      'online' => DevicePresence.online,
      'offline' => DevicePresence.offline,
      _ => DevicePresence.unknown,
    };
    if (presence == state.presence || presence == DevicePresence.unknown) {
      return;
    }
    state = state.copyWith(presence: presence);
    if (presence == DevicePresence.online) {
      _log.addInfo(_l10n.mqttDeviceOnline);
    } else {
      _log.addError(_l10n.mqttDeviceOffline);
    }
  }

  void _onDisconnected() {
    if (_closing || !ref.mounted || !state.status.isConnected) return;
    _updates?.cancel();
    _updates = null;
    state = state.copyWith(
      status: TerminalStatus.disconnected,
      presence: DevicePresence.unknown,
    );
    _log.addError(_l10n.connectionLost);
  }

  void _close() {
    _updates?.cancel();
    _updates = null;
    final client = _client;
    _client = null;
    if (client == null) return;
    _closing = true;
    try {
      client.disconnect();
    } on Object {
      // Already closed.
    } finally {
      _closing = false;
    }
  }

  /// Unique per connection: brokers kick an older session with the same id.
  static String _clientId() {
    final random = math.Random();
    final suffix = List.generate(
      8,
      (_) => random.nextInt(16).toRadixString(16),
    ).join();
    return 'electronics-app-$suffix';
  }

  static String _describe(Object e) {
    final text = '$e';
    return text.length > 160 ? '${text.substring(0, 160)}…' : text;
  }
}
