import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../constants/app_constants.dart';
import '../localization/generated/app_localizations.dart';
import '../widgets/app_toast.dart';

/// Shares a short invitation with both store links through the native share
/// sheet. If sharing isn't available, the text is copied instead.
abstract final class AppSharer {
  /// [origin] is the tapped widget's context: iPad and macOS anchor the
  /// share popover to it.
  static Future<void> shareApp(
    BuildContext origin,
    AppLocalizations l10n,
  ) async {
    final text =
        '${l10n.shareAppMessage}\n'
        'Android: ${AppConstants.playStoreAppUrl}\n'
        'iPhone: ${AppConstants.appStoreAppUrl}';
    final box = origin.findRenderObject() as RenderBox?;
    final rect = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: text,
          subject: AppConstants.appName,
          sharePositionOrigin: rect,
        ),
      );
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: text));
      AppToast.info(l10n.linkCopied);
    }
  }
}
