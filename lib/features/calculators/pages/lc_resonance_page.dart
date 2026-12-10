import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/scope_frame.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/wave_painters.dart';

/// Resonant frequency of an inductor and a capacitor.
class LcResonancePage extends StatefulWidget {
  const LcResonancePage({super.key});

  @override
  State<LcResonancePage> createState() => _LcResonancePageState();
}

class _LcResonancePageState extends State<LcResonancePage>
    with SingleTickerProviderStateMixin {
  final _l = SiController(
    prefixes: Prefixes.inductance,
    prefix: SiPrefix.micro,
    text: '100',
  );
  final _c = SiController(
    prefixes: Prefixes.capacitance,
    prefix: SiPrefix.nano,
    text: '10',
  );
  late final AnimationController _phase = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat();

  @override
  void dispose() {
    _phase.dispose();
    for (final c in [_l, _c]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = CalcAccent.of(context);
    final l = _l.value, c = _c.value;
    final valid = l != null && c != null && l > 0 && c > 0;
    final omega = valid ? 1 / math.sqrt(l * c) : null;
    final f0 = omega == null ? null : omega / (2 * math.pi);
    void update() => setState(() {});

    return CalculatorPage(
      type: CalculatorType.lcResonance,
      formula: 'f₀ = 1 / (2π √(L C))',
      children: [
        ScopeFrame(
          painter: SineWavesPainter(
            phase: _phase,
            gain: 1,
            inputColor: accent,
            outputColor: accent,
            active: valid,
          ),
          legend: ScopeLegend(items: [(color: accent, label: 'f₀')]),
        ),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueField(
                controller: _l,
                unit: 'H',
                label: l10n.inductance,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _c,
                unit: 'F',
                label: l10n.capacitance,
                onChanged: update,
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.resonantFrequency,
          value: f0 == null ? null : formatSi(f0, 'Hz'),
        ),
        if (valid)
          ResultGrid(
            children: [
              ResultTile(label: l10n.period, value: formatSi(1 / f0!, 's')),
              ResultTile(
                label: l10n.angularFrequency,
                value: formatSi(omega, 'rad/s'),
              ),
              ResultTile(
                label: l10n.reactanceAtResonance,
                value: formatSi(omega! * l, 'Ω'),
              ),
              ResultTile(
                label: l10n.characteristicImpedance,
                value: formatSi(math.sqrt(l / c), 'Ω'),
              ),
            ],
          ),
      ],
    );
  }
}
