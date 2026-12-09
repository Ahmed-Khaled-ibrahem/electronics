import '../../../core/terminal/models/terminal_message.dart';
import '../../../core/terminal/models/terminal_status.dart';

class ClassicSessionState {
  const ClassicSessionState({
    this.status = TerminalStatus.connecting,
    this.messages = const [],
  });

  final TerminalStatus status;
  final List<TerminalMessage> messages;

  ClassicSessionState copyWith({
    TerminalStatus? status,
    List<TerminalMessage>? messages,
  }) => ClassicSessionState(
    status: status ?? this.status,
    messages: messages ?? this.messages,
  );
}
