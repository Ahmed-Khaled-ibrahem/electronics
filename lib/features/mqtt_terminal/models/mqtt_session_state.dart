import '../../../core/terminal/models/terminal_message.dart';
import '../../../core/terminal/models/terminal_status.dart';

/// Whether the board itself is on the broker, from its retained status
/// topic. [unknown] until the first status message arrives (older sketches
/// may never send one).
enum DevicePresence { unknown, online, offline }

class MqttSessionState {
  const MqttSessionState({
    this.status = TerminalStatus.connecting,
    this.presence = DevicePresence.unknown,
    this.messages = const [],
  });

  /// Connection to the broker.
  final TerminalStatus status;
  final DevicePresence presence;
  final List<TerminalMessage> messages;

  MqttSessionState copyWith({
    TerminalStatus? status,
    DevicePresence? presence,
    List<TerminalMessage>? messages,
  }) => MqttSessionState(
    status: status ?? this.status,
    presence: presence ?? this.presence,
    messages: messages ?? this.messages,
  );
}
