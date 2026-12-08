import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/capacitor_code.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/choice_row.dart';
import '../widgets/common/code_field.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/visuals/capacitor_view.dart';

class CapacitorCodePage extends StatefulWidget {
  const CapacitorCodePage({super.key});

  @override
  State<CapacitorCodePage> createState() => _CapacitorCodePageState();
}

class _CapacitorCodePageState extends State<CapacitorCodePage> {
  final _code = TextEditingController(text: '104');
  static const _examples = [
    '104',
    '103K',
    '473J',
    '105',
    '222',
    '229',
    '47',
    '4n7',
    '2u2',
  ];

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final result = decodeCapacitor(_code.text);
    final f = result?.farads;

    return CalculatorPage(
      type: CalculatorType.capacitorCode,
      formula: '104 = 10 × 10⁴ pF',
      children: [
        CapacitorView(code: _code.text),
        CalcSection(
          title: l10n.marking,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CodeField(
                controller: _code,
                hint: '104',
                uppercase: false,
                allowed: RegExp(r'[0-9pnuµBCDFGJKMZbcdfgjkmz]'),
                error: _code.text.isNotEmpty && result == null,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              ChoiceRow<String>(
                choices: [
                  for (final e in _examples) (value: e, label: e, dot: null),
                ],
                selected: _code.text,
                onChanged: (e) => setState(() => _code.text = e),
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.capacitance,
          value: f == null ? null : formatSi(f, 'F'),
          error: _code.text.isNotEmpty && result == null
              ? l10n.unknownCode
              : null,
          caption: result?.tolerance == null
              ? null
              : '${l10n.tolerance}: ${result!.tolerance}',
        ),
        if (f != null)
          ResultGrid(
            children: [
              ResultTile(label: 'pF', value: formatPlain(f * 1e12, sig: 6)),
              ResultTile(label: 'nF', value: formatPlain(f * 1e9, sig: 6)),
              ResultTile(label: 'µF', value: formatPlain(f * 1e6, sig: 6)),
            ],
          ),
      ],
    );
  }
}
