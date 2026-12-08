import 'package:cupertino_ui/cupertino_ui.dart';

import '../extensions/context_extensions.dart';

/// iOS icon button: a plain tinted icon with the native press fade and a
/// 44 pt hit target. [filled] draws a gray circle behind it (like the
/// "more" buttons in iOS navigation bars).
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.semanticLabel,
    this.color,
    this.size = 22,
    this.filled = false,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final String? semanticLabel;
  final Color? color;
  final double size;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Widget child = IconTheme.merge(
      data: IconThemeData(color: color ?? colors.primary, size: size),
      child: icon,
    );
    if (filled) {
      child = Container(
        width: size + 14,
        height: size + 14,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.surfaceContainerHigh,
          shape: BoxShape.circle,
        ),
        child: child,
      );
    }
    return Semantics(
      label: semanticLabel,
      button: true,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        minimumSize: const Size(44, 44),
        onPressed: onPressed,
        child: child,
      ),
    );
  }
}
