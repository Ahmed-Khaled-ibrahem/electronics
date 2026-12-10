import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import 'welcome_logo.dart';

/// Greeting card with the logo breaking out of its top edge.
///
/// One [Stack], one positioned child:
/// - the card is pushed down by [overhang] and reserves a logo-wide slot in
///   its row, so the text never runs under the chip;
/// - the logo is pinned to the top end and pokes [overhang] above the card;
/// - the card's min height comes from the logo's fixed height, so the chip
///   never hangs below it. Longer text just makes the card taller.
class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final logoSize = 136.r.clamp(116.0, 164.0);
    final overhang = logoSize * 0.22;
    final endPadding = AppSizes.md.r;
    final bottomPadding = AppSizes.lg.r;

    final card = Container(
      constraints: BoxConstraints(
        minHeight:
            WelcomeLogo.heightFor(logoSize) - overhang + bottomPadding * 0.5,
      ),
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSizes.lg.r,
        AppSizes.lg.r,
        endPadding,
        bottomPadding,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusXl.r),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [colors.primaryContainer, colors.tertiaryContainer],
        ),
      ),
      child: Row(
        children: [
          Expanded(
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
          AppSizes.sm.horizontalSpace,
          // Slot the logo floats over.
          SizedBox(width: logoSize),
        ],
      ),
    );

    return Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: EdgeInsets.only(top: overhang),
              child: card,
            ),
            PositionedDirectional(
              top: 0,
              end: endPadding,
              child: WelcomeLogo(size: logoSize),
            ),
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
