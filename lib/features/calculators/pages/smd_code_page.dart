import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/si.dart';
import '../logic/smd_code.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/choice_row.dart';
import '../widgets/common/code_field.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/visuals/smd_chip_view.dart';

class SmdCodePage extends StatefulWidget {
  const SmdCodePage({super.key});

  @override
  State<SmdCodePage> createState() => _SmdCodePageState();
}

class _SmdCodePageState extends State<SmdCodePage> {
  final _code = TextEditingController(text: '103');
  static const _examples = [
    '103',
    '472',
    '4R7',
    'R10',
    '1002',
    '01C',
    '68X',
    '000',
  ];

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _setCode(String code) {
    _code.text = code;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final result = decodeSmd(_code.text);
    final typeLabel = switch (result?.type) {
      SmdCodeType.threeDigit => l10n.smdThreeDigit,
      SmdCodeType.fourDigit => l10n.smdFourDigit,
      SmdCodeType.eia96 => l10n.smdEia96,
      SmdCodeType.rNotation => l10n.smdRNotation,
      SmdCodeType.jumper => l10n.smdJumper,
      null => '—',
    };

    return CalculatorPage(
      type: CalculatorType.smdCode,
      formula: '103 = 10 × 10³ Ω',
      children: [
        SmdChipView(code: _code.text.toUpperCase()),
        CalcSection(
          title: l10n.marking,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CodeField(
                controller: _code,
                hint: '103',
                allowed: RegExp(r'[0-9rRa-fA-FhHsSxXyYzZ]'),
                error: _code.text.isNotEmpty && result == null,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              ChoiceRow<String>(
                choices: [
                  for (final e in _examples) (value: e, label: e, dot: null),
                ],
                selected: _code.text.toUpperCase(),
                onChanged: _setCode,
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.resistance,
          value: result == null ? null : formatSi(result.ohms, 'Ω'),
          error: _code.text.isNotEmpty && result == null
              ? l10n.unknownCode
              : null,
          caption: result == null ? null : typeLabel,
        ),
        if (result != null)
          ResultGrid(
            children: [
              ResultTile(label: l10n.codeType, value: typeLabel),
              ResultTile(
                label: l10n.typicalTolerance,
                value: result.type == SmdCodeType.jumper
                    ? '—'
                    : '±${formatPlain(result.tolerance)}%',
              ),
              ResultTile(
                label: l10n.resistance,
                value: '${formatPlain(result.ohms, sig: 6)} Ω',
              ),
            ],
          ),
      ],
    );
  }
}
