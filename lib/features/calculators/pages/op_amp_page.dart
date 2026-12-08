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
import '../widgets/visuals/wave_painters.dart';

enum _Mode { inverting, nonInverting }

class OpAmpPage extends StatefulWidget {
  const OpAmpPage({super.key});

  @override
  State<OpAmpPage> createState() => _OpAmpPageState();
}

class _OpAmpPageState extends State<OpAmpPage>
    with SingleTickerProviderStateMixin {
  _Mode _mode = _Mode.inverting;
  final _rin = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '10',
  );
  final _rf = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '47',
  );
  final _vin = SiController(
    prefixes: Prefixes.voltage,
    prefix: SiPrefix.milli,
    text: '500',
  );
  late final AnimationController _phase = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat();

  @override
  void dispose() {
    _phase.dispose();
    for (final c in [_rin, _rf, _vin]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rin = _rin.value, rf = _rf.value, vin = _vin.value;
    final valid = rin != null && rf != null && rin > 0 && rf >= 0;
    final inverting = _mode == _Mode.inverting;
    final gain = !valid ? null : (inverting ? -rf / rin : 1 + rf / rin);
    final accent = CalcAccent.of(context);
    void update() => setState(() {});

    return CalculatorPage(
      type: CalculatorType.opAmp,
      formula: inverting ? 'G = −Rf / Rin' : 'G = 1 + Rf / Rin',
      children: [
        ModeSwitch(
          values: _Mode.values,
          labels: [l10n.inverting, l10n.nonInverting],
          selected: _mode,
          onChanged: (m) => setState(() => _mode = m),
        ),
        ScopeFrame(
          painter: SineWavesPainter(
            phase: _phase,
            gain: gain ?? 1,
            inputColor: const Color(0xB3FFFFFF),
            outputColor: accent,
            active: valid,
          ),
          legend: ScopeLegend(
            items: [
              (color: const Color(0xB3FFFFFF), label: l10n.input),
              (color: accent, label: l10n.output),
            ],
          ),
        ),
        CalcSection(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: ValueField(
                      controller: _rin,
                      unit: 'Ω',
                      label: 'Rin',
                      onChanged: update,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ValueField(
                      controller: _rf,
                      unit: 'Ω',
                      label: 'Rf',
                      onChanged: update,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _vin,
                unit: 'V',
                label: l10n.inputVoltage,
                allowNegative: true,
                onChanged: update,
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.gain,
          value: gain == null ? null : '${formatPlain(gain, sig: 4)}×',
          caption: gain == null || gain == 0
              ? null
              : '${formatPlain(20 * math.log(gain.abs()) / math.ln10, sig: 4)} dB',
        ),
        if (gain != null && vin != null)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.outputVoltage,
                value: formatSi(gain * vin, 'V'),
              ),
              ResultTile(
                label: l10n.gainDb,
                value: gain == 0
                    ? '—'
                    : '${formatPlain(20 * math.log(gain.abs()) / math.ln10, sig: 4)} dB',
              ),
            ],
          ),
      ],
    );
  }
}
