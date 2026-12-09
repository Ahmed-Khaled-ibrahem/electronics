import 'package:cupertino_ui/cupertino_ui.dart';

import '../../animations/app_animations.dart';
import '../../extensions/context_extensions.dart';
import '../models/terminal_status.dart';

/// Slim bar under the navigation bar while a terminal is disconnected or
/// failed, with a Reconnect button. Slides open/closed with the status.
class ReconnectBanner extends StatelessWidget {
  const ReconnectBanner({
    super.key,
    required this.status,
    required this.onReconnect,
  });

  final TerminalStatus status;
  final VoidCallback onReconnect;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final visible =
        status == TerminalStatus.disconnected ||
        status == TerminalStatus.failed;
    final label = status == TerminalStatus.failed
        ? context.l10n.statusFailed
        : context.l10n.statusDisconnected;

    return AnimatedSize(
      duration: AppDurations.normal,
      curve: AppCurves.standard,
      alignment: Alignment.topCenter,
      child: !visible
          ? const SizedBox(width: double.infinity)
          : Container(
              width: double.infinity,
              padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 4, 4),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                border: Border(
                  bottom: BorderSide(color: colors.outlineVariant, width: 0.5),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.exclamationmark_circle,
                    size: 18,
                    color: status == TerminalStatus.failed
                        ? colors.error
                        : colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(label, style: context.textTheme.bodySmall),
                  ),
                  CupertinoButton(
                    sizeStyle: CupertinoButtonSize.small,
                    onPressed: onReconnect,
                    child: Text(context.l10n.reconnect),
                  ),
                ],
              ),
            ),
    );
  }
}
