import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Rows of LED-like bits (MSB first, 8 per row). Tap a bit to toggle it.
class BitGrid extends StatelessWidget {
  const BitGrid({
    super.key,
    required this.value,
    required this.bits,
    required this.color,
    required this.onToggle,
  });

  final int value;
  final int bits;
  final Color color;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    final rows = bits ~/ 8;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = ((constraints.maxWidth - 7 * 6 - 10) / 8).clamp(
            18.0,
            40.0,
          );
          return Column(
            children: [
              for (var row = 0; row < rows; row++)
                Padding(
                  padding: EdgeInsets.only(bottom: AppSizes.md.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var col = 0; col < 8; col++) ...[
                        if (col == 4) const SizedBox(width: 10),
                        _Bit(
                          index: bits - 1 - (row * 8 + col),
                          on: (value >> (bits - 1 - (row * 8 + col))) & 1 == 1,
                          size: cell,
                          color: color,
                          onTap: onToggle,
                        ),
                        if (col < 7) const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Bit extends StatelessWidget {
  const _Bit({
    required this.index,
    required this.on,
    required this.size,
    required this.color,
    required this.onTap,
  });

  final int index;
  final bool on;
  final double size;
  final Color color;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        children: [
          AnimatedContainer(
            duration: AppDurations.normal,
            curve: AppCurves.standard,
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: on
                  ? RadialGradient(
                      center: const Alignment(-0.3, -0.3),
                      colors: [
                        Color.lerp(color, CupertinoColors.white, 0.5)!,
                        color,
                      ],
                    )
                  : null,
              color: on ? null : context.colors.surfaceContainerHighest,
              border: Border.all(
                color: on ? color : context.colors.outlineVariant,
              ),
              boxShadow: on
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.7),
                        blurRadius: 12,
                      ),
                    ]
                  : const [],
            ),
            child: Text(
              on ? '1' : '0',
              style: TextStyle(
                fontSize: size * 0.42,
                fontWeight: FontWeight.w800,
                color: on
                    ? CupertinoColors.white
                    : context.colors.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            '$index',
            style: TextStyle(
              fontSize: 9.sp.clamp(8.0, 11.0),
              color: context.colors.outline,
            ),
          ),
        ],
      ),
    );
  }
}
