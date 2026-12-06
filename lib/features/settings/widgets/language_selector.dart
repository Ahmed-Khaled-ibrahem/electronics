import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/localization/locale_provider.dart';
import 'option_selector.dart';

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return OptionSelector<AppLanguage>(
      selected: ref.watch(appLanguageProvider),
      onSelected: ref.read(appLanguageProvider.notifier).setLanguage,
      options: [
        (
          value: AppLanguage.system,
          icon: Symbols.language_rounded,
          label: l10n.systemDefault,
        ),
        (
          value: AppLanguage.english,
          icon: Symbols.translate_rounded,
          label: l10n.languageEnglish,
        ),
        (
          value: AppLanguage.arabic,
          icon: Symbols.translate_rounded,
          label: l10n.languageArabic,
        ),
      ],
    );
  }
}
