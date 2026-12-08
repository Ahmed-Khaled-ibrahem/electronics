import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/theme_mode_provider.dart';
import 'option_selector.dart';

class ThemeSelector extends ConsumerWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return OptionSelector<AppThemeMode>(
      header: l10n.settingsAppearance,
      selected: ref.watch(themeModeProvider),
      onSelected: ref.read(themeModeProvider.notifier).setThemeMode,
      options: [
        (
          value: AppThemeMode.system,
          icon: CupertinoIcons.circle_lefthalf_fill,
          label: l10n.systemDefault,
        ),
        (
          value: AppThemeMode.light,
          icon: CupertinoIcons.sun_max,
          label: l10n.themeLight,
        ),
        (
          value: AppThemeMode.dark,
          icon: CupertinoIcons.moon,
          label: l10n.themeDark,
        ),
      ],
    );
  }
}
