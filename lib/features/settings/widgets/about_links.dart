import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/launcher.dart';
import 'settings_section.dart';
import 'settings_tile.dart';

/// Store page of the developer's other apps, and contact email.
class AboutLinks extends StatelessWidget {
  const AboutLinks({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsSection(
      header: l10n.settingsAbout,
      children: [
        SettingsTile(
          icon: CupertinoIcons.bag,
          title: l10n.moreApps,
          subtitle: l10n.moreAppsSubtitle,
          trailingIcon: CupertinoIcons.arrow_up_right,
          onTap: () => Launcher.openDeveloperStorePage(l10n),
        ),
        SettingsTile(
          icon: CupertinoIcons.mail,
          title: l10n.contactUs,
          subtitle: AppConstants.contactEmail,
          trailingIcon: CupertinoIcons.arrow_up_right,
          onTap: () => Launcher.sendEmail(AppConstants.contactEmail, l10n),
        ),
      ],
    );
  }
}
