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

enum _Mode { astable, monostable }

class Timer555Page extends StatefulWidget {
  const Timer555Page({super.key});

  @override
  State<Timer555Page> createState() => _Timer555PageState();
}

class _Timer555PageState extends State<Timer555Page>
    with SingleTickerProviderStateMixin {
  _Mode _mode = _Mode.astable;
  final _r1 = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '1',
  );
  final _r2 = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '10',
  );
  final _c = SiController(
    prefixes: Prefixes.capacitance,
    prefix: SiPrefix.micro,
    text: '10',
  );
  late final AnimationController _phase = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  @override
  void dispose() {
    _phase.dispose();
    for (final c in [_r1, _r2, _c]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final r1 = _r1.value, r2 = _r2.value, c = _c.value;
    final accent = CalcAccent.of(context);
    void update() => setState(() {});

    final astableValid =
        r1 != null && r2 != null && c != null && r1 > 0 && r2 > 0 && c > 0;
    final monoValid = r1 != null && c != null && r1 > 0 && c > 0;
    final high = astableValid ? 0.693 * (r1 + r2) * c : null;
    final low = astableValid ? 0.693 * r2 * c : null;
    final period = astableValid ? high! + low! : null;
    final duty = astableValid ? high! / period! : 0.5;
    final pulse = monoValid ? 1.1 * r1 * c : null;
    final isAstable = _mode == _Mode.astable;

    return CalculatorPage(
      type: CalculatorType.timer555,
      formula: isAstable ? 'f = 1.44 / ((R1 + 2·R2) × C)' : 't = 1.1 × R × C',
      children: [
        ModeSwitch(
          values: _Mode.values,
          labels: [l10n.astable, l10n.monostable],
          selected: _mode,
          onChanged: (m) => setState(() => _mode = m),
        ),
        ScopeFrame(
          painter: SquareWavePainter(
            phase: _phase,
            duty: duty,
            color: accent,
            monostable: !isAstable,
            active: isAstable ? astableValid : monoValid,
          ),
          legend: ScopeLegend(
            items: [
              if (!isAstable)
                (color: const Color(0xB3FFFFFF), label: l10n.trigger),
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
                      controller: _r1,
                      unit: 'Ω',
                      label: isAstable ? 'R1' : 'R',
                      onChanged: update,
                    ),
                  ),
                  if (isAstable) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: ValueField(
                        controller: _r2,
                        unit: 'Ω',
                        label: 'R2',
                        onChanged: update,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _c,
                unit: 'F',
                label: 'C',
                onChanged: update,
              ),
            ],
          ),
        ),
        if (isAstable) ...[
          ResultPanel(
            label: l10n.frequency,
            value: period == null ? null : formatSi(1 / period, 'Hz'),
            caption: period == null
                ? null
                : '${l10n.dutyCycle}: ${formatPlain(duty * 100, sig: 3)}%',
          ),
          if (astableValid)
            ResultGrid(
              children: [
                ResultTile(label: l10n.period, value: formatSi(period, 's')),
                ResultTile(label: l10n.highTime, value: formatSi(high, 's')),
                ResultTile(label: l10n.lowTime, value: formatSi(low, 's')),
                ResultTile(
                  label: l10n.dutyCycle,
                  value: '${formatPlain(duty * 100, sig: 3)}%',
                ),
              ],
            ),
        ] else
          ResultPanel(
            label: l10n.pulseWidth,
            value: pulse == null ? null : formatSi(pulse, 's'),
          ),
      ],
    );
  }
}
