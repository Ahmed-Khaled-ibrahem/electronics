import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../logic/resistor_color.dart';
import '../../logic/si.dart';
import '../common/color_names.dart';

/// Grid of color swatches valid for one band role, each labelled with what
/// it means for that role (digit, multiplier, tolerance or tempco).
class BandPalette extends StatelessWidget {
  const BandPalette({
    super.key,
    required this.role,
    required this.selected,
    required this.onSelected,
  });

  final BandRole role;
  final BandColor selected;
  final ValueChanged<BandColor> onSelected;

  String _meaning(BandColor c) => switch (role) {
    BandRole.digit => '${c.digit}',
    BandRole.multiplier =>
      '×${formatSi(math.pow(10, c.multiplierExp!).toDouble(), '')}',
    BandRole.tolerance => '±${formatPlain(c.tolerance!)}%',
    BandRole.tempco => '${c.tempco}ppm',
  };

  @override
  Widget build(BuildContext context) {
    final options = optionsFor(role);
    return Wrap(
      spacing: AppSizes.sm.w,
      runSpacing: AppSizes.md.h,
      alignment: WrapAlignment.center,
      children: [
        for (final (i, c) in options.indexed)
          Semantics(
            label: bandColorName(context.l10n, c),
            button: true,
            child: PressableScale(
              onTap: () => onSelected(c),
              child: SizedBox(
                width: 56.r,
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: AppDurations.normal,
                      curve: AppCurves.emphasized,
                      width: c == selected ? 44.r : 38.r,
                      height: c == selected ? 44.r : 38.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          center: const Alignment(-0.3, -0.4),
                          colors: [
                            Color.lerp(c.color, CupertinoColors.white, 0.35)!,
                            c.color,
                          ],
                        ),
                        border: Border.all(
                          color: c == selected
                              ? context.colors.primary
                              : context.colors.outlineVariant,
                          width: c == selected ? 3 : 1,
                        ),
                        // Same shadow in both states, only its colour fades:
                        // the overshooting curve would push an animated
                        // blur radius below zero, which throws.
                        boxShadow: [
                          BoxShadow(
                            color: c.color.withValues(
                              alpha: c == selected ? 0.7 : 0,
                            ),
                            blurRadius: 14,
                          ),
                        ],
                      ),
                      child: c == selected
                          ? Icon(
                              CupertinoIcons.checkmark,
                              size: 20.r,
                              color: c.color.computeLuminance() > 0.5
                                  ? CupertinoColors.black
                                  : CupertinoColors.white,
                            ).popIn()
                          : null,
                    ),
                    AppSizes.xs.verticalSpace,
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(
                        _meaning(c),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelSmall.copyWith(
                          fontWeight: c == selected
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ).slideIn(index: i),
          ),
      ],
    );
  }
}
