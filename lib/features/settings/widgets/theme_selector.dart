import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/theme_mode_provider.dart';
import 'option_selector.dart';

class ThemeSelector extends ConsumerWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return OptionSelector<ThemeMode>(
      selected: ref.watch(themeModeProvider),
      onSelected: ref.read(themeModeProvider.notifier).setThemeMode,
      options: [
        (
          value: ThemeMode.system,
          icon: Symbols.brightness_auto_rounded,
          label: l10n.systemDefault,
        ),
        (
          value: ThemeMode.light,
          icon: Symbols.light_mode_rounded,
          label: l10n.themeLight,
        ),
        (
          value: ThemeMode.dark,
          icon: Symbols.dark_mode_rounded,
          label: l10n.themeDark,
        ),
      ],
    );
  }
}
