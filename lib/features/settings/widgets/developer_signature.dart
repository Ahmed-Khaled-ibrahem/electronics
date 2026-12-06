import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';

/// "Crafted by" footer with the developer's name written out like a signature:
/// the name is revealed left-to-right, then an underline stroke is drawn.
class DeveloperSignature extends StatelessWidget {
  const DeveloperSignature({super.key});

  static const Duration _writeDuration = Duration(milliseconds: 1400);
  static const Duration _startDelay = Duration(milliseconds: 500);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final nameStyle = GoogleFonts.greatVibes(
      fontSize: 40.sp.clamp(32.0, 48.0),
      color: colors.primary,
      height: 1.2,
    );

    return Column(
      children: [
        Text(
          context.l10n.craftedBy,
          style: context.textTheme.labelMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ).animate(delay: _startDelay).fadeIn(duration: AppDurations.normal),
        AppSizes.xs.verticalSpace,
        // A Latin signature always writes left-to-right, even in Arabic.
        Directionality(
          textDirection: TextDirection.ltr,
          child: IntrinsicWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Script glyphs (the final "d" swash) draw past the text box;
                // the padding reserves room for them in the layout.
                Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Text(
                        AppConstants.developerName,
                        style: nameStyle,
                        textAlign: TextAlign.center,
                      ),
                    )
                    .animate(delay: _startDelay)
                    .custom(
                      duration: _writeDuration,
                      curve: Curves.easeInOutCubic,
                      builder: (context, value, child) => ClipRect(
                        clipper: _RevealClipper(value),
                        child: child,
                      ),
                    ),
                SizedBox(
                  height: 10.h,
                  child:
                      CustomPaint(
                            painter: _SwooshPainter(
                              color: colors.primary.withValues(alpha: 0.7),
                            ),
                          )
                          .animate(delay: _startDelay + _writeDuration)
                          .custom(
                            duration: AppDurations.slow,
                            curve: AppCurves.standard,
                            builder: (context, value, child) => ClipRect(
                              clipper: _RevealClipper(value),
                              child: child,
                            ),
                          ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Reveals the child from left to right without changing its layout size.
///
/// The clip extends [_overflow] beyond every edge so glyphs that paint outside
/// their box (script swashes, ascenders) are never cut, and at progress 1 the
/// whole child is visible.
class _RevealClipper extends CustomClipper<Rect> {
  const _RevealClipper(this.progress);

  final double progress;

  static const double _overflow = 24;

  @override
  Rect getClip(Size size) {
    final fullWidth = size.width + _overflow * 2;
    return Rect.fromLTRB(
      -_overflow,
      -_overflow,
      -_overflow + fullWidth * progress,
      size.height + _overflow,
    );
  }

  @override
  bool shouldReclip(_RevealClipper old) => old.progress != progress;
}

/// A slightly curved underline, thicker in the middle like a pen stroke.
class _SwooshPainter extends CustomPainter {
  const _SwooshPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.05, h * 0.75)
      ..quadraticBezierTo(w * 0.5, h * 0.05, w * 0.98, h * 0.45)
      ..quadraticBezierTo(w * 0.5, h * 0.35, w * 0.05, h * 0.75)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_SwooshPainter old) => old.color != color;
}
