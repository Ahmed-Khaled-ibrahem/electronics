import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import 'equal_height_row.dart';

/// A grid sliver whose rows size to their content: every card in a row gets
/// the height of the tallest one, so there is never a bottom overflow
/// whatever the font, language, text scale or screen size.
///
/// The column count comes from the available width and [maxItemWidth]
/// (at least [minColumns]), unless [columns] fixes it. Rows are built lazily.
class SliverAutoGrid extends StatelessWidget {
  const SliverAutoGrid({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.maxItemWidth = 240,
    this.minColumns = 2,
    this.columns,
    this.spacing = 12,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double maxItemWidth;
  final int minColumns;

  /// Exact column count; null picks it from the width.
  final int? columns;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.crossAxisExtent;
        final columns =
            this.columns ??
            math.max(
              minColumns,
              ((width + spacing) / (maxItemWidth + spacing)).ceil(),
            );
        final rows = (itemCount / columns).ceil();

        return SliverList.builder(
          itemCount: rows,
          itemBuilder: (context, row) => Padding(
            padding: EdgeInsets.only(bottom: row < rows - 1 ? spacing : 0),
            child: EqualHeightRow(
              spacing: spacing,
              children: [
                for (var c = 0; c < columns; c++)
                  row * columns + c < itemCount
                      ? itemBuilder(context, row * columns + c)
                      : const SizedBox.shrink(),
              ],
            ),
          ),
        );
      },
    );
  }
}
