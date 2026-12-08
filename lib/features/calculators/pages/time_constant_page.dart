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
import '../widgets/visuals/charge_curve_painter.dart';

enum _Mode { rc, rl }

class TimeConstantPage extends StatefulWidget {
  const TimeConstantPage({super.key});

  @override
  State<TimeConstantPage> createState() => _TimeConstantPageState();
}

class _TimeConstantPageState extends State<TimeConstantPage>
    with SingleTickerProviderStateMixin {
  _Mode _mode = _Mode.rc;
  final _r = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '10',
  );
  final _c = SiController(
    prefixes: Prefixes.capacitance,
    prefix: SiPrefix.micro,
    text: '100',
  );
  final _l = SiController(
    prefixes: Prefixes.inductance,
    prefix: SiPrefix.milli,
    text: '10',
  );
  late final AnimationController _draw = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..forward();

  @override
  void dispose() {
    _draw.dispose();
    for (final c in [_r, _c, _l]) {
      c.dispose();
    }
    super.dispose();
  }

  void _changed() {
    _draw.forward(from: 0);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final r = _r.value;
    final second = _mode == _Mode.rc ? _c.value : _l.value;
    final valid = r != null && second != null && r > 0 && second > 0;
    final tau = !valid ? null : (_mode == _Mode.rc ? r * second : second / r);
    final fc = !valid
        ? null
        : (_mode == _Mode.rc
              ? 1 / (2 * math.pi * r * second)
              : r / (2 * math.pi * second));
    final accent = CalcAccent.of(context);

    return CalculatorPage(
      type: CalculatorType.timeConstant,
      formula: _mode == _Mode.rc
          ? 'τ = R × C   ·   fc = 1 / 2πRC'
          : 'τ = L / R   ·   fc = R / 2πL',
      children: [
        ModeSwitch(
          values: _Mode.values,
          labels: const ['RC', 'RL'],
          selected: _mode,
          onChanged: (m) {
            _mode = m;
            _changed();
          },
        ),
        ScopeFrame(
          painter: ChargeCurvePainter(
            progress: _draw,
            color: accent,
            active: valid,
          ),
          legend: ScopeLegend(
            items: [(color: accent, label: _mode == _Mode.rc ? 'Vc' : 'IL')],
          ),
        ),
        CalcSection(
          child: Row(
            children: [
              Expanded(
                child: ValueField(
                  controller: _r,
                  unit: 'Ω',
                  label: l10n.resistance,
                  onChanged: _changed,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _mode == _Mode.rc
                    ? ValueField(
                        controller: _c,
                        unit: 'F',
                        label: l10n.capacitance,
                        onChanged: _changed,
                      )
                    : ValueField(
                        controller: _l,
                        unit: 'H',
                        label: l10n.inductance,
                        onChanged: _changed,
                      ),
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.timeConstant,
          value: tau == null ? null : formatSi(tau, 's'),
        ),
        if (valid)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.settlingTime,
                value: formatSi(tau! * 5, 's'),
              ),
              ResultTile(
                label: l10n.cutoffFrequency,
                value: formatSi(fc, 'Hz'),
              ),
            ],
          ),
      ],
    );
  }
}
