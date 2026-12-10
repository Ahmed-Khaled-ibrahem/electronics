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
import '../widgets/visuals/current_split_view.dart';

/// How a total current splits between two parallel resistors.
class CurrentDividerPage extends StatefulWidget {
  const CurrentDividerPage({super.key});

  @override
  State<CurrentDividerPage> createState() => _CurrentDividerPageState();
}

class _CurrentDividerPageState extends State<CurrentDividerPage> {
  final _total = SiController(
    prefixes: Prefixes.current,
    prefix: SiPrefix.milli,
    text: '100',
  );
  final _r1 = SiController(prefixes: Prefixes.resistance, text: '100');
  final _r2 = SiController(prefixes: Prefixes.resistance, text: '220');

  @override
  void dispose() {
    for (final c in [_total, _r1, _r2]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final it = _total.value, r1 = _r1.value, r2 = _r2.value;
    final valid = it != null && r1 != null && r2 != null && r1 > 0 && r2 > 0;
    final share1 = valid ? r2 / (r1 + r2) : 0.5;
    final i1 = valid ? it * share1 : null;
    final i2 = valid ? it - i1! : null;
    final req = valid ? r1 * r2 / (r1 + r2) : null;
    String pct(double s) => '${formatPlain(s * 100, sig: 3)}%';
    void update() => setState(() {});

    return CalculatorPage(
      type: CalculatorType.currentDivider,
      formula: 'I1 = I × R2 / (R1 + R2)',
      children: [
        CalcSection(
          child: CurrentSplitView(
            share1: share1,
            color: CalcAccent.of(context),
            active: valid && it > 0,
          ),
        ),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueField(
                controller: _total,
                unit: 'A',
                label: l10n.totalCurrent,
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _r1,
                unit: 'Ω',
                label: 'R1',
                onChanged: update,
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _r2,
                unit: 'Ω',
                label: 'R2',
                onChanged: update,
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.currentIn('R1'),
          value: i1 == null ? null : formatSi(i1, 'A'),
          caption: valid ? pct(share1) : null,
        ),
        if (valid)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.currentIn('R2'),
                value: '${formatSi(i2, 'A')} · ${pct(1 - share1)}',
              ),
              ResultTile(
                label: l10n.equivalentResistance,
                value: formatSi(req, 'Ω'),
              ),
              ResultTile(
                label: l10n.branchVoltage,
                value: formatSi(it * req!, 'V'),
              ),
              ResultTile(
                label: l10n.powerIn('R1'),
                value: formatSi(i1! * i1 * r1, 'W'),
              ),
              ResultTile(
                label: l10n.powerIn('R2'),
                value: formatSi(i2! * i2 * r2, 'W'),
              ),
            ],
          ),
      ],
    );
  }
}
