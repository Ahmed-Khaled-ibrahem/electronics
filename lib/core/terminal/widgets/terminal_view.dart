import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/terminal_message.dart';
import '../terminal_settings_provider.dart';
import 'message_list.dart';
import 'terminal_composer.dart';
import 'terminal_empty.dart';

/// The chat-style serial terminal: message log above, composer below.
/// Transport-agnostic: the feature supplies [messages] and [onSend].
class TerminalView extends ConsumerWidget {
  const TerminalView({
    super.key,
    required this.terminalId,
    required this.messages,
    required this.connected,
    required this.onSend,
  });

  final String terminalId;
  final List<TerminalMessage> messages;
  final bool connected;
  final Future<bool> Function(List<int> bytes) onSend;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(terminalSettingsProvider(terminalId));
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => FocusScope.of(context).unfocus(),
            child: messages.isEmpty
                ? const TerminalEmpty()
                : MessageList(messages: messages, settings: settings),
          ),
        ),
        TerminalComposer(
          terminalId: terminalId,
          enabled: connected,
          onSend: onSend,
        ),
      ],
    );
  }
}
