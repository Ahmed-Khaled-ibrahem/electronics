import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/battery_chemistry.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/count_stepper.dart';
import '../widgets/common/mode_switch.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/cell_grid_view.dart';

/// Voltage, capacity and energy of a pack of S cells in series × P strings
/// in parallel.
class BatteryPackPage extends StatefulWidget {
  const BatteryPackPage({super.key});

  @override
  State<BatteryPackPage> createState() => _BatteryPackPageState();
}

class _BatteryPackPageState extends State<BatteryPackPage> {
  BatteryChemistry _chemistry = BatteryChemistry.liIon;
  int _series = 3;
  int _parallel = 2;
  final _capacity = SiController(
    prefixes: const [SiPrefix.milli, SiPrefix.none],
    prefix: SiPrefix.milli,
    text: '2500',
  );

  @override
  void dispose() {
    _capacity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final chem = _chemistry;
    final cellAh = _capacity.value;
    final valid = cellAh != null && cellAh > 0;
    final packAh = valid ? cellAh * _parallel : null;
    final nominal = chem.nominal * _series;

    return CalculatorPage(
      type: CalculatorType.batteryPack,
      formula: 'V = S × Vcell   ·   Ah = P × Ahcell',
      children: [
        CalcSection(
          child: CellGridView(
            series: _series,
            parallel: _parallel,
            color: CalcAccent.of(context),
          ),
        ),
        CalcSection(
          title: l10n.cellType,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ModeSwitch(
                values: BatteryChemistry.values,
                labels: ['Li-ion', 'LiFePO₄', 'NiMH', l10n.chemistryAlkaline],
                selected: _chemistry,
                onChanged: (c) => setState(() => _chemistry = c),
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _capacity,
                unit: 'Ah',
                label: l10n.cellCapacity,
                onChanged: () => setState(() {}),
              ),
              const SizedBox(height: 12),
              CountStepper(
                label: l10n.cellsInSeries,
                value: _series,
                onChanged: (v) => setState(() => _series = v),
              ),
              const SizedBox(height: 8),
              CountStepper(
                label: l10n.stringsInParallel,
                value: _parallel,
                onChanged: (v) => setState(() => _parallel = v),
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.packVoltage,
          value: formatSi(nominal, 'V'),
          caption: '${_series}S${_parallel}P',
        ),
        ResultGrid(
          children: [
            ResultTile(
              label: l10n.fullVoltage,
              value: formatSi(chem.full * _series, 'V'),
            ),
            ResultTile(
              label: l10n.emptyVoltage,
              value: formatSi(chem.empty * _series, 'V'),
            ),
            if (packAh != null) ...[
              ResultTile(
                label: l10n.packCapacity,
                value: formatSi(packAh, 'Ah'),
              ),
              ResultTile(
                label: l10n.packEnergy,
                value: formatSi(packAh * nominal, 'Wh'),
              ),
            ],
            ResultTile(label: l10n.cellCount, value: '${_series * _parallel}'),
          ],
        ),
      ],
    );
  }
}
