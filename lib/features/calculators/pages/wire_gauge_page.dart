import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/awg.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/mode_switch.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/wire_section_view.dart';

class WireGaugePage extends StatefulWidget {
  const WireGaugePage({super.key});

  @override
  State<WireGaugePage> createState() => _WireGaugePageState();
}

class _WireGaugePageState extends State<WireGaugePage> {
  int _gauge = 18;
  WireMaterial _material = WireMaterial.copper;
  final _length = SiController(
    prefixes: const [SiPrefix.none, SiPrefix.kilo],
    text: '5',
  );
  final _current = SiController(prefixes: Prefixes.current, text: '2');
  final _supply = SiController(prefixes: Prefixes.voltage, text: '12');

  @override
  void dispose() {
    for (final c in [_length, _current, _supply]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = CalcAccent.of(context);
    final d = Awg.diameterMm(_gauge);
    final area = Awg.areaMm2(_gauge);
    final ohmsPerMeter = _material.ohmsPerMeter(area);

    final length = _length.value,
        current = _current.value,
        supply = _supply.value;
    final valid =
        length != null && current != null && length > 0 && current >= 0;
    final wireOhms = valid ? ohmsPerMeter * length * 2 : null;
    final drop = valid ? wireOhms! * current : null;
    final percent = drop != null && supply != null && supply > 0
        ? drop / supply * 100
        : null;
    void update() => setState(() {});

    return CalculatorPage(
      type: CalculatorType.wireGauge,
      formula: 'Vdrop = I × ρ × 2L / A',
      children: [
        CalcSection(
          child: Column(
            children: [
              WireSectionView(gauge: _gauge, material: _material),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, a) =>
                    ScaleTransition(scale: a, child: child),
                child: Text(
                  'AWG ${Awg.label(_gauge)}',
                  key: ValueKey(_gauge),
                  style: digitalStyle(size: 26.sp, color: accent),
                ),
              ),
              Slider(
                value: (Awg.max - _gauge).toDouble(),
                min: 0,
                max: (Awg.max - Awg.min).toDouble(),
                divisions: Awg.max - Awg.min,
                activeColor: accent,
                label: Awg.label(_gauge),
                onChanged: (v) => setState(() => _gauge = Awg.max - v.round()),
              ),
              ModeSwitch(
                values: WireMaterial.values,
                labels: [l10n.copper, l10n.aluminum],
                selected: _material,
                onChanged: (m) => setState(() => _material = m),
              ),
            ],
          ),
        ),
        ResultGrid(
          children: [
            ResultTile(
              label: l10n.diameter,
              value: '${formatPlain(d, sig: 3)} mm',
            ),
            ResultTile(
              label: l10n.diameter,
              value: '${formatPlain(d / 25.4, sig: 3)} in',
            ),
            ResultTile(
              label: l10n.crossSection,
              value: '${formatPlain(area, sig: 3)} mm²',
            ),
            ResultTile(
              label: l10n.resistancePerKm,
              value: formatSi(ohmsPerMeter * 1000, 'Ω'),
            ),
          ],
        ),
        CalcSection(
          title: l10n.voltageDrop,
          child: Column(
            children: [
              ValueField(
                controller: _length,
                unit: 'm',
                label: l10n.wireLength,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ValueField(
                      controller: _current,
                      unit: 'A',
                      label: l10n.current,
                      onChanged: update,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ValueField(
                      controller: _supply,
                      unit: 'V',
                      label: l10n.supplyVoltage,
                      onChanged: update,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.voltageDrop,
          value: drop == null ? null : formatSi(drop, 'V'),
          caption: percent == null
              ? null
              : l10n.dropOfSupply(formatPlain(percent, sig: 3)),
        ),
        if (valid)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.wireResistance,
                value: formatSi(wireOhms, 'Ω'),
              ),
              ResultTile(
                label: l10n.powerLoss,
                value: formatSi(drop! * current, 'W'),
              ),
            ],
          ),
      ],
    );
  }
}
