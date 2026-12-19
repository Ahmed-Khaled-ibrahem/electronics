import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../constants/app_constants.dart';
import '../localization/generated/app_localizations.dart';
import '../widgets/app_toast.dart';

/// Shares a short invitation with both download links through the native share
/// sheet. If sharing isn't available, the text is copied instead.
///
/// Android and iOS use our own channel (`ShareHandler.kt`/`.swift`) because
/// share_plus can't show the app icon in the sheet's preview for plain text.
abstract final class AppSharer {
  static const _channel = MethodChannel('electronics/share');

  /// [origin] is the tapped widget's context: iPad and macOS anchor the
  /// share popover to it.
  static Future<void> shareApp(
    BuildContext origin,
    AppLocalizations l10n,
  ) async {
    final text =
        '${l10n.shareAppMessage}\n'
        'Android: ${AppConstants.androidDownloadUrl}\n'
        'iPhone: ${AppConstants.appStoreAppUrl}';
    final box = origin.findRenderObject() as RenderBox?;
    final rect = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    try {
      if (await _shareWithIcon(text, rect)) return;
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

  /// Returns false where the native handler is missing or fails.
  static Future<bool> _shareWithIcon(String text, Rect? origin) async {
    final supported =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS);
    if (!supported) return false;
    try {
      await _channel.invokeMethod<void>('shareText', {
        'text': text,
        'title': AppConstants.appName,
        if (origin != null) ...{
          'x': origin.left,
          'y': origin.top,
          'width': origin.width,
          'height': origin.height,
        },
      });
      return true;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }
}
