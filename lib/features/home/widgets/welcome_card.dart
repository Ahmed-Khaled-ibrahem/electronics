import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/electronic_part_art.dart';

/// Gradient greeting card with the animated chip as its hero art.
///
/// The chip is a [Hero] shared with the settings header.
class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final radius = BorderRadius.circular(AppSizes.radiusXl.r);
    final artSize = 128.r.clamp(104.0, 160.0);

    return Container(
          clipBehavior: Clip.antiAlias,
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
              Padding(
                padding: EdgeInsets.all(AppSizes.xl.r),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.welcomeTitle,
                            style: context.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.onPrimaryContainer,
                            ),
                          ).fadeSlideIn(index: 2),
                          AppSizes.sm.verticalSpace,
                          Text(
                            l10n.welcomeSubtitle,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: colors.onPrimaryContainer.withValues(
                                alpha: 0.8,
                              ),
                            ),
                          ).fadeSlideIn(index: 3),
                        ],
                      ),
                    ),
                    AppSizes.md.horizontalSpace,
                    Hero(
                          tag: HeroTags.appLogo,
                          child: ElectronicPartArt(size: artSize),
                        )
                        .animate(delay: AppDurations.normal)
                        .fadeIn(duration: AppDurations.slow)
                        .scaleXY(
                          begin: 0.6,
                          end: 1,
                          duration: AppDurations.slow,
                          curve: AppCurves.emphasized,
                        )
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .moveY(
                          begin: -4,
                          end: 4,
                          duration: 2.seconds,
                          curve: Curves.easeInOutSine,
                        ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: AppDurations.slow, curve: AppCurves.standard)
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
