import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/divider_schematic.dart';

class VoltageDividerPage extends StatefulWidget {
  const VoltageDividerPage({super.key});

  @override
  State<VoltageDividerPage> createState() => _VoltageDividerPageState();
}

class _VoltageDividerPageState extends State<VoltageDividerPage> {
  final _vin = SiController(prefixes: Prefixes.voltage, text: '12');
  final _r1 = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '10',
  );
  final _r2 = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '4.7',
  );

  @override
  void dispose() {
    for (final c in [_vin, _r1, _r2]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vin = _vin.value, r1 = _r1.value, r2 = _r2.value;
    final valid =
        vin != null &&
        r1 != null &&
        r2 != null &&
        r1 + r2 > 0 &&
        r1 >= 0 &&
        r2 >= 0;
    final ratio = valid ? r2 / (r1 + r2) : null;
    final vout = valid ? vin * ratio! : null;
    final current = valid ? vin / (r1 + r2) : null;
    void update() => setState(() {});

    return CalculatorPage(
      type: CalculatorType.voltageDivider,
      formula: 'Vout = Vin × R2 / (R1 + R2)',
      children: [
        CalcSection(
          child: DividerSchematic(
            ratio: ratio,
            color: CalcAccent.of(context),
            active: valid && current! > 0,
          ),
        ),
        CalcSection(
          child: Column(
            children: [
              ValueField(
                controller: _vin,
                unit: 'V',
                label: l10n.inputVoltage,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ValueField(
                      controller: _r1,
                      unit: 'Ω',
                      label: 'R1',
                      onChanged: update,
                    ),
                  ),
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
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.outputVoltage,
          value: vout == null ? null : formatSi(vout, 'V'),
        ),
        if (valid)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.dividerRatio,
                value: formatPlain(ratio!, sig: 4),
              ),
              ResultTile(label: l10n.current, value: formatSi(current, 'A')),
              ResultTile(
                label: l10n.powerIn('R1'),
                value: formatSi(current! * current * r1, 'W'),
              ),
              ResultTile(
                label: l10n.powerIn('R2'),
                value: formatSi(current * current * r2, 'W'),
              ),
            ],
          ),
      ],
    );
  }
}
