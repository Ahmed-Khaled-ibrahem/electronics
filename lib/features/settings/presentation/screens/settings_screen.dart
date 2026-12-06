import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/locale_provider.dart';
import '../../../../core/theme/theme_mode_provider.dart';
import '../../../../core/widgets/app_toast.dart';
import '../widgets/settings_section.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navSettings)),
      body: ListView(
        padding: EdgeInsets.all(AppSizes.lg.r),
        children: [
          SettingsSection(
            title: l10n.settingsAppearance,
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                selected: {themeMode},
                onSelectionChanged: (selection) async {
                  await ref
                      .read(themeModeProvider.notifier)
                      .setThemeMode(selection.first);
                  AppToast.success(l10n.themeChanged);
                },
                segments: [
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: const Icon(Symbols.brightness_auto_rounded),
                    label: Text(l10n.themeSystem),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: const Icon(Symbols.light_mode_rounded),
                    label: Text(l10n.themeLight),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: const Icon(Symbols.dark_mode_rounded),
                    label: Text(l10n.themeDark),
                  ),
                ],
              ),
            ),
          ).fadeSlideIn(),
          AppSizes.xl.verticalSpace,
          SettingsSection(
            title: l10n.settingsLanguage,
            child: RadioGroup<String>(
              groupValue: locale.languageCode,
              onChanged: (code) async {
                if (code == null) return;
                await ref.read(localeProvider.notifier).setLocale(Locale(code));
                // Read the new strings after the rebuild so the toast is in the new language.
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (context.mounted) {
                    AppToast.success(context.l10n.languageChanged);
                  }
                });
              },
              child: Card(
                child: Column(
                  children: [
                    RadioListTile<String>(
                      value: AppConstants.english,
                      title: Text(l10n.languageEnglish),
                      secondary: const Icon(Symbols.translate_rounded),
                    ),
                    const Divider(),
                    RadioListTile<String>(
                      value: AppConstants.arabic,
                      title: Text(l10n.languageArabic),
                      secondary: const Icon(Symbols.translate_rounded),
                    ),
                  ],
                ),
              ),
            ),
          ).fadeSlideIn(index: 1),
        ],
      ),
    );
  }
}
