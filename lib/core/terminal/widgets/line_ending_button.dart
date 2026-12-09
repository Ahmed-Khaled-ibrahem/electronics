import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../animations/app_animations.dart';
import '../../extensions/context_extensions.dart';
import '../../theme/app_text_styles.dart';
import '../models/terminal_settings.dart';
import '../terminal_settings_provider.dart';

/// Compact pull-down in the composer showing the line ending appended to
/// each message (`LF`), and letting the user pick another.
class LineEndingButton extends ConsumerWidget {
  const LineEndingButton({super.key, required this.terminalId});

  final String terminalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = terminalSettingsProvider(terminalId);
    final current = ref.watch(provider.select((s) => s.lineEnding));
    final colors = context.colors;

    return CupertinoMenuAnchor(
      menuChildren: [
        for (final ending in LineEnding.values)
          CupertinoMenuItem(
            onPressed: () => ref
                .read(provider.notifier)
                .update((s) => s.copyWith(lineEnding: ending)),
            trailing: ending == current
                ? Icon(
                    CupertinoIcons.checkmark_alt,
                    size: 18,
                    color: colors.primary,
                  )
                : null,
            subtitle: ending == LineEnding.none
                ? null
                : Text(ending.escaped, style: monoStyle(size: 13)),
            child: Text(
              ending == LineEnding.none
                  ? context.l10n.lineEndingNone
                  : ending.label,
            ),
          ),
      ],
      builder: (context, controller, child) => CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        minimumSize: const Size(44, 36),
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
        child: AnimatedSwitcher(
          duration: AppDurations.fast,
          transitionBuilder: (child, a) =>
              ScaleTransition(scale: a, child: child),
          child: Container(
            key: ValueKey(current),
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(
              current.label,
              style: monoStyle(
                size: 12,
                color: colors.primary,
                weight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
