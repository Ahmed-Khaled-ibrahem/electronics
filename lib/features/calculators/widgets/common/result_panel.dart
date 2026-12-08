import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import 'calc_accent.dart';
import '../../../../core/theme/app_text_styles.dart';

/// The main "instrument display" result: solid accent, faint circuit
/// pattern, glowing digital value that rolls in when it changes.
class ResultPanel extends StatelessWidget {
  const ResultPanel({
    super.key,
    required this.label,
    required this.value,
    this.caption,
    this.error,
    this.footer,
  });

  final String label;

  /// Already formatted value with unit, or null for "nothing yet".
  final String? value;
  final String? caption;

  /// Shown instead of the value when set.
  final String? error;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    final onColor = error != null
        ? context.colors.onError
        : context.colors.onPrimary;
    final hasValue = value != null && error == null;
    final display = error != null ? '!' : (value ?? '—');
    final sub =
        error ?? caption ?? (value == null ? context.l10n.enterValues : null);

    return AnimatedContainer(
      duration: AppDurations.normal,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusXl.r),
        color: error != null ? context.colors.error : accent,
        boxShadow: [
          BoxShadow(
            color: context.colors.shadow.withValues(
              alpha: hasValue ? 0.18 : 0.08,
            ),
            blurRadius: hasValue ? 18 : 8,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(painter: _CircuitPatternPainter()),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppSizes.xl.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: context.textTheme.labelMedium.copyWith(
                    color: onColor.withValues(alpha: 0.85),
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                AppSizes.sm.verticalSpace,
                AnimatedSwitcher(
                  duration: AppDurations.normal,
                  switchInCurve: AppCurves.standard,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween(
                        begin: const Offset(0, 0.35),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  layoutBuilder: (current, previous) => Stack(
                    alignment: AlignmentDirectional.centerStart,
                    children: [...previous, ?current],
                  ),
                  child: FittedBox(
                    key: ValueKey(display),
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(
                        display,
                        style:
                            digitalStyle(
                              size: 34.sp.clamp(28.0, 44.0),
                              color: onColor,
                            ).copyWith(
                              shadows: [
                                Shadow(
                                  color: onColor.withValues(alpha: 0.6),
                                  blurRadius: 16,
                                ),
                              ],
                            ),
                      ),
                    ),
                  ),
                ),
                if (sub != null) ...[
                  AppSizes.xs.verticalSpace,
                  Text(
                    sub,
                    style: context.textTheme.bodySmall.copyWith(
                      color: onColor.withValues(alpha: 0.85),
                    ),
                  ),
                ],
                if (footer != null) ...[AppSizes.md.verticalSpace, footer!],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Faint PCB-like traces drawn once behind the result.
class _CircuitPatternPainter extends CustomPainter {
  const _CircuitPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = CupertinoColors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final dot = Paint()..color = CupertinoColors.white.withValues(alpha: 0.12);
    const step = 46.0;
    var row = 0;
    for (var y = 18.0; y < size.height; y += step, row++) {
      final path = Path()..moveTo(size.width * 0.45, y);
      var x = size.width * 0.45;
      var up = row.isEven;
      while (x < size.width) {
        final nx = x + step;
        path.lineTo(nx - 12, y);
        path.lineTo(nx, y + (up ? -12 : 12));
        x = nx;
        up = !up;
        if (x > size.width * 0.8) break;
      }
      canvas.drawPath(path, paint);
      canvas.drawCircle(Offset(size.width * 0.45, y), 3.5, dot);
    }
  }

  @override
  bool shouldRepaint(_CircuitPatternPainter oldDelegate) => false;
}
