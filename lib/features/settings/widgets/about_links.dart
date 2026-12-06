import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/launcher.dart';
import 'settings_tile.dart';

/// Store page of the developer's other apps, and contact email.
class AboutLinks extends StatelessWidget {
  const AboutLinks({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          SettingsTile(
            icon: Symbols.storefront_rounded,
            title: l10n.moreApps,
            subtitle: l10n.moreAppsSubtitle,
            trailingIcon: Symbols.open_in_new_rounded,
            onTap: () => Launcher.openDeveloperStorePage(l10n),
          ),
          const Divider(indent: 16, endIndent: 16),
          SettingsTile(
            icon: Symbols.mail_rounded,
            title: l10n.contactUs,
            subtitle: AppConstants.contactEmail,
            trailingIcon: Symbols.open_in_new_rounded,
            onTap: () => Launcher.sendEmail(AppConstants.contactEmail, l10n),
          ),
        ],
      ),
    );
  }
}
