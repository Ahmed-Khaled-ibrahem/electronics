import 'dart:async';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';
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
        icon: Symbols.check_circle_rounded,
      ),
      ToastType.error => (
        color: context.colors.error,
        icon: Symbols.error_rounded,
      ),
      ToastType.warning => (color: app.warning, icon: Symbols.warning_rounded),
      ToastType.info => (color: app.info, icon: Symbols.info_rounded),
    };
  }

  @override
  Widget build(BuildContext context) {
    final style = _style(context);
    final colors = context.colors;

    final card = Material(
      color: colors.surfaceContainerHigh,
      elevation: 6,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          border: BorderDirectional(
            start: BorderSide(color: style.color, width: 4.w),
          ),
        ),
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
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  Text(widget.message, style: context.textTheme.bodyMedium),
                ],
              ),
            ),
            IconButton(
              onPressed: dismiss,
              visualDensity: VisualDensity.compact,
              icon: Icon(
                Symbols.close_rounded,
                size: AppSizes.iconSm.r,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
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
