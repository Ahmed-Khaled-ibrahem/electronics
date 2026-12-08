import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../models/ref_block.dart';

/// Truth table: inputs | outputs, with 1s lit in the accent color. Tapping a
/// row highlights it.
class TruthTableView extends StatefulWidget {
  const TruthTableView({super.key, required this.block});

  final TruthBlock block;

  @override
  State<TruthTableView> createState() => _TruthTableViewState();
}

class _TruthTableViewState extends State<TruthTableView> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final b = widget.block;
    final colors = context.colors;
    final size = 15.sp.clamp(13.0, 18.0);
    final cell = 48.w.clamp(40.0, 64.0);
    final rowHeight = 36.h.clamp(32.0, 44.0);

    Widget box(String text, {required bool header, required bool output}) {
      final on = text == '1' || text.toUpperCase() == 'H';
      return SizedBox(
        width: cell,
        height: rowHeight,
        child: Center(
          child: header
              ? Text(
                  text,
                  style: monoStyle(
                    size: size,
                    color: output ? colors.primary : colors.onSurfaceVariant,
                    weight: FontWeight.w700,
                  ),
                )
              : AnimatedContainer(
                  duration: AppDurations.normal,
                  width: 26.r,
                  height: 26.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: on
                        ? colors.primary.withValues(alpha: output ? 1 : 0.15)
                        : const Color(0x00000000),
                    borderRadius: BorderRadius.circular(AppSizes.radiusSm.r),
                  ),
                  child: Text(
                    text,
                    style: monoStyle(
                      size: size,
                      color: on && output ? colors.onPrimary : colors.onSurface,
                    ),
                  ),
                ),
        ),
      );
    }

    Widget divider() =>
        Container(width: 1.5, height: rowHeight, color: colors.outlineVariant);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  color: colors.surfaceContainerHigh,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final h in b.inputs)
                        box(h, header: true, output: false),
                      divider(),
                      for (final h in b.outputs)
                        box(h, header: true, output: true),
                    ],
                  ),
                ),
                for (final (i, row) in b.rows.indexed)
                  GestureDetector(
                    onTap: () =>
                        setState(() => _selected = _selected == i ? null : i),
                    child: AnimatedContainer(
                      duration: AppDurations.fast,
                      color: _selected == i
                          ? colors.primary.withValues(alpha: 0.1)
                          : const Color(0x00000000),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final v in row.take(b.inputs.length))
                            box(v, header: false, output: false),
                          divider(),
                          for (final v in row.skip(b.inputs.length))
                            box(v, header: false, output: true),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
