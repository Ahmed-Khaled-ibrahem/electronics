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
import '../widgets/common/mode_switch.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../../../core/widgets/app_icon_button.dart';

enum _Kind { resistors, capacitors }

class SeriesParallelPage extends StatefulWidget {
  const SeriesParallelPage({super.key});

  @override
  State<SeriesParallelPage> createState() => _SeriesParallelPageState();
}

class _SeriesParallelPageState extends State<SeriesParallelPage> {
  _Kind _kind = _Kind.resistors;
  int _nextId = 0;
  late final Map<_Kind, List<(int, SiController)>> _items = {
    _Kind.resistors: [_new(_Kind.resistors, '1'), _new(_Kind.resistors, '2.2')],
    _Kind.capacitors: [
      _new(_Kind.capacitors, '100'),
      _new(_Kind.capacitors, '220'),
    ],
  };

  (int, SiController) _new(_Kind kind, [String text = '']) => (
    _nextId++,
    kind == _Kind.resistors
        ? SiController(
            prefixes: const [SiPrefix.none, SiPrefix.kilo, SiPrefix.mega],
            prefix: SiPrefix.kilo,
            text: text,
          )
        : SiController(
            prefixes: const [
              SiPrefix.pico,
              SiPrefix.nano,
              SiPrefix.micro,
              SiPrefix.milli,
            ],
            prefix: SiPrefix.nano,
            text: text,
          ),
  );

  @override
  void dispose() {
    for (final list in _items.values) {
      for (final (_, c) in list) {
        c.dispose();
      }
    }
    super.dispose();
  }

  void _add() => setState(() => _items[_kind]!.add(_new(_kind)));

  void _remove(int id) {
    final list = _items[_kind]!;
    final index = list.indexWhere((e) => e.$1 == id);
    final removed = list.removeAt(index).$2;
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) => removed.dispose());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final list = _items[_kind]!;
    final unit = _kind == _Kind.resistors ? 'Ω' : 'F';
    final values = [for (final (_, c) in list) c.value]
        .whereType<double>()
        .where((v) => v > 0)
        .toList();

    final sum = values.isEmpty ? null : values.reduce((a, b) => a + b);
    final reciprocal = values.isEmpty
        ? null
        : 1 / values.map((v) => 1 / v).reduce((a, b) => a + b);
    // Resistors add in series; capacitors add in parallel.
    final series = _kind == _Kind.resistors ? sum : reciprocal;
    final parallel = _kind == _Kind.resistors ? reciprocal : sum;
    final symbol = _kind == _Kind.resistors ? 'R' : 'C';

    return CalculatorPage(
      type: CalculatorType.seriesParallel,
      formula: _kind == _Kind.resistors
          ? 'Rs = R1 + R2 …   1/Rp = 1/R1 + 1/R2 …'
          : 'Cp = C1 + C2 …   1/Cs = 1/C1 + 1/C2 …',
      children: [
        ModeSwitch(
          values: _Kind.values,
          labels: [l10n.resistors, l10n.capacitors],
          selected: _kind,
          onChanged: (k) => setState(() => _kind = k),
        ),
        CalcSection(
          title:
              '${list.length} × ${_kind == _Kind.resistors ? l10n.resistors : l10n.capacitors}',
          child: AnimatedSize(
            duration: AppDurations.normal,
            curve: AppCurves.standard,
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                for (final (i, (id, controller)) in list.indexed)
                  Padding(
                    key: ValueKey(id),
                    padding: EdgeInsets.only(bottom: AppSizes.md.h),
                    child: Row(
                      children: [
                        _IndexBadge(text: '$symbol${i + 1}'),
                        AppSizes.sm.horizontalSpace,
                        Expanded(
                          child: ValueField(
                            controller: controller,
                            unit: unit,
                            onChanged: () => setState(() {}),
                          ),
                        ),
                        AppIconButton(
                          color: context.colors.error,
                          size: 20,
                          onPressed: list.length > 2 ? () => _remove(id) : null,
                          icon: const Icon(CupertinoIcons.trash),
                        ),
                      ],
                    ).slideIn(),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.tinted(
                    onPressed: list.length < 12 ? _add : null,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(CupertinoIcons.add, size: 18),
                        AppSizes.sm.horizontalSpace,
                        Text(l10n.addComponent),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        ResultPanel(
          label: l10n.series,
          value: series == null ? null : formatSi(series, unit),
        ),
        ResultPanel(
          label: l10n.parallel,
          value: parallel == null ? null : formatSi(parallel, unit),
        ),
      ],
    );
  }
}

class _IndexBadge extends StatelessWidget {
  const _IndexBadge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    return Container(
      width: 44.r,
      height: 44.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: accent.withValues(alpha: 0.15),
        border: Border.all(color: accent.withValues(alpha: 0.5)),
      ),
      child: Text(
        text,
        style: digitalStyle(size: 12.sp, color: accent),
      ),
    );
  }
}
