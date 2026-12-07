import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../models/calculator_type.dart';
import 'calculator_menu_item.dart';
import 'common/calc_accent.dart';

/// Combo-box selector: a field showing the current calculator that opens a
/// dropdown list of every calculator, anchored under it at the same width.
class CalculatorSelector extends StatefulWidget {
  const CalculatorSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final CalculatorType selected;
  final ValueChanged<CalculatorType> onSelected;

  @override
  State<CalculatorSelector> createState() => _CalculatorSelectorState();
}

class _CalculatorSelectorState extends State<CalculatorSelector> {
  final _menu = MenuController();
  bool _open = false;

  void _toggle() => _menu.isOpen ? _menu.close() : _menu.open();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accent = CalcAccent.of(context);
    final l10n = context.l10n;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSizes.lg.w,
        AppSizes.sm.h,
        AppSizes.lg.w,
        0,
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              return MenuAnchor(
                controller: _menu,
                onOpen: () => setState(() => _open = true),
                onClose: () => setState(() => _open = false),
                alignmentOffset: Offset(0, AppSizes.xs.h),
                style: MenuStyle(
                  minimumSize: WidgetStatePropertyAll(Size(width, 0)),
                  maximumSize: WidgetStatePropertyAll(
                    Size(width, MediaQuery.sizeOf(context).height * 0.6),
                  ),
                  backgroundColor: WidgetStatePropertyAll(
                    colors.surfaceContainerLow,
                  ),
                  elevation: const WidgetStatePropertyAll(6),
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: AppSizes.xs.h),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
                      side: BorderSide(color: colors.outlineVariant),
                    ),
                  ),
                ),
                menuChildren: [
                  for (final (i, type) in CalculatorType.values.indexed)
                    CalculatorMenuItem(
                      type: type,
                      width: width,
                      selected: type == widget.selected,
                      index: i,
                      onTap: () => widget.onSelected(type),
                    ),
                ],
                child: PressableScale(
                  onTap: _toggle,
                  child: AnimatedContainer(
                    duration: AppDurations.normal,
                    curve: AppCurves.standard,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.md.w,
                      vertical: AppSizes.sm.h,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
                      border: Border.all(
                        color: _open ? accent : colors.outlineVariant,
                        width: _open ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        AnimatedSwitcher(
                          duration: AppDurations.normal,
                          transitionBuilder: (child, a) =>
                              ScaleTransition(scale: a, child: child),
                          child: Container(
                            key: ValueKey(widget.selected),
                            padding: EdgeInsets.all(AppSizes.sm.r),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(
                                AppSizes.radiusMd.r,
                              ),
                            ),
                            child: Icon(
                              widget.selected.icon,
                              fill: 1,
                              size: 20.r,
                              color: accent,
                            ),
                          ),
                        ),
                        AppSizes.md.horizontalSpace,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                l10n.calculators,
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                              AnimatedSwitcher(
                                duration: AppDurations.normal,
                                layoutBuilder: (current, previous) => Stack(
                                  alignment: AlignmentDirectional.centerStart,
                                  children: [...previous, ?current],
                                ),
                                transitionBuilder: (child, a) =>
                                    SlideTransition(
                                      position: Tween(
                                        begin: const Offset(0, 0.4),
                                        end: Offset.zero,
                                      ).animate(a),
                                      child: child,
                                    ),
                                child: Text(
                                  widget.selected.title(l10n),
                                  key: ValueKey(widget.selected),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          ),
                        ),
                        AnimatedRotation(
                          turns: _open ? 0.5 : 0,
                          duration: AppDurations.normal,
                          curve: AppCurves.standard,
                          child: Icon(
                            Symbols.keyboard_arrow_down_rounded,
                            color: _open ? accent : colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
