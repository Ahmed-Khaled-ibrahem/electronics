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

/// Linked frequency ⇄ wavelength fields with a velocity factor, plus
/// half- and quarter-wave antenna lengths.
class WavelengthPage extends StatefulWidget {
  const WavelengthPage({super.key});

  @override
  State<WavelengthPage> createState() => _WavelengthPageState();
}

class _WavelengthPageState extends State<WavelengthPage>
    with SingleTickerProviderStateMixin {
  static const _c = 299792458.0;

  final _f = SiController(
    prefixes: Prefixes.frequency,
    prefix: SiPrefix.mega,
    text: '433',
  );
  final _lambda = SiController(
    prefixes: const [SiPrefix.milli, SiPrefix.none, SiPrefix.kilo],
  );
  final _vf = SiController(prefixes: const [SiPrefix.none], text: '1');
  late final AnimationController _phase = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat();

  @override
  void initState() {
    super.initState();
    _fromFrequency();
  }

  @override
  void dispose() {
    _phase.dispose();
    for (final c in [_f, _lambda, _vf]) {
      c.dispose();
    }
    super.dispose();
  }

  double? get _speed {
    final vf = _vf.value;
    return vf == null || vf <= 0 || vf > 1 ? null : _c * vf;
  }

  void _fromFrequency() {
    final f = _f.value, v = _speed;
    _lambda.setValue(f == null || v == null || f <= 0 ? null : v / f);
  }

  void _fromWavelength() {
    final l = _lambda.value, v = _speed;
    _f.setValue(l == null || v == null || l <= 0 ? null : v / l);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = CalcAccent.of(context);
    final f = _f.value, lambda = _lambda.value;
    final valid = f != null && lambda != null && f > 0 && lambda > 0;

    return CalculatorPage(
      type: CalculatorType.wavelength,
      formula: 'λ = VF × c / f',
      children: [
        ScopeFrame(
          painter: SineWavesPainter(
            phase: _phase,
            gain: 1,
            inputColor: accent,
            outputColor: accent,
            active: valid,
          ),
          legend: ScopeLegend(items: [(color: accent, label: 'λ')]),
        ),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueField(
                controller: _f,
                unit: 'Hz',
                label: l10n.frequency,
                onChanged: () => setState(_fromFrequency),
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _lambda,
                unit: 'm',
                label: l10n.wavelength,
                onChanged: () => setState(_fromWavelength),
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _vf,
                unit: '×',
                label: l10n.velocityFactor,
                onChanged: () => setState(_fromFrequency),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.velocityFactorHint,
                style: context.textTheme.bodySmall.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.wavelength,
          value: valid ? formatSi(lambda, 'm') : null,
        ),
        if (valid)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.halfWave,
                value: formatSi(lambda / 2, 'm'),
              ),
              ResultTile(
                label: l10n.quarterWave,
                value: formatSi(lambda / 4, 'm'),
              ),
              ResultTile(label: l10n.period, value: formatSi(1 / f, 's')),
            ],
          ),
      ],
    );
  }
}
