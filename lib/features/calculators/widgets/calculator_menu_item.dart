import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../models/calculator_type.dart';
import 'common/calc_accent.dart';

/// One row of the calculator dropdown: icon, title, short description and a
/// check mark on the current calculator. Rows slide in with a short stagger.
class CalculatorMenuItem extends StatelessWidget {
  const CalculatorMenuItem({
    super.key,
    required this.type,
    required this.width,
    required this.selected,
    required this.index,
    required this.onTap,
  });

  final CalculatorType type;
  final double width;
  final bool selected;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accent = CalcAccent.of(context);
    final l10n = context.l10n;

    return MenuItemButton(
      onPressed: onTap,
      style: MenuItemButton.styleFrom(
        minimumSize: Size(width, 0),
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.md.w,
          vertical: AppSizes.sm.h,
        ),
        backgroundColor: selected ? accent.withValues(alpha: 0.08) : null,
      ),
      child: SizedBox(
        width: width - AppSizes.md.w * 2,
        child: Row(
          children: [
            Icon(
              type.icon,
              size: 22.r,
              fill: selected ? 1 : 0,
              color: selected ? accent : colors.onSurfaceVariant,
            ),
            AppSizes.md.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    type.title(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? accent : colors.onSurface,
                    ),
                  ),
                  Text(
                    type.description(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (selected) ...[
              AppSizes.sm.horizontalSpace,
              Icon(Symbols.check_rounded, size: 20.r, color: accent).popIn(),
            ],
          ],
        ),
      ),
    ).slideIn(index: index);
  }
}
