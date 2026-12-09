import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';

enum _Q {
  v('V', 'V'),
  i('I', 'A'),
  r('R', 'Ω'),
  p('P', 'W');

  const _Q(this.symbol, this.unit);

  final String symbol;
  final String unit;
}

/// Type any two of V, I, R, P; the other two are calculated live.
/// The two most recently edited fields are the inputs.
class OhmsLawPage extends StatefulWidget {
  const OhmsLawPage({super.key});

  @override
  State<OhmsLawPage> createState() => _OhmsLawPageState();
}

class _OhmsLawPageState extends State<OhmsLawPage> {
  final _controllers = {
    _Q.v: SiController(prefixes: Prefixes.voltage),
    _Q.i: SiController(prefixes: Prefixes.current),
    _Q.r: SiController(prefixes: Prefixes.resistance),
    _Q.p: SiController(prefixes: Prefixes.power),
  };
  final List<_Q> _inputs = [];

  static const _formulas = {
    'vi': {_Q.r: 'R = V / I', _Q.p: 'P = V × I'},
    'vr': {_Q.i: 'I = V / R', _Q.p: 'P = V² / R'},
    'vp': {_Q.i: 'I = P / V', _Q.r: 'R = V² / P'},
    'ir': {_Q.v: 'V = I × R', _Q.p: 'P = I² × R'},
    'ip': {_Q.v: 'V = P / I', _Q.r: 'R = P / I²'},
    'rp': {_Q.v: 'V = √(P × R)', _Q.i: 'I = √(P / R)'},
  };

  String get _pairKey => (List.of(
    _inputs,
  )..sort((a, b) => a.index - b.index)).map((q) => q.name).join();

  void _edited(_Q q) {
    _inputs.remove(q);
    if (!_controllers[q]!.isEmpty) _inputs.insert(0, q);
    if (_inputs.length > 2) _inputs.removeRange(2, _inputs.length);
    _recalculate();
  }

  void _recalculate() {
    final outputs = _Q.values.where((q) => !_inputs.contains(q));
    final solved = _inputs.length == 2 ? _solve() : null;
    for (final q in outputs) {
      _controllers[q]!.setValue(solved?[q]);
    }
    setState(() {});
  }

  Map<_Q, double>? _solve() {
    final known = {for (final q in _inputs) q: _controllers[q]!.value};
    if (known.values.any((v) => v == null || v <= 0)) return null;
    final k = known.cast<_Q, double>();
    double v, i;
    switch (_pairKey) {
      case 'vi':
        (v, i) = (k[_Q.v]!, k[_Q.i]!);
      case 'vr':
        (v, i) = (k[_Q.v]!, k[_Q.v]! / k[_Q.r]!);
      case 'vp':
        (v, i) = (k[_Q.v]!, k[_Q.p]! / k[_Q.v]!);
      case 'ir':
        (v, i) = (k[_Q.i]! * k[_Q.r]!, k[_Q.i]!);
      case 'ip':
        (v, i) = (k[_Q.p]! / k[_Q.i]!, k[_Q.i]!);
      default: // rp
        (v, i) = (
          math.sqrt(k[_Q.p]! * k[_Q.r]!),
          math.sqrt(k[_Q.p]! / k[_Q.r]!),
        );
    }
    return {_Q.v: v, _Q.i: i, _Q.r: v / i, _Q.p: v * i};
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  String _name(BuildContext context, _Q q) {
    final l10n = context.l10n;
    return switch (q) {
      _Q.v => l10n.voltage,
      _Q.i => l10n.current,
      _Q.r => l10n.resistance,
      _Q.p => l10n.power,
    };
  }

  @override
  Widget build(BuildContext context) {
    final solved = _inputs.length == 2;
    final formulas = solved ? _formulas[_pairKey]! : const <_Q, String>{};

    return CalculatorPage(
      type: CalculatorType.ohmsLaw,
      formula: 'V = I × R   ·   P = V × I',
      children: [
        Text(
          context.l10n.ohmsHint,
          style: context.textTheme.bodyMedium.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final gap = AppSizes.md.w;
            // One card per row: inputs keep the full width for long numbers.
            final width = constraints.maxWidth;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final q in _Q.values)
                  SizedBox(
                    width: width,
                    child: _QuantityCard(
                      symbol: q.symbol,
                      name: _name(context, q),
                      calculated: solved && !_inputs.contains(q),
                      child: ValueField(
                        controller: _controllers[q]!,
                        unit: q.unit,
                        highlighted: solved && !_inputs.contains(q),
                        onChanged: () => _edited(q),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        CalcSection(
          title: context.l10n.formula,
          child: AnimatedSize(
            duration: AppDurations.normal,
            alignment: AlignmentDirectional.topStart,
            child: formulas.isEmpty
                ? Text(
                    context.l10n.enterValues,
                    style: context.textTheme.bodySmall,
                  )
                : Wrap(
                    spacing: AppSizes.sm.w,
                    runSpacing: AppSizes.sm.h,
                    children: [
                      for (final (i, e) in formulas.entries.indexed)
                        _FormulaChip(
                          key: ValueKey(e.value),
                          text: e.value,
                        ).popIn(delay: AppDurations.stagger * i),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _QuantityCard extends StatelessWidget {
  const _QuantityCard({
    required this.symbol,
    required this.name,
    required this.calculated,
    required this.child,
  });

  final String symbol;
  final String name;
  final bool calculated;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accent = CalcAccent.of(context);
    return AnimatedContainer(
      duration: AppDurations.normal,
      padding: EdgeInsets.all(AppSizes.md.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusXl.r),
        color: calculated
            ? accent.withValues(alpha: 0.06)
            : colors.surfaceContainerLow,
        border: Border.all(
          color: calculated
              ? accent.withValues(alpha: 0.5)
              : colors.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AnimatedContainer(
                duration: AppDurations.normal,
                width: 34.r,
                height: 34.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: calculated ? accent : accent.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  symbol,
                  style: digitalStyle(
                    size: 15.sp,
                    color: calculated ? colors.onPrimary : accent,
                  ),
                ),
              ),
              AppSizes.sm.horizontalSpace,
              Expanded(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          AppSizes.md.verticalSpace,
          child,
        ],
      ),
    );
  }
}

class _FormulaChip extends StatelessWidget {
  const _FormulaChip({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final color = CalcAccent.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.md.w,
        vertical: AppSizes.sm.h,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Text(
          text,
          style: monoStyle(size: 15.sp, color: color),
        ),
      ),
    );
  }
}
