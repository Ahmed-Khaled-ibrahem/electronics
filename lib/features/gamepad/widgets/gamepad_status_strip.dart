import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_text_styles.dart';

/// One line showing the last command sent and the last line the device
/// sent back, or the current problem. Lets makers see the protocol at work.
class GamepadStatusStrip extends StatelessWidget {
  const GamepadStatusStrip({
    super.key,
    required this.lastSent,
    required this.lastReceived,
    required this.error,
  });

  final String? lastSent;
  final String? lastReceived;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final label = context.textTheme.labelSmall.copyWith(
      color: colors.onSurfaceVariant,
    );
    final mono = monoStyle(size: 14, color: colors.onSurface);

    Widget field(String title, String? value) => Expanded(
      child: Row(
        children: [
          Text(title, style: label),
          const SizedBox(width: 6),
          Expanded(
            child: AnimatedSwitcher(
              duration: AppDurations.fast,
              transitionBuilder: (child, a) => ScaleTransition(
                scale: Tween(begin: 0.92, end: 1.0).animate(a),
                child: child,
              ),
              child: Directionality(
                key: ValueKey(value),
                textDirection: TextDirection.ltr,
                child: Text(
                  value ?? '—',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: context.isRtl ? TextAlign.right : TextAlign.left,
                  style: mono,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    final problem = error;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 8),
      color: colors.surfaceContainerLow,
      child: problem != null
          ? Row(
              children: [
                Icon(
                  CupertinoIcons.exclamationmark_triangle,
                  size: 16,
                  color: colors.error,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    problem,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall,
                  ),
                ),
              ],
            )
          : Row(
              children: [
                field(l10n.gamepadSent, lastSent),
                const SizedBox(width: 12),
                field(l10n.gamepadReceived, lastReceived),
              ],
            ),
    );
  }
}
