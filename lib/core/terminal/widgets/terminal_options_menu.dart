import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../extensions/context_extensions.dart';
import '../../widgets/app_icon_button.dart';
import '../models/terminal_settings.dart';
import '../terminal_settings_provider.dart';

/// The "…" pull-down in a terminal's navigation bar: display mode,
/// timestamps, clear, setup guide, plus [leadingItems] supplied by the
/// feature (reconnect, channel picker).
class TerminalOptionsMenu extends ConsumerWidget {
  const TerminalOptionsMenu({
    super.key,
    required this.terminalId,
    required this.onClear,
    required this.onGuide,
    this.leadingItems = const [],
  });

  final String terminalId;
  final VoidCallback onClear;
  final VoidCallback onGuide;
  final List<Widget> leadingItems;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = terminalSettingsProvider(terminalId);
    final settings = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    final l10n = context.l10n;
    final colors = context.colors;

    Widget? check(bool on) => on
        ? Icon(CupertinoIcons.checkmark_alt, size: 18, color: colors.primary)
        : null;

    return CupertinoMenuAnchor(
      menuChildren: [
        ...leadingItems,
        if (leadingItems.isNotEmpty) const CupertinoMenuDivider(),
        CupertinoMenuItem(
          leading: const Icon(CupertinoIcons.textformat),
          trailing: check(settings.displayMode == DisplayMode.text),
          onPressed: () =>
              notifier.update((s) => s.copyWith(displayMode: DisplayMode.text)),
          child: Text(l10n.displayText),
        ),
        CupertinoMenuItem(
          leading: const Icon(CupertinoIcons.number),
          trailing: check(settings.displayMode == DisplayMode.hex),
          onPressed: () =>
              notifier.update((s) => s.copyWith(displayMode: DisplayMode.hex)),
          child: Text(l10n.displayHex),
        ),
        CupertinoMenuItem(
          leading: const Icon(CupertinoIcons.clock),
          trailing: check(settings.showTimestamps),
          onPressed: () => notifier.update(
            (s) => s.copyWith(showTimestamps: !s.showTimestamps),
          ),
          child: Text(l10n.showTimestamps),
        ),
        const CupertinoMenuDivider(),
        CupertinoMenuItem(
          leading: const Icon(CupertinoIcons.book),
          onPressed: onGuide,
          child: Text(l10n.setupGuide),
        ),
        CupertinoMenuItem(
          leading: const Icon(CupertinoIcons.trash),
          isDestructiveAction: true,
          onPressed: onClear,
          child: Text(l10n.clearLog),
        ),
      ],
      builder: (context, controller, child) => AppIconButton(
        icon: const Icon(CupertinoIcons.ellipsis_circle),
        semanticLabel: l10n.terminalOptions,
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
      ),
    );
  }
}
