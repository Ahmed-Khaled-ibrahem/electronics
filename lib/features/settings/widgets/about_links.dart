import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/app_sharer.dart';
import '../../../core/utils/launcher.dart';
import 'settings_section.dart';
import 'settings_tile.dart';

/// Rate and share the app, the developer's other apps, and contact email.
class AboutLinks extends StatelessWidget {
  const AboutLinks({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsSection(
      header: l10n.settingsAbout,
      children: [
        if (Launcher.canRateApp)
          SettingsTile(
            icon: CupertinoIcons.star_fill,
            title: l10n.rateApp,
            subtitle: l10n.rateAppSubtitle,
            trailingIcon: CupertinoIcons.arrow_up_right,
            onTap: () => Launcher.openRateApp(l10n),
          ),
        // Builder: the share sheet anchors to this row on iPad/macOS.
        Builder(
          builder: (tileContext) => SettingsTile(
            icon: CupertinoIcons.square_arrow_up,
            title: l10n.shareApp,
            subtitle: l10n.shareAppSubtitle,
            onTap: () => AppSharer.shareApp(tileContext, l10n),
          ),
        ),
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
