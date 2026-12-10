import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/extensions/context_extensions.dart';

/// A battery pack drawn as [series] cells per row and [parallel] rows. Pops
/// to the new layout when the counts change. Large packs are drawn capped
/// with a "+" marker.
class CellGridView extends StatelessWidget {
  const CellGridView({
    super.key,
    required this.series,
    required this.parallel,
    required this.color,
  });

  final int series;
  final int parallel;
  final Color color;

  static const maxColumns = 12;
  static const maxRows = 6;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        height: 130,
        child: AnimatedSwitcher(
          duration: AppDurations.normal,
          switchInCurve: AppCurves.emphasized,
          transitionBuilder: (child, a) =>
              ScaleTransition(scale: a, child: child),
          child: RepaintBoundary(
            key: ValueKey((series, parallel)),
            child: CustomPaint(
              size: Size.infinite,
              painter: _CellsPainter(
                series: series,
                parallel: parallel,
                color: color,
                outline: context.colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CellsPainter extends CustomPainter {
  const _CellsPainter({
    required this.series,
    required this.parallel,
    required this.color,
    required this.outline,
  });

  final int series, parallel;
  final Color color, outline;

  @override
  void paint(Canvas canvas, Size size) {
    final cols = math.min(series, CellGridView.maxColumns);
    final rows = math.min(parallel, CellGridView.maxRows);
    const gap = 6.0;
    final cellW = math.min(36.0, (size.width - gap * (cols + 1)) / cols);
    final cellH = math.min(22.0, (size.height - gap * (rows + 1)) / rows);
    final gridW = cols * cellW + (cols - 1) * gap;
    final gridH = rows * cellH + (rows - 1) * gap;
    final origin = Offset((size.width - gridW) / 2, (size.height - gridH) / 2);

    final fill = Paint()..color = color.withValues(alpha: 0.85);
    final stroke = Paint()
      ..color = outline.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final link = Paint()
      ..color = outline.withValues(alpha: 0.5)
      ..strokeWidth = 1.5;

    for (var r = 0; r < rows; r++) {
      final y = origin.dy + r * (cellH + gap);
      for (var c = 0; c < cols; c++) {
        final x = origin.dx + c * (cellW + gap);
        final body = RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, cellW - 3, cellH),
          const Radius.circular(4),
        );
        canvas
          ..drawRRect(body, fill)
          ..drawRRect(body, stroke)
          // Positive terminal nub.
          ..drawRect(
            Rect.fromLTWH(x + cellW - 3, y + cellH * 0.3, 3, cellH * 0.4),
            fill,
          );
        if (c < cols - 1) {
          canvas.drawLine(
            Offset(x + cellW, y + cellH / 2),
            Offset(x + cellW + gap, y + cellH / 2),
            link,
          );
        }
      }
    }
    // Parallel bus bars on both ends.
    if (rows > 1) {
      final top = origin.dy + cellH / 2;
      final bottom = origin.dy + gridH - cellH / 2;
      canvas
        ..drawLine(
          Offset(origin.dx - gap / 2, top),
          Offset(origin.dx - gap / 2, bottom),
          link,
        )
        ..drawLine(
          Offset(origin.dx + gridW + gap / 2, top),
          Offset(origin.dx + gridW + gap / 2, bottom),
          link,
        );
    }
    if (series > cols || parallel > rows) {
      final tp = TextPainter(
        text: TextSpan(
          text: '+',
          style: TextStyle(
            color: outline,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(size.width - tp.width - 4, 0));
    }
  }

  @override
  bool shouldRepaint(_CellsPainter old) =>
      old.series != series ||
      old.parallel != parallel ||
      old.color != color ||
      old.outline != outline;
}
