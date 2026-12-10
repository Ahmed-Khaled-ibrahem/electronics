import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';

/// Linked dB ⇄ power ratio ⇄ voltage ratio fields, and dBm ⇄ watts with the
/// matching voltage into 50 Ω. Editing any field updates its partners.
class DecibelPage extends StatefulWidget {
  const DecibelPage({super.key});

  @override
  State<DecibelPage> createState() => _DecibelPageState();
}

class _DecibelPageState extends State<DecibelPage> {
  final _db = SiController(prefixes: const [SiPrefix.none], text: '6');
  final _powerRatio = SiController(prefixes: const [SiPrefix.none]);
  final _voltageRatio = SiController(prefixes: const [SiPrefix.none]);
  final _dbm = SiController(prefixes: const [SiPrefix.none], text: '20');
  final _watts = SiController(prefixes: Prefixes.power);

  @override
  void initState() {
    super.initState();
    _fromDb();
    _fromDbm();
  }

  @override
  void dispose() {
    for (final c in [_db, _powerRatio, _voltageRatio, _dbm, _watts]) {
      c.dispose();
    }
    super.dispose();
  }

  static double _log10(double x) => math.log(x) / math.ln10;
  static double _pow10(double x) => math.pow(10, x).toDouble();

  void _fromDb() {
    final db = _db.value;
    _powerRatio.setValue(db == null ? null : _pow10(db / 10));
    _voltageRatio.setValue(db == null ? null : _pow10(db / 20));
  }

  void _fromPowerRatio() {
    final r = _powerRatio.value;
    final db = r == null || r <= 0 ? null : 10 * _log10(r);
    _db.setValue(db);
    _voltageRatio.setValue(db == null ? null : _pow10(db / 20));
  }

  void _fromVoltageRatio() {
    final r = _voltageRatio.value;
    final db = r == null || r <= 0 ? null : 20 * _log10(r);
    _db.setValue(db);
    _powerRatio.setValue(db == null ? null : _pow10(db / 10));
  }

  void _fromDbm() {
    final dbm = _dbm.value;
    _watts.setValue(dbm == null ? null : 1e-3 * _pow10(dbm / 10));
  }

  void _fromWatts() {
    final w = _watts.value;
    _dbm.setValue(w == null || w <= 0 ? null : 10 * _log10(w / 1e-3));
  }

  VoidCallback _edit(VoidCallback sync) => () {
    sync();
    setState(() {});
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final db = _db.value;
    final watts = _watts.value;
    final dbm = _dbm.value;
    final vrms = watts == null || watts < 0 ? null : math.sqrt(watts * 50);

    return CalculatorPage(
      type: CalculatorType.decibel,
      formula: 'dB = 10·log₁₀(P₂/P₁) = 20·log₁₀(V₂/V₁)',
      children: [
        Text(
          l10n.linkedFieldsHint,
          style: context.textTheme.bodyMedium.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueField(
                controller: _db,
                unit: 'dB',
                label: l10n.decibels,
                allowNegative: true,
                onChanged: _edit(_fromDb),
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _powerRatio,
                unit: '×',
                label: l10n.powerRatio,
                onChanged: _edit(_fromPowerRatio),
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _voltageRatio,
                unit: '×',
                label: l10n.voltageRatio,
                onChanged: _edit(_fromVoltageRatio),
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.decibels,
          value: db == null ? null : '${formatPlain(db, sig: 4)} dB',
          caption: db == null
              ? null
              : 'P × ${formatPlain(_pow10(db / 10), sig: 4)}  ·  '
                    'V × ${formatPlain(_pow10(db / 20), sig: 4)}',
        ),
        CalcSection(
          title: l10n.absolutePower,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ValueField(
                controller: _dbm,
                unit: 'dBm',
                label: 'dBm',
                allowNegative: true,
                onChanged: _edit(_fromDbm),
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _watts,
                unit: 'W',
                label: l10n.power,
                onChanged: _edit(_fromWatts),
              ),
            ],
          ),
        ),
        if (dbm != null && vrms != null)
          ResultGrid(
            children: [
              ResultTile(
                label: 'dBW',
                value: '${formatPlain(dbm - 30, sig: 4)} dBW',
              ),
              ResultTile(label: l10n.rmsInto50, value: formatSi(vrms, 'V')),
              ResultTile(
                label: l10n.peakToPeakInto50,
                value: formatSi(vrms * 2 * math.sqrt2, 'V'),
              ),
            ],
          ),
      ],
    );
  }
}
