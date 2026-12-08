import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/constants/app_sizes.dart';
import 'calc_accent.dart';

/// Oscilloscope-style dark screen with a grid; [painter] draws the traces.
class ScopeFrame extends StatelessWidget {
  const ScopeFrame({
    super.key,
    required this.painter,
    this.height,
    this.legend,
  });

  final CustomPainter painter;
  final double? height;
  final Widget? legend;

  static const Color background = Color(0xFF0A1020);

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    return Container(
      height: height ?? 180.h.clamp(150.0, 240.0),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSizes.radiusXl.r),
        border: Border.all(color: accent.withValues(alpha: 0.35), width: 1.5),
        boxShadow: [
          BoxShadow(color: accent.withValues(alpha: 0.2), blurRadius: 20),
        ],
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: RepaintBoundary(child: CustomPaint(painter: _GridPainter())),
          ),
          Positioned.fill(
            child: RepaintBoundary(child: CustomPaint(painter: painter)),
          ),
          if (legend != null)
            PositionedDirectional(top: 8, start: 12, child: legend!),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final minor = Paint()
      ..color = const Color(0x1AFFFFFF)
      ..strokeWidth = 1;
    final axis = Paint()
      ..color = const Color(0x33FFFFFF)
      ..strokeWidth = 1;
    const divisions = 10;
    for (var i = 1; i < divisions; i++) {
      final x = size.width * i / divisions;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), minor);
    }
    for (var i = 1; i < 8; i++) {
      final y = size.height * i / 8;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        i == 4 ? axis : minor,
      );
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}

/// Small colored legend entry for scope traces.
class ScopeLegend extends StatelessWidget {
  const ScopeLegend({super.key, required this.items});

  final List<({Color color, String label})> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final item in items) ...[
          Container(width: 10, height: 3, color: item.color),
          const SizedBox(width: 4),
          Text(
            item.label,
            style: TextStyle(
              color: item.color,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 10),
        ],
      ],
    );
  }
}
