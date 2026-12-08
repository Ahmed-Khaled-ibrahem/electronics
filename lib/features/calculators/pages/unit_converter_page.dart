import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/choice_row.dart';
import '../widgets/common/mode_switch.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';

enum _Category {
  current('A', [SiPrefix.none, SiPrefix.milli, SiPrefix.micro, SiPrefix.nano]),
  voltage('V', [SiPrefix.kilo, SiPrefix.none, SiPrefix.milli, SiPrefix.micro]),
  resistance('Ω', [
    SiPrefix.mega,
    SiPrefix.kilo,
    SiPrefix.none,
    SiPrefix.milli,
  ]),
  capacitance('F', [
    SiPrefix.none,
    SiPrefix.milli,
    SiPrefix.micro,
    SiPrefix.nano,
    SiPrefix.pico,
  ]),
  inductance('H', [
    SiPrefix.none,
    SiPrefix.milli,
    SiPrefix.micro,
    SiPrefix.nano,
  ]),
  frequency('Hz', [SiPrefix.giga, SiPrefix.mega, SiPrefix.kilo, SiPrefix.none]),
  power('W', [SiPrefix.kilo, SiPrefix.none, SiPrefix.milli, SiPrefix.micro]),
  decibel('dB', []);

  const _Category(this.unit, this.prefixes);

  final String unit;
  final List<SiPrefix> prefixes;
}

enum _DbMode { power, voltage, dbm }

class UnitConverterPage extends StatefulWidget {
  const UnitConverterPage({super.key});

  @override
  State<UnitConverterPage> createState() => _UnitConverterPageState();
}

class _UnitConverterPageState extends State<UnitConverterPage> {
  _Category _category = _Category.current;
  late final Map<_Category, SiController> _inputs = {
    for (final c in _Category.values)
      if (c != _Category.decibel)
        c: SiController(
          prefixes: c.prefixes,
          prefix: c.prefixes.contains(SiPrefix.milli)
              ? SiPrefix.milli
              : c.prefixes.first,
          text: '1',
        ),
  };

  _DbMode _dbMode = _DbMode.power;
  final _left = SiController(prefixes: const [SiPrefix.none], text: '2');
  final _right = SiController(prefixes: const [SiPrefix.none]);
  final _watts = SiController(
    prefixes: Prefixes.power,
    prefix: SiPrefix.milli,
    text: '1',
  );

  @override
  void initState() {
    super.initState();
    _fromLeft();
  }

  @override
  void dispose() {
    for (final c in [..._inputs.values, _left, _right, _watts]) {
      c.dispose();
    }
    super.dispose();
  }

  double _log10(double x) => math.log(x) / math.ln10;

  SiController get _leftField => _dbMode == _DbMode.dbm ? _watts : _left;

  void _fromLeft() {
    final v = _leftField.value;
    _right.setValue(switch (_dbMode) {
      _ when v == null || v <= 0 => null,
      _DbMode.power => 10 * _log10(v),
      _DbMode.voltage => 20 * _log10(v),
      _DbMode.dbm => 10 * _log10(v / 1e-3),
    });
    setState(() {});
  }

  void _fromRight() {
    final db = _right.value;
    _leftField.setValue(switch (_dbMode) {
      _ when db == null => null,
      _DbMode.power => math.pow(10, db / 10).toDouble(),
      _DbMode.voltage => math.pow(10, db / 20).toDouble(),
      _DbMode.dbm => 1e-3 * math.pow(10, db / 10).toDouble(),
    });
    setState(() {});
  }

  String _categoryName(BuildContext context, _Category c) {
    final l10n = context.l10n;
    return switch (c) {
      _Category.current => l10n.current,
      _Category.voltage => l10n.voltage,
      _Category.resistance => l10n.resistance,
      _Category.capacitance => l10n.capacitance,
      _Category.inductance => l10n.inductance,
      _Category.frequency => l10n.frequency,
      _Category.power => l10n.power,
      _Category.decibel => l10n.decibels,
    };
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorPage(
      type: CalculatorType.unitConverter,
      formula: _category == _Category.decibel
          ? 'dB = 10·log₁₀(P₂/P₁) = 20·log₁₀(V₂/V₁)'
          : '1 m = 10⁻³  ·  1 µ = 10⁻⁶  ·  1 n = 10⁻⁹',
      children: [
        ChoiceRow<_Category>(
          choices: [
            for (final c in _Category.values)
              (value: c, label: _categoryName(context, c), dot: null),
          ],
          selected: _category,
          onChanged: (c) => setState(() => _category = c),
        ),
        AnimatedSwitcher(
          duration: AppDurations.normal,
          transitionBuilder: (child, a) => FadeTransition(
            opacity: a,
            child: SlideTransition(
              position: Tween(
                begin: const Offset(0, 0.04),
                end: Offset.zero,
              ).animate(a),
              child: child,
            ),
          ),
          child: KeyedSubtree(
            key: ValueKey(_category),
            child: _category == _Category.decibel
                ? _buildDb(context)
                : _buildSi(context),
          ),
        ),
      ],
    );
  }

  Widget _buildSi(BuildContext context) {
    final input = _inputs[_category]!;
    final value = input.value;
    return Column(
      children: [
        CalcSection(
          child: ValueField(
            controller: input,
            unit: _category.unit,
            label: _categoryName(context, _category),
            allowNegative: true,
            onChanged: () => setState(() {}),
          ),
        ),
        SizedBox(height: AppSizes.lg.h),
        for (final (i, p) in _category.prefixes.indexed)
          Padding(
            padding: EdgeInsets.only(bottom: AppSizes.sm.h),
            child: _ConversionRow(
              value: value == null
                  ? '—'
                  : formatPlain(value / p.factor, sig: 6),
              unit: '${p.symbol}${_category.unit}',
              highlighted: p == input.prefix,
            ).slideIn(index: i),
          ),
      ],
    );
  }

  Widget _buildDb(BuildContext context) {
    final l10n = context.l10n;
    final isDbm = _dbMode == _DbMode.dbm;
    final left = _leftField.value, right = _right.value;
    return Column(
      children: [
        ModeSwitch(
          values: _DbMode.values,
          labels: [l10n.power, l10n.voltage, 'dBm'],
          selected: _dbMode,
          onChanged: (m) {
            _dbMode = m;
            _fromLeft();
          },
        ),
        SizedBox(height: AppSizes.lg.h),
        CalcSection(
          child: Row(
            children: [
              Expanded(
                child: ValueField(
                  controller: _leftField,
                  unit: isDbm ? 'W' : '×',
                  label: isDbm ? l10n.power : l10n.ratio,
                  onChanged: _fromLeft,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.sm.w),
                child: Icon(
                  CupertinoIcons.arrow_right_arrow_left,
                  color: CalcAccent.of(context),
                ),
              ),
              Expanded(
                child: ValueField(
                  controller: _right,
                  unit: isDbm ? 'dBm' : 'dB',
                  label: l10n.decibels,
                  allowNegative: true,
                  onChanged: _fromRight,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSizes.lg.h),
        ResultPanel(
          label: l10n.decibels,
          value: right == null
              ? null
              : '${formatPlain(right, sig: 4)} ${isDbm ? 'dBm' : 'dB'}',
          caption: left == null
              ? null
              : (isDbm ? formatSi(left, 'W') : '${formatPlain(left, sig: 4)}×'),
        ),
      ],
    );
  }
}

class _ConversionRow extends StatelessWidget {
  const _ConversionRow({
    required this.value,
    required this.unit,
    required this.highlighted,
  });

  final String value;
  final String unit;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    return PressableScale(
      onTap: () {
        Clipboard.setData(ClipboardData(text: '$value $unit'));
        AppToast.success(context.l10n.copied);
      },
      child: AnimatedContainer(
        duration: AppDurations.normal,
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.lg.w,
          vertical: AppSizes.md.h,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
          gradient: highlighted
              ? LinearGradient(
                  colors: [
                    accent.withValues(alpha: 0.25),
                    accent.withValues(alpha: 0.08),
                  ],
                )
              : null,
          color: highlighted ? null : context.colors.surfaceContainerLow,
          border: Border.all(
            color: highlighted
                ? accent
                : context.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: digitalStyle(
                      size: 18.sp,
                      color: highlighted ? accent : context.colors.onSurface,
                    ),
                  ),
                ),
              ),
              AppSizes.md.horizontalSpace,
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.sm.w,
                  vertical: 2.h,
                ),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm.r),
                ),
                child: Text(
                  unit,
                  style: context.textTheme.labelLarge.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
