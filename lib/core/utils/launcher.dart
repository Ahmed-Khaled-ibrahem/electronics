import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_constants.dart';
import '../localization/generated/app_localizations.dart';
import '../widgets/app_toast.dart';

/// External links (store pages, email) with toast feedback on failure.
abstract final class Launcher {
  static Future<void> openUrl(String url, AppLocalizations l10n) async {
    final ok = await _launch(Uri.parse(url));
    if (!ok) AppToast.error(l10n.couldNotOpenLink);
  }

  /// The developer's page on the App Store (Apple platforms) or Google Play.
  static Future<void> openDeveloperStorePage(AppLocalizations l10n) {
    final isApple =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.macOS);
    return openUrl(
      isApple
          ? AppConstants.appStoreDeveloperUrl
          : AppConstants.playStoreDeveloperUrl,
      l10n,
    );
  }

  /// Opens the mail app; if none is available, copies the address instead.
  static Future<void> sendEmail(String email, AppLocalizations l10n) async {
    final ok = await _launch(Uri(scheme: 'mailto', path: email));
    if (ok) return;
    await Clipboard.setData(ClipboardData(text: email));
    AppToast.info(l10n.emailCopied);
  }

  static Future<bool> _launch(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
