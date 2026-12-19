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

  /// The developer's App Store page, on every platform.
  static Future<void> openDeveloperStorePage(AppLocalizations l10n) =>
      openUrl(AppConstants.appStoreDeveloperUrl, l10n);

  /// Whether this platform has a store page to rate. Hide "Rate" when false.
  static bool get canRateApp => _isApple || AppConstants.isOnPlayStore;

  /// This app's page in the store, ready for a review: the Play Store app on
  /// Android (falling back to the web page), the "Write a Review" sheet on
  /// Apple platforms, and the Play Store web page elsewhere.
  static Future<void> openRateApp(AppLocalizations l10n) async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      // Straight to the App Store app: the https link can land in Safari,
      // which fails where there is no App Store (the simulator).
      return openUrl(
        '${AppConstants.appStoreReviewUrl}?action=write-review',
        l10n,
      );
    }
    if (_isApple) {
      return openUrl(
        '${AppConstants.appStoreAppUrl}?action=write-review',
        l10n,
      );
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      final market = Uri.parse(
        'market://details?id=${AppConstants.androidPackageId}',
      );
      if (await _launch(market)) return;
    }
    return openUrl(AppConstants.playStoreAppUrl, l10n);
  }

  /// Opens the mail app; if none is available, copies the address instead.
  static Future<void> sendEmail(String email, AppLocalizations l10n) async {
    final ok = await _launch(Uri(scheme: 'mailto', path: email));
    if (ok) return;
    await Clipboard.setData(ClipboardData(text: email));
    AppToast.info(l10n.emailCopied);
  }

  static bool get _isApple =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  static Future<bool> _launch(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
