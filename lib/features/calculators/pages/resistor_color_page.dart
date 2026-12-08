import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../logic/resistor_color.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_section.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/choice_row.dart';
import '../widgets/common/color_names.dart';
import '../widgets/common/mode_switch.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/band_palette.dart';
import '../widgets/visuals/resistor_view.dart';

enum _Mode { colorsToValue, valueToColors }

class ResistorColorPage extends StatefulWidget {
  const ResistorColorPage({super.key});

  @override
  State<ResistorColorPage> createState() => _ResistorColorPageState();
}

class _ResistorColorPageState extends State<ResistorColorPage> {
  _Mode _mode = _Mode.colorsToValue;
  int _count = 4;
  List<BandColor> _bands = const [
    BandColor.yellow,
    BandColor.violet,
    BandColor.red,
    BandColor.gold,
  ];
  int _selectedBand = 0;

  final _value = SiController(
    prefixes: Prefixes.resistance,
    prefix: SiPrefix.kilo,
    text: '4.7',
  );
  BandColor _tolerance = BandColor.gold;
  BandColor _tempco = BandColor.brown;

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  /// Changing band count keeps the current resistance.
  void _setCount(int count) {
    final ohms = resistanceOf(_bands);
    final tolerance = _bands[bandRoles(_count).indexOf(BandRole.tolerance)];
    final encoded = bandsFor(
      ohms,
      count,
      tolerance: tolerance,
      tempco: _tempco,
    );
    setState(() {
      _count = count;
      _bands =
          encoded?.bands ??
          bandsFor(4700, count, tolerance: tolerance, tempco: _tempco)!.bands;
      _selectedBand = 0;
    });
  }

  void _pickColor(BandColor color) {
    setState(() {
      _bands = [..._bands]..[_selectedBand] = color;
      if (_selectedBand < _count - 1) _selectedBand++;
    });
  }

  String _roleLabel(BandRole role, int index) => switch (role) {
    BandRole.digit => '${index + 1}',
    BandRole.multiplier => '×',
    BandRole.tolerance => '±',
    BandRole.tempco => 'ppm',
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final roles = bandRoles(_count);

    // Value → colors.
    ({List<BandColor> bands, double actual})? encoded;
    if (_mode == _Mode.valueToColors && _value.value != null) {
      encoded = bandsFor(
        _value.value!,
        _count,
        tolerance: _tolerance,
        tempco: _tempco,
      );
    }
    final shownBands = _mode == _Mode.colorsToValue
        ? _bands
        : (encoded?.bands ?? _bands);

    final ohms = resistanceOf(shownBands);
    final tolerance = shownBands[roles.indexOf(BandRole.tolerance)].tolerance!;
    final caption = [
      '±${formatPlain(tolerance)}%  ·  ${formatSi(ohms * (1 - tolerance / 100), 'Ω')} – ${formatSi(ohms * (1 + tolerance / 100), 'Ω')}',
      if (_count == 6) '${shownBands.last.tempco} ppm/K',
    ].join('\n');

    return CalculatorPage(
      type: CalculatorType.resistorColor,
      children: [
        ModeSwitch(
          values: _Mode.values,
          labels: [l10n.colorsToValue, l10n.valueToColors],
          selected: _mode,
          onChanged: (m) => setState(() => _mode = m),
        ),
        ModeSwitch(
          values: const [4, 5, 6],
          labels: [
            for (final n in [4, 5, 6]) l10n.bandsCount(n),
          ],
          selected: _count,
          onChanged: _setCount,
        ),
        CalcSection(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSizes.sm.h),
                child: ResistorView(
                  bands: shownBands,
                  selectedBand: _mode == _Mode.colorsToValue
                      ? _selectedBand
                      : null,
                  onBandTap: _mode == _Mode.colorsToValue
                      ? (i) => setState(() => _selectedBand = i)
                      : null,
                ),
              ),
              AppSizes.sm.verticalSpace,
              Text(
                shownBands.map((b) => bandColorName(l10n, b)).join('  ·  '),
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (_mode == _Mode.colorsToValue)
          CalcSection(
            title: l10n.tapBandHint,
            child: Column(
              children: [
                ChoiceRow<int>(
                  choices: [
                    for (var i = 0; i < _count; i++)
                      (
                        value: i,
                        label: _roleLabel(roles[i], i),
                        dot: _bands[i].color,
                      ),
                  ],
                  selected: _selectedBand,
                  onChanged: (i) => setState(() => _selectedBand = i),
                ),
                AppSizes.lg.verticalSpace,
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: BandPalette(
                    key: ValueKey(roles[_selectedBand]),
                    role: roles[_selectedBand],
                    selected: _bands[_selectedBand],
                    onSelected: _pickColor,
                  ),
                ),
              ],
            ),
          )
        else
          CalcSection(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ValueField(
                  controller: _value,
                  unit: 'Ω',
                  label: l10n.resistance,
                  onChanged: () => setState(() {}),
                ),
                AppSizes.md.verticalSpace,
                Text(l10n.tolerance, style: context.textTheme.labelMedium),
                AppSizes.sm.verticalSpace,
                ChoiceRow<BandColor>(
                  choices: [
                    for (final c in BandColor.tolerances)
                      (
                        value: c,
                        label: '±${formatPlain(c.tolerance!)}%',
                        dot: c.color,
                      ),
                  ],
                  selected: _tolerance,
                  onChanged: (c) => setState(() => _tolerance = c),
                ),
                if (_count == 6) ...[
                  AppSizes.md.verticalSpace,
                  Text(l10n.tempco, style: context.textTheme.labelMedium),
                  AppSizes.sm.verticalSpace,
                  ChoiceRow<BandColor>(
                    choices: [
                      for (final c in BandColor.tempcos)
                        (value: c, label: '${c.tempco} ppm', dot: c.color),
                    ],
                    selected: _tempco,
                    onChanged: (c) => setState(() => _tempco = c),
                  ),
                ],
              ],
            ),
          ),
        ResultPanel(
          label: l10n.resistance,
          value: _mode == _Mode.valueToColors && encoded == null
              ? null
              : formatSi(ohms, 'Ω'),
          error:
              _mode == _Mode.valueToColors &&
                  _value.value != null &&
                  encoded == null
              ? l10n.outOfRange
              : null,
          caption:
              _mode == _Mode.valueToColors &&
                  encoded != null &&
                  (encoded.actual - _value.value!).abs() > _value.value! * 1e-9
              ? '${l10n.roundedTo(formatSi(encoded.actual, 'Ω'))}\n$caption'
              : caption,
        ),
      ],
    );
  }
}
