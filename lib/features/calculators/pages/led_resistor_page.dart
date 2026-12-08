import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../logic/e_series.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/choice_row.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/led_view.dart';
import '../../../core/widgets/app_icon_button.dart';

enum _LedColor {
  red(Color(0xFFFF3B30), 2.0),
  orange(Color(0xFFFF9500), 2.1),
  yellow(Color(0xFFFFD60A), 2.1),
  green(Color(0xFF34C759), 2.2),
  blue(Color(0xFF0A84FF), 3.2),
  white(Color(0xFFF5F5F5), 3.2);

  const _LedColor(this.color, this.forwardVoltage);

  final Color color;
  final double forwardVoltage;
}

class LedResistorPage extends StatefulWidget {
  const LedResistorPage({super.key});

  @override
  State<LedResistorPage> createState() => _LedResistorPageState();
}

class _LedResistorPageState extends State<LedResistorPage> {
  final _vs = SiController(prefixes: Prefixes.voltage, text: '5');
  final _vf = SiController(prefixes: const [SiPrefix.none], text: '2');
  final _if = SiController(
    prefixes: Prefixes.current,
    prefix: SiPrefix.milli,
    text: '20',
  );
  _LedColor? _color = _LedColor.red;
  int _count = 1;

  static const _ratings = [0.125, 0.25, 0.5, 1.0, 2.0, 5.0];

  @override
  void dispose() {
    for (final c in [_vs, _vf, _if]) {
      c.dispose();
    }
    super.dispose();
  }

  void _pickColor(_LedColor c) {
    _color = c;
    _vf.setValue(c.forwardVoltage);
    setState(() {});
  }

  String _colorName(BuildContext context, _LedColor c) {
    final l10n = context.l10n;
    return switch (c) {
      _LedColor.red => l10n.colorRed,
      _LedColor.orange => l10n.colorOrange,
      _LedColor.yellow => l10n.colorYellow,
      _LedColor.green => l10n.colorGreen,
      _LedColor.blue => l10n.colorBlue,
      _LedColor.white => l10n.colorWhite,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vs = _vs.value, vf = _vf.value, current = _if.value;
    final valid = vs != null && vf != null && current != null && current > 0;
    final drop = valid ? vs - vf * _count : null;
    final tooLow = drop != null && drop <= 0;
    final r = valid && !tooLow ? drop! / current : null;
    final standard = r == null ? null : ESeries.nextE12(r);
    final actualCurrent = standard == null ? null : drop! / standard;
    final power = standard == null
        ? null
        : actualCurrent! * actualCurrent * standard;
    final rating = power == null
        ? null
        : _ratings.firstWhere(
            (w) => w >= power * 2,
            orElse: () => _ratings.last,
          );
    final ledColor = _color?.color ?? CalcAccent.of(context);

    return CalculatorPage(
      type: CalculatorType.ledResistor,
      formula: 'R = (Vs − n × Vf) / I',
      children: [
        LedView(
          color: ledColor,
          count: _count,
          on: r != null,
          brightness: ((actualCurrent ?? 0) / 0.02).clamp(0.15, 1.0),
        ),
        CalcSection(
          title: l10n.ledColor,
          child: ChoiceRow<_LedColor>(
            choices: [
              for (final c in _LedColor.values)
                (
                  value: c,
                  label: '${_colorName(context, c)} · ${c.forwardVoltage}V',
                  dot: c.color,
                ),
            ],
            selected: _color,
            onChanged: _pickColor,
          ),
        ),
        CalcSection(
          child: Column(
            children: [
              ValueField(
                controller: _vs,
                unit: 'V',
                label: l10n.supplyVoltage,
                onChanged: () => setState(() {}),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ValueField(
                      controller: _vf,
                      unit: 'V',
                      label: l10n.forwardVoltage,
                      onChanged: () => setState(() => _color = null),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ValueField(
                      controller: _if,
                      unit: 'A',
                      label: l10n.ledCurrent,
                      onChanged: () => setState(() {}),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _CountStepper(
                label: l10n.ledCount,
                value: _count,
                onChanged: (n) => setState(() => _count = n),
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.nearestStandard,
          value: standard == null ? null : formatSi(standard, 'Ω'),
          error: tooLow ? l10n.ledVoltageTooLow : null,
          caption: r == null ? null : '${l10n.exactValue}: ${formatSi(r, 'Ω')}',
        ),
        if (standard != null)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.ledCurrent,
                value: formatSi(actualCurrent, 'A'),
              ),
              ResultTile(label: l10n.power, value: formatSi(power, 'W')),
              ResultTile(
                label: l10n.recommendedRating,
                value: '${formatPlain(rating!)} W',
              ),
            ],
          ),
      ],
    );
  }
}

class _CountStepper extends StatelessWidget {
  const _CountStepper({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    return Row(
      children: [
        Expanded(child: Text(label, style: context.textTheme.titleSmall)),
        AppIconButton(
          filled: true,
          size: 18,
          onPressed: value > 1 ? () => onChanged(value - 1) : null,
          icon: const Icon(CupertinoIcons.minus),
        ),
        SizedBox(
          width: 48.w,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, a) =>
                ScaleTransition(scale: a, child: child),
            child: Text(
              '$value',
              key: ValueKey(value),
              textAlign: TextAlign.center,
              style: digitalStyle(size: 22.sp, color: accent),
            ),
          ),
        ),
        AppIconButton(
          filled: true,
          size: 18,
          onPressed: value < 20 ? () => onChanged(value + 1) : null,
          icon: const Icon(CupertinoIcons.add),
        ),
        SizedBox(width: AppSizes.xs.w),
      ],
    );
  }
}
