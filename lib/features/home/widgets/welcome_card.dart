import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/electronic_part_art.dart';

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final radius = BorderRadius.circular(AppSizes.radiusXl.r);
    final artSize = 168.r.clamp(136.0, 200.0);
    // How far the chip pokes out above the card.
    final overhang = artSize * 0.38;
    final floatDuration = 2.seconds;

    final card = Container(
      clipBehavior: Clip.antiAlias,
      constraints: BoxConstraints(
        minHeight: artSize - overhang + AppSizes.lg.r,
      ),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [colors.primaryContainer, colors.tertiaryContainer],
        ),
      ),
      child: Stack(
        children: [
          // Soft decorative glows.
          PositionedDirectional(
            top: -40.r,
            end: -30.r,
            child: _Glow(
              size: 160.r,
              color: colors.primary.withValues(alpha: 0.18),
            ),
          ),
          PositionedDirectional(
            bottom: -50.r,
            start: -20.r,
            child: _Glow(
              size: 140.r,
              color: colors.tertiary.withValues(alpha: 0.14),
            ),
          ),
          // Ground shadow under the floating chip; grows as the chip sinks.
          PositionedDirectional(
            end: artSize * 0.18,
            bottom: AppSizes.md.r,
            // The shadow's strength is animated through its own color, not
            // with `.fade()`: an Opacity layer over a blurred BoxShadow trips
            // an Impeller validation error on every frame.
            child: Animate(onPlay: (c) => c.repeat(reverse: true))
                .custom(
                  begin: 0.6,
                  end: 1,
                  duration: floatDuration,
                  curve: Curves.easeInOutSine,
                  builder: (_, strength, _) => _ChipShadow(
                    width: artSize * 0.6,
                    color: colors.shadow,
                    strength: strength,
                  ),
                )
                .scaleX(
                  begin: 0.8,
                  end: 1,
                  duration: floatDuration,
                  curve: Curves.easeInOutSine,
                ),
          ),
          Padding(
            // The end side is left free for the chip.
            padding: EdgeInsetsDirectional.fromSTEB(
              AppSizes.xl.r,
              AppSizes.xl.r,
              artSize * 0.85,
              AppSizes.xl.r,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.welcomeTitle,
                  style: context.textTheme.headlineSmall.copyWith(
                    fontWeight: FontWeight.w800,
                    color: colors.onPrimaryContainer,
                  ),
                ).slideIn(index: 2),
                AppSizes.sm.verticalSpace,
                Text(
                  l10n.welcomeSubtitle,
                  style: context.textTheme.titleMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.onPrimaryContainer.withValues(alpha: 0.85),
                  ),
                ).slideIn(index: 3),
              ],
            ),
          ),
        ],
      ),
    );

    final art =
        Hero(
              tag: HeroTags.appLogo,
              child: ElectronicPartArt(size: artSize),
            )
            .animate(delay: AppDurations.normal)
            .scaleXY(
              begin: 0.85,
              end: 1,
              duration: AppDurations.slow,
              curve: AppCurves.emphasized,
            )
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .moveY(
              begin: -5,
              end: 5,
              duration: floatDuration,
              curve: Curves.easeInOutSine,
            );

    // The card sits [overhang] below the top so the chip can break out of it
    // while still being inside this widget's bounds (no clipping by parents).
    return Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: EdgeInsets.only(top: overhang),
              child: card,
            ),
            PositionedDirectional(top: 0, end: AppSizes.xs.r, child: art),
          ],
        )
        .animate()
        .scaleXY(
          begin: 0.96,
          end: 1,
          duration: AppDurations.slow,
          curve: AppCurves.standard,
        )
        .slideY(
          begin: 0.08,
          end: 0,
          duration: AppDurations.slow,
          curve: AppCurves.standard,
        );
  }
}

/// Blurred ellipse used as a ground shadow.
class _ChipShadow extends StatelessWidget {
  const _ChipShadow({
    required this.width,
    required this.color,
    this.strength = 1,
  });

  final double width;
  final Color color;

  /// 0..1 multiplier on the shadow's alpha.
  final double strength;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: width,
        height: width * 0.16,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.elliptical(width / 2, width * 0.08),
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.25 * strength),
              blurRadius: width * 0.12,
              spreadRadius: width * 0.02,
            ),
          ],
        ),
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}
