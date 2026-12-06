import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/animations/app_animations.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/widgets/section_header.dart';
import 'widgets/about_links.dart';
import 'widgets/developer_signature.dart';
import 'widgets/language_selector.dart';
import 'widgets/settings_header.dart';
import 'widgets/theme_selector.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final gap = AppSizes.xl.verticalSpace;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              AppSizes.lg.w,
              AppSizes.sm.h,
              AppSizes.lg.w,
              AppSizes.xxl.h,
            ),
            children: [
              const SettingsHeader(),
              gap,
              SectionHeader(title: l10n.settingsAppearance)
                  .fadeSlideIn(index: 2),
              const ThemeSelector().fadeSlideIn(index: 3),
              gap,
              SectionHeader(title: l10n.settingsLanguage).fadeSlideIn(index: 4),
              const LanguageSelector().fadeSlideIn(index: 5),
              gap,
              SectionHeader(title: l10n.settingsAbout).fadeSlideIn(index: 6),
              const AboutLinks().fadeSlideIn(index: 7),
              AppSizes.xxl.verticalSpace,
              const DeveloperSignature(),
            ],
          ),
        ),
      ),
    );
  }
}
