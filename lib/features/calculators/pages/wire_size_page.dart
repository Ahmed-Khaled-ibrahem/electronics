import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/awg.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/mode_switch.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/wire_section_view.dart';

/// The thinnest AWG wire whose round-trip voltage drop stays within the
/// allowed percentage of the supply.
class WireSizePage extends StatefulWidget {
  const WireSizePage({super.key});

  @override
  State<WireSizePage> createState() => _WireSizePageState();
}

class _WireSizePageState extends State<WireSizePage> {
  WireMaterial _material = WireMaterial.copper;
  final _current = SiController(prefixes: Prefixes.current, text: '5');
  final _length = SiController(
    prefixes: const [SiPrefix.none, SiPrefix.kilo],
    text: '3',
  );
  final _supply = SiController(prefixes: Prefixes.voltage, text: '12');
  final _maxDrop = SiController(prefixes: const [SiPrefix.none], text: '3');

  @override
  void dispose() {
    for (final c in [_current, _length, _supply, _maxDrop]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final current = _current.value,
        length = _length.value,
        supply = _supply.value,
        maxPct = _maxDrop.value;
    final valid =
        current != null &&
        length != null &&
        supply != null &&
        maxPct != null &&
        current > 0 &&
        length > 0 &&
        supply > 0 &&
        maxPct > 0;
    final gauge = valid
        ? Awg.thinnestFor(
            lengthM: length,
            currentA: current,
            maxDropV: supply * maxPct / 100,
            material: _material,
          )
        : null;
    final area = gauge == null ? null : Awg.areaMm2(gauge);
    final drop = gauge == null
        ? null
        : _material.ohmsPerMeter(area!) * length! * 2 * current!;
    void update() => setState(() {});

    return CalculatorPage(
      type: CalculatorType.wireSize,
      formula: 'A ≥ ρ × 2L × I / Vdrop',
      children: [
        CalcSection(
          child: WireSectionView(gauge: gauge ?? Awg.min, material: _material),
        ),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ModeSwitch(
                values: WireMaterial.values,
                labels: [l10n.copper, l10n.aluminum],
                selected: _material,
                onChanged: (m) => setState(() => _material = m),
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _current,
                unit: 'A',
                label: l10n.current,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _length,
                unit: 'm',
                label: l10n.wireLength,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _supply,
                unit: 'V',
                label: l10n.supplyVoltage,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _maxDrop,
                unit: '%',
                label: l10n.maxDrop,
                onChanged: update,
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.minimumWire,
          value: gauge == null ? null : 'AWG ${Awg.label(gauge)}',
          error: valid && gauge == null ? l10n.noWireFits : null,
        ),
        if (gauge != null)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.diameter,
                value: '${formatPlain(Awg.diameterMm(gauge), sig: 3)} mm',
              ),
              ResultTile(
                label: l10n.crossSection,
                value: '${formatPlain(area!, sig: 3)} mm²',
              ),
              ResultTile(
                label: l10n.voltageDrop,
                value:
                    '${formatSi(drop, 'V')} · '
                    '${formatPlain(drop! / supply! * 100, sig: 2)}%',
              ),
              ResultTile(
                label: l10n.powerLoss,
                value: formatSi(drop * current!, 'W'),
              ),
            ],
          ),
      ],
    );
  }
}
