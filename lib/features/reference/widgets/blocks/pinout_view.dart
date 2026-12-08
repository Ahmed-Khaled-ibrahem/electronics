import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../models/ref_block.dart';

/// Pinout drawing from a ```pinout block: a chip (DIP, numbered counter-
/// clockwise from the notch) or a board body with labelled pins on each side.
/// Tap a pin to see its details. Always laid out left-to-right.
class PinoutView extends StatefulWidget {
  const PinoutView({super.key, required this.block});

  final PinoutBlock block;

  @override
  State<PinoutView> createState() => _PinoutViewState();
}

class _PinoutViewState extends State<PinoutView> {
  /// (isLeft, index) of the tapped pin.
  (bool, int)? _selected;

  static const _bodyColor = Color(0xFF23272E);

  int _number(bool isLeft, int i) {
    final b = widget.block;
    if (isLeft) return i + 1;
    return b.isDip ? b.left.length + b.right.length - i : i + 1;
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.block;
    final rows = b.left.length > b.right.length
        ? b.left.length
        : b.right.length;
    final rowHeight = 30.h.clamp(26.0, 34.0);
    final bodyWidth = (b.isDip ? 72.w : 96.w).clamp(64.0, 120.0);
    final selected = _selected;
    final selectedPin = selected == null
        ? null
        : (selected.$1 ? b.left : b.right)[selected.$2];

    Widget side(bool isLeft) {
      final pins = isLeft ? b.left : b.right;
      return Expanded(
        child: Column(
          children: [
            for (final (i, pin) in pins.indexed)
              _PinRow(
                pin: pin,
                number: b.isDip ? _number(isLeft, i) : null,
                isLeft: isLeft,
                height: rowHeight,
                selected: selected == (isLeft, i),
                onTap: () => setState(
                  () =>
                      _selected = selected == (isLeft, i) ? null : (isLeft, i),
                ),
              ),
          ],
        ),
      );
    }

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        padding: EdgeInsets.all(AppSizes.md.r),
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
          border: Border.all(color: context.colors.outlineVariant),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                side(true),
                Container(
                  width: bodyWidth,
                  height: rows * rowHeight + AppSizes.md.h * 2,
                  margin: EdgeInsets.only(top: 0, bottom: 0),
                  decoration: BoxDecoration(
                    color: _bodyColor,
                    borderRadius: BorderRadius.circular(
                      b.isDip ? AppSizes.radiusSm.r : AppSizes.radiusMd.r,
                    ),
                  ),
                  transform: Matrix4.translationValues(0, -AppSizes.md.h, 0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (b.isDip)
                        Positioned(
                          top: -10.r,
                          child: Container(
                            width: 20.r,
                            height: 20.r,
                            decoration: BoxDecoration(
                              color: context.colors.surfaceContainerLow,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      RotatedBox(
                        quarterTurns: 3,
                        child: Text(
                          b.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: monoStyle(
                            size: 16.sp,
                            color: CupertinoColors.white.withValues(
                              alpha: 0.85,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                side(false),
              ],
            ),
            AnimatedSize(
              duration: AppDurations.normal,
              curve: AppCurves.standard,
              child: selectedPin == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: EdgeInsets.only(top: AppSizes.sm.h),
                      child: _PinInfo(
                        pin: selectedPin,
                        number: _number(selected!.$1, selected.$2),
                        showNumber: b.isDip,
                      ),
                    ),
            ),
            AppSizes.sm.verticalSpace,
            _Legend(kinds: {...b.left, ...b.right}.map((p) => p.kind).toSet()),
          ],
        ),
      ),
    );
  }
}

Color pinColor(BuildContext context, PinKind kind) => switch (kind) {
  PinKind.power => context.colors.error,
  PinKind.ground => context.colors.onSurface,
  PinKind.nc => context.colors.outline,
  _ => context.colors.primary,
};

String pinKindLabel(PinKind kind) => switch (kind) {
  PinKind.power => 'PWR',
  PinKind.ground => 'GND',
  PinKind.gpio => 'GPIO',
  PinKind.analog => 'ADC',
  PinKind.pwm => 'PWM',
  PinKind.comm => 'COMM',
  PinKind.control => 'CTRL',
  PinKind.nc => 'NC',
  PinKind.other => 'PIN',
};

class _PinRow extends StatelessWidget {
  const _PinRow({
    required this.pin,
    required this.number,
    required this.isLeft,
    required this.height,
    required this.selected,
    required this.onTap,
  });

  final Pin pin;
  final int? number;
  final bool isLeft;
  final double height;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = pinColor(context, pin.kind);
    final label = Flexible(
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: EdgeInsets.symmetric(horizontal: AppSizes.xs.w, vertical: 1),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.15)
              : const Color(0x00000000),
          borderRadius: BorderRadius.circular(AppSizes.radiusSm.r),
        ),
        child: Text(
          pin.label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: isLeft ? TextAlign.right : TextAlign.left,
          style: monoStyle(
            size: 13.sp.clamp(11.0, 15.0),
            color: selected ? color : context.colors.onSurface,
            weight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
    final stub = AnimatedContainer(
      duration: AppDurations.fast,
      width: selected ? 22.w : 16.w,
      height: 8,
      decoration: BoxDecoration(
        color: color.withValues(alpha: pin.kind == PinKind.nc ? 0.4 : 1),
        borderRadius: BorderRadius.circular(2),
      ),
    );
    final num = number == null
        ? null
        : SizedBox(
            width: 18.w,
            child: Text(
              '$number',
              textAlign: TextAlign.center,
              style: monoStyle(
                size: 10.sp.clamp(9.0, 12.0),
                color: context.colors.onSurfaceVariant,
              ),
            ),
          );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        height: height,
        child: Row(
          mainAxisAlignment: isLeft
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          children: isLeft
              ? [label, AppSizes.xs.horizontalSpace, ?num, stub]
              : [stub, ?num, AppSizes.xs.horizontalSpace, label],
        ),
      ),
    );
  }
}

class _PinInfo extends StatelessWidget {
  const _PinInfo({
    required this.pin,
    required this.number,
    required this.showNumber,
  });

  final Pin pin;
  final int number;
  final bool showNumber;

  @override
  Widget build(BuildContext context) {
    final color = pinColor(context, pin.kind);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.md.w,
        vertical: AppSizes.sm.h,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppSizes.radiusMd.r),
      ),
      child: Text(
        [
          if (showNumber) '#$number',
          pin.label,
          pinKindLabel(pin.kind),
        ].join('  ·  '),
        style: monoStyle(size: 14.sp, color: color),
      ),
    ).popIn();
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.kinds});

  final Set<PinKind> kinds;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppSizes.md.w,
      runSpacing: AppSizes.xs.h,
      children: [
        for (final kind in PinKind.values.where(kinds.contains))
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: pinColor(context, kind),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              AppSizes.xs.horizontalSpace,
              Text(
                pinKindLabel(kind),
                style: monoStyle(
                  size: 11.sp.clamp(10.0, 13.0),
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
