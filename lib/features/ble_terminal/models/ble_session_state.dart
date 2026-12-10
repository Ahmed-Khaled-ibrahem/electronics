import 'package:universal_ble/universal_ble.dart';

import '../../../core/terminal/models/terminal_message.dart';
import '../../../core/terminal/models/terminal_status.dart';
import '../../../core/ble/models/uart_channel.dart';

class BleSessionState {
  const BleSessionState({
    this.status = TerminalStatus.connecting,
    this.messages = const [],
    this.services = const [],
    this.channel,
    this.mtu = 23,
  });

  final TerminalStatus status;
  final List<TerminalMessage> messages;

  /// Discovered GATT services, for the channel picker.
  final List<BleService> services;
  final UartChannel? channel;
  final int mtu;

  /// Ready to send: connected and a write characteristic is chosen.
  bool get canSend => status.isConnected && channel != null;

  BleSessionState copyWith({
    TerminalStatus? status,
    List<TerminalMessage>? messages,
    List<BleService>? services,
    UartChannel? Function()? channel,
    int? mtu,
  }) => BleSessionState(
    status: status ?? this.status,
    messages: messages ?? this.messages,
    services: services ?? this.services,
    channel: channel == null ? this.channel : channel(),
    mtu: mtu ?? this.mtu,
  );
}
