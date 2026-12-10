import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/e_series.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';

/// Series resistor for a Zener shunt regulator, and the worst-case power in
/// the Zener (load disconnected) and the resistor.
class ZenerPage extends StatefulWidget {
  const ZenerPage({super.key});

  @override
  State<ZenerPage> createState() => _ZenerPageState();
}

class _ZenerPageState extends State<ZenerPage> {
  static const _ratings = [0.25, 0.5, 1.0, 2.0, 3.0, 5.0];

  final _vin = SiController(prefixes: Prefixes.voltage, text: '12');
  final _vz = SiController(prefixes: Prefixes.voltage, text: '5.1');
  final _load = SiController(
    prefixes: Prefixes.current,
    prefix: SiPrefix.milli,
    text: '20',
  );
  final _iz = SiController(
    prefixes: Prefixes.current,
    prefix: SiPrefix.milli,
    text: '5',
  );

  @override
  void dispose() {
    for (final c in [_vin, _vz, _load, _iz]) {
      c.dispose();
    }
    super.dispose();
  }

  String _rating(double watts) {
    final w = _ratings.firstWhere((r) => r >= watts * 2, orElse: () => -1);
    return w > 0 ? '${formatPlain(w)} W' : '> 5 W';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vin = _vin.value, vz = _vz.value, il = _load.value, iz = _iz.value;
    final filled =
        vin != null && vz != null && il != null && iz != null && vz > 0;
    final tooLow = filled && vin <= vz;
    final valid = filled && !tooLow && il >= 0 && iz > 0;

    final exact = valid ? (vin - vz) / (il + iz) : null;
    final standard = exact == null ? null : ESeries.prevE12(exact);
    final current = standard == null ? null : (vin! - vz!) / standard;
    final pz = current == null ? null : vz! * current;
    final pr = current == null ? null : (vin! - vz!) * current;
    void update() => setState(() {});

    return CalculatorPage(
      type: CalculatorType.zener,
      formula: 'R = (Vin − Vz) / (IL + Iz)',
      children: [
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueField(
                controller: _vin,
                unit: 'V',
                label: l10n.inputVoltage,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _vz,
                unit: 'V',
                label: l10n.zenerVoltage,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _load,
                unit: 'A',
                label: l10n.loadCurrent,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _iz,
                unit: 'A',
                label: l10n.zenerMinCurrent,
                onChanged: update,
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.seriesResistor,
          value: standard == null ? null : formatSi(standard, 'Ω'),
          caption: standard == null ? null : l10n.zenerStandardNote,
          error: tooLow ? l10n.zenerInputTooLow : null,
        ),
        if (valid)
          ResultGrid(
            children: [
              ResultTile(label: l10n.exactValue, value: formatSi(exact, 'Ω')),
              ResultTile(label: l10n.current, value: formatSi(current, 'A')),
              ResultTile(
                label: l10n.zenerPowerNoLoad,
                value: formatSi(pz, 'W'),
              ),
              ResultTile(
                label: '${l10n.recommendedRating} (Z)',
                value: _rating(pz!),
              ),
              ResultTile(label: l10n.resistorPower, value: formatSi(pr, 'W')),
              ResultTile(
                label: '${l10n.recommendedRating} (R)',
                value: _rating(pr!),
              ),
            ],
          ),
      ],
    );
  }
}
