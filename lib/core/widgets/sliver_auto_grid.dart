import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

/// A grid sliver whose rows size to their content: every card in a row gets
/// the height of the tallest one, so there is never a bottom overflow
/// whatever the font, language, text scale or screen size.
///
/// The column count comes from the available width and [maxItemWidth]
/// (at least [minColumns]). Rows are built lazily.
class SliverAutoGrid extends StatelessWidget {
  const SliverAutoGrid({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.maxItemWidth = 240,
    this.minColumns = 2,
    this.spacing = 12,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double maxItemWidth;
  final int minColumns;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.crossAxisExtent;
        final columns = math.max(
          minColumns,
          ((width + spacing) / (maxItemWidth + spacing)).ceil(),
        );
        final rows = (itemCount / columns).ceil();

        return SliverList.builder(
          itemCount: rows,
          itemBuilder: (context, row) => Padding(
            padding: EdgeInsets.only(bottom: row < rows - 1 ? spacing : 0),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var c = 0; c < columns; c++) ...[
                    if (c > 0) SizedBox(width: spacing),
                    Expanded(
                      child: row * columns + c < itemCount
                          ? itemBuilder(context, row * columns + c)
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
