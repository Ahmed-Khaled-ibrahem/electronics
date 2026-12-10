import 'package:universal_ble/universal_ble.dart';

import '../../../core/ble/models/uart_channel.dart';
import '../../../core/terminal/models/terminal_status.dart';

class GamepadSessionState {
  const GamepadSessionState({
    this.status = TerminalStatus.connecting,
    this.services = const [],
    this.channel,
    this.lastSent,
    this.lastReceived,
    this.error,
  });

  final TerminalStatus status;

  /// Discovered GATT services, for the channel picker.
  final List<BleService> services;
  final UartChannel? channel;

  /// The most recent line sent and received, shown in the status strip.
  final String? lastSent;
  final String? lastReceived;

  /// Why the pad can't send (no UART found, write failed), if anything.
  final String? error;

  /// Controls are live: connected and a write characteristic is chosen.
  bool get canSend => status.isConnected && channel != null;

  GamepadSessionState copyWith({
    TerminalStatus? status,
    List<BleService>? services,
    UartChannel? Function()? channel,
    String? lastSent,
    String? lastReceived,
    String? Function()? error,
  }) => GamepadSessionState(
    status: status ?? this.status,
    services: services ?? this.services,
    channel: channel == null ? this.channel : channel(),
    lastSent: lastSent ?? this.lastSent,
    lastReceived: lastReceived ?? this.lastReceived,
    error: error == null ? this.error : error(),
  );
}
