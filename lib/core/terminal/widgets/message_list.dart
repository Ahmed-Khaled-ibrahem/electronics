import 'package:cupertino_ui/cupertino_ui.dart';

import '../models/terminal_message.dart';
import '../models/terminal_settings.dart';
import 'message_bubble.dart';

/// The chat log. A reversed list keeps the newest message pinned to the
/// bottom without scroll bookkeeping, and builds only visible rows.
class MessageList extends StatelessWidget {
  const MessageList({
    super.key,
    required this.messages,
    required this.settings,
  });

  final List<TerminalMessage> messages;
  final TerminalSettings settings;

  @override
  Widget build(BuildContext context) {
    final count = messages.length;
    return CupertinoScrollbar(
      child: ListView.builder(
        reverse: true,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        itemCount: count,
        itemBuilder: (context, i) {
          final message = messages[count - 1 - i];
          return MessageBubble(
            key: ValueKey(message.id),
            message: message,
            displayMode: settings.displayMode,
            showTimestamp: settings.showTimestamps,
          );
        },
      ),
    );
  }
}
