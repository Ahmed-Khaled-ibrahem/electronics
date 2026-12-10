import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/mode_switch.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/scope_frame.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/bode_curve_painter.dart';

enum _Kind { rc, rl }

enum _Pass { low, high }

/// First-order RC/RL low- or high-pass filter: cutoff frequency, plus the
/// gain and phase at a chosen signal frequency.
class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage>
    with SingleTickerProviderStateMixin {
  _Kind _kind = _Kind.rc;
  _Pass _pass = _Pass.low;
  final _r = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '1',
  );
  final _c = SiController(
    prefixes: Prefixes.capacitance,
    prefix: SiPrefix.nano,
    text: '100',
  );
  final _l = SiController(
    prefixes: Prefixes.inductance,
    prefix: SiPrefix.milli,
    text: '10',
  );
  final _f = SiController(
    prefixes: Prefixes.frequency,
    prefix: SiPrefix.kilo,
    text: '5',
  );
  late final AnimationController _draw = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..forward();

  @override
  void dispose() {
    _draw.dispose();
    for (final c in [_r, _c, _l, _f]) {
      c.dispose();
    }
    super.dispose();
  }

  void _redraw() {
    _draw.forward(from: 0);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = CalcAccent.of(context);
    final r = _r.value;
    final second = _kind == _Kind.rc ? _c.value : _l.value;
    final valid = r != null && second != null && r > 0 && second > 0;
    final fc = !valid
        ? null
        : (_kind == _Kind.rc
              ? 1 / (2 * math.pi * r * second)
              : r / (2 * math.pi * second));
    final f = _f.value;
    final hasSignal = fc != null && f != null && f > 0;
    final x = hasSignal ? f / fc : null;
    final mag = x == null
        ? null
        : (_pass == _Pass.low
              ? 1 / math.sqrt(1 + x * x)
              : x / math.sqrt(1 + x * x));
    final phaseDeg = x == null
        ? null
        : (_pass == _Pass.low ? -1 : 1) *
              math.atan(_pass == _Pass.low ? x : 1 / x) *
              180 /
              math.pi;

    return CalculatorPage(
      type: CalculatorType.filter,
      formula: _kind == _Kind.rc ? 'fc = 1 / (2π R C)' : 'fc = R / (2π L)',
      children: [
        ModeSwitch(
          values: _Kind.values,
          labels: const ['RC', 'RL'],
          selected: _kind,
          onChanged: (k) {
            _kind = k;
            _redraw();
          },
        ),
        ModeSwitch(
          values: _Pass.values,
          labels: [l10n.lowPass, l10n.highPass],
          selected: _pass,
          onChanged: (p) {
            _pass = p;
            _redraw();
          },
        ),
        ScopeFrame(
          painter: BodeCurvePainter(
            progress: _draw,
            color: accent,
            highPass: _pass == _Pass.high,
            active: valid,
            signalDecades: x == null ? null : math.log(x) / math.ln10,
          ),
          legend: ScopeLegend(items: [(color: accent, label: 'dB')]),
        ),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueField(
                controller: _r,
                unit: 'Ω',
                label: l10n.resistance,
                onChanged: _redraw,
              ),
              const SizedBox(height: 12),
              _kind == _Kind.rc
                  ? ValueField(
                      key: const ValueKey('c'),
                      controller: _c,
                      unit: 'F',
                      label: l10n.capacitance,
                      onChanged: _redraw,
                    )
                  : ValueField(
                      key: const ValueKey('l'),
                      controller: _l,
                      unit: 'H',
                      label: l10n.inductance,
                      onChanged: _redraw,
                    ),
              const SizedBox(height: 12),
              ValueField(
                controller: _f,
                unit: 'Hz',
                label: l10n.signalFrequency,
                onChanged: () => setState(() {}),
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.cutoffFrequency,
          value: fc == null ? null : formatSi(fc, 'Hz'),
        ),
        if (mag != null)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.gainDb,
                value:
                    '${formatPlain(20 * math.log(mag) / math.ln10, sig: 3)} dB',
              ),
              ResultTile(
                label: l10n.outputLevel,
                value: '${formatPlain(mag * 100, sig: 3)}%',
              ),
              ResultTile(
                label: l10n.phaseShift,
                value: '${formatPlain(phaseDeg!, sig: 3)}°',
              ),
            ],
          ),
      ],
    );
  }
}
