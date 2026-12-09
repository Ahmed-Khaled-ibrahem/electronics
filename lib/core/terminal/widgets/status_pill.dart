import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../animations/app_animations.dart';
import '../../extensions/context_extensions.dart';
import '../models/terminal_status.dart';

/// Colored dot + label under a terminal's title. The dot pulses while
/// connecting; the label slides when the status changes.
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.status});

  final TerminalStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final (color, label) = switch (status) {
      TerminalStatus.connecting => (colors.primary, l10n.statusConnecting),
      TerminalStatus.connected => (
        context.appColors.success,
        l10n.statusConnected,
      ),
      TerminalStatus.disconnected => (colors.outline, l10n.statusDisconnected),
      TerminalStatus.failed => (colors.error, l10n.statusFailed),
    };

    Widget dot = AnimatedContainer(
      duration: AppDurations.normal,
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
    if (status.isBusy) {
      dot = dot
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .scaleXY(
            begin: 0.6,
            end: 1.2,
            duration: 600.ms,
            curve: Curves.easeInOutSine,
          );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        dot,
        const SizedBox(width: 5),
        AnimatedSwitcher(
          duration: AppDurations.normal,
          transitionBuilder: (child, a) => SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.5),
              end: Offset.zero,
            ).animate(a),
            child: child,
          ),
          child: Text(
            label,
            key: ValueKey(status),
            style: context.textTheme.labelSmall.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
