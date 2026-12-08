import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../logic/si.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/result_panel.dart';
import '../widgets/common/result_tile.dart';
import '../widgets/common/si_controller.dart';
import '../widgets/common/value_field.dart';
import '../widgets/visuals/battery_view.dart';

class BatteryLifePage extends StatefulWidget {
  const BatteryLifePage({super.key});

  @override
  State<BatteryLifePage> createState() => _BatteryLifePageState();
}

class _BatteryLifePageState extends State<BatteryLifePage> {
  final _capacity = SiController(
    prefixes: const [SiPrefix.milli, SiPrefix.none],
    prefix: SiPrefix.milli,
    text: '2000',
  );
  final _load = SiController(
    prefixes: Prefixes.current,
    prefix: SiPrefix.milli,
    text: '150',
  );
  double _usable = 0.8;

  @override
  void dispose() {
    _capacity.dispose();
    _load.dispose();
    super.dispose();
  }

  static String formatDuration(double hours, AppLocalizations l10n) {
    final totalMinutes = (hours * 60).round();
    final d = totalMinutes ~/ (24 * 60);
    final h = (totalMinutes % (24 * 60)) ~/ 60;
    final m = totalMinutes % 60;
    return [
      if (d > 0) '$d${l10n.unitDay}',
      if (h > 0) '$h${l10n.unitHour}',
      if (m > 0 || totalMinutes == 0) '$m${l10n.unitMinute}',
    ].join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cap = _capacity.value, load = _load.value;
    final valid = cap != null && load != null && cap > 0 && load > 0;
    final hours = valid ? cap * _usable / load : null;
    final accent = CalcAccent.of(context);

    return CalculatorPage(
      type: CalculatorType.batteryLife,
      formula: 't = capacity × usable% / load',
      children: [
        CalcSection(
          child: BatteryView(active: valid, label: ''),
        ),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ValueField(
                controller: _capacity,
                unit: 'Ah',
                label: l10n.batteryCapacity,
                onChanged: () => setState(() {}),
              ),
              const SizedBox(height: 12),
              ValueField(
                controller: _load,
                unit: 'A',
                label: l10n.loadCurrent,
                onChanged: () => setState(() {}),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.usableCapacity,
                      style: context.textTheme.labelMedium,
                    ),
                  ),
                  Text(
                    '${(_usable * 100).round()}%',
                    style: digitalStyle(size: 16.sp, color: accent),
                  ),
                ],
              ),
              CupertinoSlider(
                value: _usable,
                min: 0.5,
                max: 1,
                divisions: 10,
                activeColor: accent,
                onChanged: (v) => setState(() => _usable = v),
              ),
            ],
          ),
        ),
        ResultPanel(
          label: l10n.batteryLife,
          value: hours == null ? null : formatDuration(hours, l10n),
        ),
        if (hours != null)
          ResultGrid(
            children: [
              ResultTile(
                label: l10n.totalHours,
                value: '${formatPlain(hours, sig: 4)} ${l10n.unitHour}',
              ),
              ResultTile(
                label: l10n.effectiveCapacity,
                value: formatSi(cap! * _usable, 'Ah'),
              ),
            ],
          ),
      ],
    );
  }
}
