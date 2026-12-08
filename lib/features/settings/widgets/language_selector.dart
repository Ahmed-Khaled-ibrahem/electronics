import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/localization/locale_provider.dart';
import 'option_selector.dart';

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return OptionSelector<AppLanguage>(
      header: l10n.settingsLanguage,
      selected: ref.watch(appLanguageProvider),
      onSelected: ref.read(appLanguageProvider.notifier).setLanguage,
      options: [
        (
          value: AppLanguage.system,
          icon: CupertinoIcons.device_phone_portrait,
          label: l10n.systemDefault,
        ),
        (
          value: AppLanguage.english,
          icon: CupertinoIcons.textformat,
          label: l10n.languageEnglish,
        ),
        (
          value: AppLanguage.arabic,
          icon: CupertinoIcons.textformat_alt,
          label: l10n.languageArabic,
        ),
      ],
    );
  }
}
