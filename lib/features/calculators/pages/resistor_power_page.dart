import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/resistor_color.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/mode_switch.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/resistor_view.dart';

enum _Known { voltage, current }

/// Power dissipated in a resistor from R and either the voltage across it or
/// the current through it, plus the standard rating to buy (2× margin).
class ResistorPowerPage extends StatefulWidget {
  const ResistorPowerPage({super.key});

  @override
  State<ResistorPowerPage> createState() => _ResistorPowerPageState();
}

class _ResistorPowerPageState extends State<ResistorPowerPage> {
  static const _ratings = [0.125, 0.25, 0.5, 1.0, 2.0, 3.0, 5.0, 10.0];

  _Known _known = _Known.voltage;
  final _r = SiController(prefixes: Prefixes.resistance, text: '220');
  final _v = SiController(prefixes: Prefixes.voltage, text: '5');
  final _i = SiController(
    prefixes: Prefixes.current,
    prefix: SiPrefix.milli,
    text: '20',
  );

  @override
  void dispose() {
    for (final c in [_r, _v, _i]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final r = _r.value;
    final known = _known == _Known.voltage ? _v.value : _i.value;
    final valid = r != null && known != null && r > 0 && known >= 0;

    double? v, i, p;
    if (valid) {
      (v, i) = _known == _Known.voltage
          ? (known, known / r)
          : (known * r, known);
      p = v * i;
    }
    final rating = p == null
        ? null
        : _ratings.firstWhere((w) => w >= p! * 2, orElse: () => -1);
    final bands = bandsFor(
      r != null && r > 0 ? r : 220,
      4,
      tolerance: BandColor.gold,
    );
    void update() => setState(() {});

    return CalculatorPage(
      type: CalculatorType.resistorPower,
      formula: 'P = V² / R = I² × R',
      children: [
        if (bands != null) CalcSection(child: ResistorView(bands: bands.bands)),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueField(
                controller: _r,
                unit: 'Ω',
                label: l10n.resistance,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ModeSwitch(
                values: _Known.values,
                labels: [l10n.voltage, l10n.current],
                selected: _known,
                onChanged: (k) => setState(() => _known = k),
              ),
              const SizedBox(height: 12),
              _known == _Known.voltage
                  ? ValueField(
                      key: const ValueKey('v'),
                      controller: _v,
                      unit: 'V',
                      label: l10n.voltage,
                      onChanged: update,
                    )
                  : ValueField(
                      key: const ValueKey('i'),
                      controller: _i,
                      unit: 'A',
                      label: l10n.current,
                      onChanged: update,
                    ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.powerDissipated,
          value: p == null ? null : formatSi(p, 'W'),
          caption: rating == null ? null : l10n.safetyMarginNote,
        ),
        if (valid)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.recommendedRating,
                value: rating! > 0 ? '${formatPlain(rating)} W' : '> 10 W',
              ),
              _known == _Known.voltage
                  ? ResultTile(label: l10n.current, value: formatSi(i, 'A'))
                  : ResultTile(label: l10n.voltage, value: formatSi(v, 'V')),
            ],
          ),
      ],
    );
  }
}
