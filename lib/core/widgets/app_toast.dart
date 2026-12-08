import 'dart:async';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'dart:ui' show ImageFilter;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';
import 'app_icon_button.dart';
import '../router/app_router.dart';

enum ToastType { success, error, warning, info }

/// The single toast design for the whole app.
///
/// Context-free: it draws into the root navigator's overlay, so it can be
/// called from widgets, callbacks or anywhere with a `Ref`.
///
/// ```dart
/// AppToast.success(context.l10n.themeChanged);
/// AppToast.error('Upload failed', title: 'Error');
/// ```
///
/// Only one toast is visible at a time; a new one replaces the current one.
abstract final class AppToast {
  static OverlayEntry? _entry;
  static GlobalKey<_ToastViewState>? _viewKey;

  static void success(String message, {String? title}) =>
      show(message, title: title, type: ToastType.success);

  static void error(String message, {String? title}) =>
      show(message, title: title, type: ToastType.error);

  static void warning(String message, {String? title}) =>
      show(message, title: title, type: ToastType.warning);

  static void info(String message, {String? title}) =>
      show(message, title: title, type: ToastType.info);

  static void show(
    String message, {
    String? title,
    ToastType type = ToastType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = rootNavigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _removeNow();
    final key = GlobalKey<_ToastViewState>();
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _ToastView(
        key: key,
        message: message,
        title: title,
        type: type,
        duration: duration,
        onDismissed: () {
          if (identical(_entry, entry)) _removeNow();
        },
      ),
    );
    _entry = entry;
    _viewKey = key;
    overlay.insert(entry);
  }

  /// Animates the current toast out.
  static void dismiss() => _viewKey?.currentState?.dismiss();

  static void _removeNow() {
    _entry?.remove();
    _entry = null;
    _viewKey = null;
  }
}

class _ToastView extends StatefulWidget {
  const _ToastView({
    super.key,
    required this.message,
    required this.type,
    required this.duration,
    required this.onDismissed,
    this.title,
  });

  final String message;
  final String? title;
  final ToastType type;
  final Duration duration;
  final VoidCallback onDismissed;

  @override
  State<_ToastView> createState() => _ToastViewState();
}

class _ToastViewState extends State<_ToastView> {
  bool _visible = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.duration, dismiss);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void dismiss() {
    if (!_visible || !mounted) return;
    _timer?.cancel();
    setState(() => _visible = false);
    Future.delayed(AppDurations.normal, widget.onDismissed);
  }

  ({Color color, IconData icon}) _style(BuildContext context) {
    final app = context.appColors;
    return switch (widget.type) {
      ToastType.success => (
        color: app.success,
        icon: CupertinoIcons.checkmark_circle_fill,
      ),
      ToastType.error => (
        color: context.colors.error,
        icon: CupertinoIcons.exclamationmark_circle_fill,
      ),
      ToastType.warning => (
        color: app.warning,
        icon: CupertinoIcons.exclamationmark_triangle_fill,
      ),
      ToastType.info => (
        color: app.info,
        icon: CupertinoIcons.info_circle_fill,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final style = _style(context);
    final colors = context.colors;

    // iOS banner: frosted, rounded, soft shadow (like a notification).
    final card = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            color: colors.bar,
            padding: EdgeInsetsDirectional.fromSTEB(
              AppSizes.md.w,
              AppSizes.md.h,
              AppSizes.xs.w,
              AppSizes.md.h,
            ),
            child: Row(
              children: [
                Icon(
                  style.icon,
                  color: style.color,
                  fill: 1,
                  size: AppSizes.iconMd.r,
                ),
                AppSizes.md.horizontalSpace,
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.title != null)
                        Text(
                          widget.title!,
                          style: context.textTheme.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      Text(widget.message, style: context.textTheme.bodyMedium),
                    ],
                  ),
                ),
                AppIconButton(
                  onPressed: dismiss,
                  size: AppSizes.iconSm.r,
                  color: colors.onSurfaceVariant,
                  icon: const Icon(CupertinoIcons.xmark),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Align(
          alignment: Alignment.topCenter,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.lg.w,
                vertical: AppSizes.sm.h,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Dismissible(
                  key: ValueKey(widget.key),
                  direction: DismissDirection.up,
                  onDismissed: (_) => widget.onDismissed(),
                  child: card,
                ),
              ),
            ),
          ),
        )
        .animate(target: _visible ? 1 : 0)
        .fadeIn(duration: AppDurations.normal, curve: AppCurves.standard)
        .slideY(
          begin: -0.4,
          end: 0,
          duration: AppDurations.normal,
          curve: AppCurves.standard,
        );
  }
}
