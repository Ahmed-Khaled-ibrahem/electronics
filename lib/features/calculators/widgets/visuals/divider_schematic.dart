import 'dart:ui' show PathMetric;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/extensions/context_extensions.dart';

/// Animated voltage-divider schematic: current dots flow from Vin through
/// R1 and R2 to ground; a level bar shows Vout / Vin.
class DividerSchematic extends StatefulWidget {
  const DividerSchematic({
    super.key,
    required this.ratio,
    required this.color,
    required this.active,
  });

  /// Vout / Vin in 0..1, or null when unknown.
  final double? ratio;
  final Color color;
  final bool active;

  @override
  State<DividerSchematic> createState() => _DividerSchematicState();
}

class _DividerSchematicState extends State<DividerSchematic>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flow = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat();

  @override
  void dispose() {
    _flow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = context.colors.onSurface;
    return SizedBox(
      height: 230,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: RepaintBoundary(
              child: CustomPaint(
                size: Size.infinite,
                painter: _SchematicPainter(
                  flow: _flow,
                  color: widget.color,
                  ink: onSurface,
                  active: widget.active,
                ),
              ),
            ),
          ),
          Expanded(
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: widget.ratio ?? 0),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) =>
                  _LevelBar(value: value, color: widget.color),
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelBar extends StatelessWidget {
  const _LevelBar({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '${(value * 100).toStringAsFixed(1)}%',
          style: TextStyle(color: color, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: Container(
            width: 30,
            alignment: Alignment.bottomCenter,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: color.withValues(alpha: 0.4)),
            ),
            child: FractionallySizedBox(
              heightFactor: value.clamp(0.0, 1.0),
              widthFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [color, color.withValues(alpha: 0.6)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.6),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Vout',
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SchematicPainter extends CustomPainter {
  _SchematicPainter({
    required this.flow,
    required this.color,
    required this.ink,
    required this.active,
  }) : super(repaint: flow);

  final Animation<double> flow;
  final Color color;
  final Color ink;
  final bool active;

  // Wire geometry depends only on size; cache its metrics across frames.
  Size? _metricsSize;
  List<PathMetric> _metrics = const [];

  void _label(
    Canvas canvas,
    String text,
    Offset at,
    Color c, {
    bool bold = false,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: c,
          fontSize: 13,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, at - Offset(0, tp.height / 2));
  }

  Path _zigzag(double x, double top, double bottom) {
    final path = Path()..moveTo(x, top);
    const zigs = 6;
    final step = (bottom - top) / zigs;
    for (var i = 0; i < zigs; i++) {
      path.lineTo(x + (i.isEven ? 10 : -10), top + step * (i + 0.5));
    }
    path.lineTo(x, bottom);
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width * 0.35;
    final top = 18.0;
    final bottom = size.height - 26;
    final mid = (top + bottom) / 2;
    final wire = Paint()
      ..color = ink.withValues(alpha: 0.8)
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;
    final res = Paint()
      ..color = color
      ..strokeWidth = 2.6
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;

    final r1Top = top + (mid - top) * 0.25;
    final r1Bottom = top + (mid - top) * 0.8;
    final r2Top = mid + (bottom - mid) * 0.2;
    final r2Bottom = mid + (bottom - mid) * 0.75;

    final path = Path()
      ..moveTo(x, top)
      ..lineTo(x, r1Top)
      ..addPath(_zigzag(x, r1Top, r1Bottom), Offset.zero)
      ..moveTo(x, r1Bottom)
      ..lineTo(x, r2Top)
      ..addPath(_zigzag(x, r2Top, r2Bottom), Offset.zero)
      ..moveTo(x, r2Bottom)
      ..lineTo(x, bottom);
    canvas.drawPath(
      Path()
        ..moveTo(x, top)
        ..lineTo(x, r1Top),
      wire,
    );
    canvas.drawPath(_zigzag(x, r1Top, r1Bottom), res);
    canvas.drawPath(
      Path()
        ..moveTo(x, r1Bottom)
        ..lineTo(x, r2Top),
      wire,
    );
    canvas.drawPath(_zigzag(x, r2Top, r2Bottom), res);
    canvas.drawPath(
      Path()
        ..moveTo(x, r2Bottom)
        ..lineTo(x, bottom),
      wire,
    );

    // Vin terminal, Vout tap, ground.
    canvas.drawCircle(Offset(x, top), 5, Paint()..color = ink);
    _label(canvas, 'Vin', Offset(x + 12, top), ink, bold: true);
    canvas.drawLine(
      Offset(x, mid),
      Offset(size.width - 8, mid),
      Paint()
        ..color = color
        ..strokeWidth = 2.2,
    );
    canvas.drawCircle(Offset(x, mid), 4.5, Paint()..color = color);
    canvas.drawCircle(Offset(size.width - 8, mid), 5, Paint()..color = color);
    _label(
      canvas,
      'Vout',
      Offset(size.width - 48, mid - 14),
      color,
      bold: true,
    );
    _label(canvas, 'R1', Offset(x + 18, (r1Top + r1Bottom) / 2), color);
    _label(canvas, 'R2', Offset(x + 18, (r2Top + r2Bottom) / 2), color);
    for (var i = 0; i < 3; i++) {
      final w = 22.0 - i * 7;
      canvas.drawLine(
        Offset(x - w / 2, bottom + i * 5),
        Offset(x + w / 2, bottom + i * 5),
        wire,
      );
    }

    // Current dots along the main wire.
    if (!active) return;
    final dot = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5);
    if (_metricsSize != size) {
      _metricsSize = size;
      _metrics = path.computeMetrics().toList();
    }
    for (final metric in _metrics) {
      final len = metric.length;
      for (var d = (flow.value * 26) % 26; d < len; d += 26) {
        final pos = metric.getTangentForOffset(d)?.position;
        if (pos != null) canvas.drawCircle(pos, 3.2, dot);
      }
    }
  }

  @override
  bool shouldRepaint(_SchematicPainter old) =>
      old.color != color || old.ink != ink || old.active != active;
}
