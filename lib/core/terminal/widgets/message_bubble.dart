import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

import '../../animations/app_animations.dart';
import '../../extensions/context_extensions.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_toast.dart';
import '../models/terminal_message.dart';
import '../models/terminal_settings.dart';

/// One message: sent lines on the end side in the accent color, received
/// lines on the start side, status lines centered. Long-press copies it.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.displayMode,
    required this.showTimestamp,
  });

  final TerminalMessage message;
  final DisplayMode displayMode;
  final bool showTimestamp;

  /// Only messages that just arrived animate in, so scrolling back through
  /// the log doesn't replay entrances.
  bool get _isFresh =>
      DateTime.now().difference(message.time) <
      const Duration(milliseconds: 700);

  String get _body => displayMode == DisplayMode.hex && !message.isStatus
      ? message.hex
      : message.text;

  String get _time {
    final t = message.time;
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(t.hour)}:${two(t.minute)}:${two(t.second)}';
  }

  void _copy(BuildContext context) {
    Clipboard.setData(ClipboardData(text: _body));
    AppToast.success(context.l10n.copied);
  }

  @override
  Widget build(BuildContext context) {
    final child = message.isStatus ? _status(context) : _bubble(context);
    return _isFresh ? child.popIn() : child;
  }

  Widget _status(BuildContext context) {
    final colors = context.colors;
    final color = message.kind == MessageKind.error
        ? colors.error
        : colors.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Center(
        child: Text(
          showTimestamp ? '$_time · ${message.text}' : message.text,
          textAlign: TextAlign.center,
          style: context.textTheme.labelSmall.copyWith(color: color),
        ),
      ),
    );
  }

  Widget _bubble(BuildContext context) {
    final colors = context.colors;
    final sent = message.kind == MessageKind.sent;
    final background = sent ? colors.primary : colors.surfaceContainerHigh;
    final foreground = sent ? colors.onPrimary : colors.onSurface;
    const radius = Radius.circular(18);
    const tail = Radius.circular(5);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Column(
        crossAxisAlignment: sent
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.78,
            ),
            child: GestureDetector(
              onLongPress: () => _copy(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadiusDirectional.only(
                    topStart: radius,
                    topEnd: radius,
                    bottomStart: sent ? radius : tail,
                    bottomEnd: sent ? tail : radius,
                  ),
                ),
                // Payloads are code-like: always left-to-right, monospace.
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    _body.isEmpty ? ' ' : _body,
                    style: monoStyle(
                      size: 15,
                      color: foreground,
                      weight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (showTimestamp)
            Padding(
              padding: const EdgeInsets.only(top: 2, left: 6, right: 6),
              child: Text(
                _time,
                style: context.textTheme.labelSmall.copyWith(
                  color: colors.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
