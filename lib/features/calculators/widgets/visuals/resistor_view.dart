import 'package:flutter/foundation.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../logic/resistor_color.dart';
import '../../../../core/extensions/context_extensions.dart';

/// A through-hole resistor drawing whose band colors cross-fade on change.
/// Tapping a band reports its index through [onBandTap].
class ResistorView extends StatefulWidget {
  const ResistorView({
    super.key,
    required this.bands,
    this.selectedBand,
    this.onBandTap,
  });

  final List<BandColor> bands;
  final int? selectedBand;
  final ValueChanged<int>? onBandTap;

  @override
  State<ResistorView> createState() => _ResistorViewState();
}

class _ResistorViewState extends State<ResistorView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.normal,
    value: 1,
  );
  late List<Color> _from = _colors(widget.bands);

  List<Color> _colors(List<BandColor> bands) => [
    for (final b in bands) b.color,
  ];

  @override
  void didUpdateWidget(ResistorView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.bands.length != widget.bands.length) {
      _from = _colors(widget.bands);
      _controller.value = 1;
    } else if (!listEquals(oldWidget.bands, widget.bands)) {
      _from = _ResistorPainter.lerpColors(
        _colors(oldWidget.bands),
        _from,
        _colors(oldWidget.bands),
        _controller.value,
      );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 3.2,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;
          return GestureDetector(
            onTapDown: widget.onBandTap == null
                ? null
                : (d) {
                    final i = _ResistorPainter.bandIndexAt(
                      d.localPosition,
                      size,
                      widget.bands.length,
                    );
                    if (i != null) widget.onBandTap!(i);
                  },
            child: RepaintBoundary(
              child: CustomPaint(
                size: size,
                painter: _ResistorPainter(
                  animation: _controller,
                  from: _from,
                  to: _colors(widget.bands),
                  selected: widget.selectedBand,
                  precision: widget.bands.length > 4,
                  highlight: context.colors.primary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ResistorPainter extends CustomPainter {
  _ResistorPainter({
    required this.animation,
    required this.from,
    required this.to,
    required this.selected,
    required this.precision,
    required this.highlight,
  }) : super(repaint: animation);

  final Animation<double> animation;
  final List<Color> from;
  final List<Color> to;
  final int? selected;
  final bool precision;
  final Color highlight;

  static List<Color> lerpColors(
    List<Color> fallback,
    List<Color> a,
    List<Color> b,
    double t,
  ) => [
    for (var i = 0; i < b.length; i++)
      Color.lerp(i < a.length ? a[i] : fallback[i], b[i], t)!,
  ];

  static List<double> _positions(int count) => switch (count) {
    4 => [0.27, 0.37, 0.47, 0.72],
    5 => [0.25, 0.34, 0.43, 0.52, 0.73],
    _ => [0.23, 0.32, 0.41, 0.50, 0.68, 0.77],
  };

  static Rect _body(Size size) => Rect.fromLTWH(
    size.width * 0.14,
    size.height * 0.18,
    size.width * 0.72,
    size.height * 0.64,
  );

  static Rect _bandRect(Size size, int count, int i) {
    final body = _body(size);
    final x = body.left + body.width * _positions(count)[i];
    final w = body.width * 0.065;
    return Rect.fromLTWH(x - w / 2, body.top, w, body.height);
  }

  static int? bandIndexAt(Offset p, Size size, int count) {
    for (var i = 0; i < count; i++) {
      if (_bandRect(size, count, i).inflate(size.width * 0.02).contains(p)) {
        return i;
      }
    }
    return null;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final body = _body(size);
    final colors = lerpColors(to, from, to, animation.value);

    // Leads.
    final lead = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFE0E0E0), Color(0xFF8E8E8E)],
      ).createShader(Rect.fromLTWH(0, size.height / 2 - 4, size.width, 8));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          0,
          size.height / 2 - size.height * 0.035,
          size.width,
          size.height * 0.07,
        ),
        const Radius.circular(4),
      ),
      lead,
    );

    // Body: rounded capsule with bulging end caps.
    final bodyColor = precision
        ? const Color(0xFF8DB8E8)
        : const Color(0xFFE5CFA0);
    final bodyPath = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          body.deflate(body.height * 0.08),
          Radius.circular(body.height * 0.3),
        ),
      )
      ..addOval(
        Rect.fromLTWH(body.left, body.top, body.width * 0.2, body.height),
      )
      ..addOval(
        Rect.fromLTWH(
          body.right - body.width * 0.2,
          body.top,
          body.width * 0.2,
          body.height,
        ),
      );
    canvas.drawShadow(bodyPath, CupertinoColors.black, 6, false);
    canvas.drawPath(bodyPath, Paint()..color = bodyColor);

    canvas.save();
    canvas.clipPath(bodyPath);
    for (var i = 0; i < colors.length; i++) {
      canvas.drawRect(
        _bandRect(size, colors.length, i),
        Paint()..color = colors[i],
      );
    }
    // 3D shading.
    canvas.drawRect(
      body,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            CupertinoColors.white.withValues(alpha: 0.45),
            const Color(0x00000000),
            CupertinoColors.black.withValues(alpha: 0.28),
          ],
          stops: const [0, 0.45, 1],
        ).createShader(body),
    );
    canvas.restore();

    // Selected band marker.
    if (selected != null && selected! < colors.length) {
      final r = _bandRect(size, colors.length, selected!).inflate(3);
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(4)),
        Paint()
          ..color = highlight
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
      final tip = Offset(r.center.dx, r.bottom + 4);
      canvas.drawPath(
        Path()
          ..moveTo(tip.dx, tip.dy)
          ..lineTo(tip.dx - 7, tip.dy + 9)
          ..lineTo(tip.dx + 7, tip.dy + 9)
          ..close(),
        Paint()..color = highlight,
      );
    }
  }

  @override
  bool shouldRepaint(_ResistorPainter old) =>
      old.from != from ||
      old.to != to ||
      old.selected != selected ||
      old.precision != precision ||
      old.highlight != highlight;
}
