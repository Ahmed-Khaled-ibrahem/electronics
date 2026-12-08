import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/localization/generated/app_localizations.dart';

/// Every calculator, in selector order, with its icon. All calculators share
/// the theme's primary color so the UI stays calm and consistent.
enum CalculatorType {
  ohmsLaw(CupertinoIcons.bolt),
  resistorColor(CupertinoIcons.paintbrush),
  smdCode(CupertinoIcons.square_grid_3x2),
  capacitorCode(CupertinoIcons.smallcircle_circle),
  voltageDivider(CupertinoIcons.arrow_branch),
  ledResistor(CupertinoIcons.lightbulb),
  seriesParallel(CupertinoIcons.square_split_1x2),
  timeConstant(CupertinoIcons.waveform_path_ecg),
  timer555(CupertinoIcons.timer),
  opAmp(CupertinoIcons.triangle),
  batteryLife(CupertinoIcons.battery_charging),
  wireGauge(CupertinoIcons.link),
  unitConverter(CupertinoIcons.arrow_right_arrow_left),
  numberBase(CupertinoIcons.number);

  const CalculatorType(this.icon);

  final IconData icon;

  String title(AppLocalizations l10n) => switch (this) {
    ohmsLaw => l10n.calcOhmsLaw,
    resistorColor => l10n.calcResistorColor,
    smdCode => l10n.calcSmd,
    capacitorCode => l10n.calcCapacitor,
    voltageDivider => l10n.calcDivider,
    ledResistor => l10n.calcLed,
    seriesParallel => l10n.calcSeriesParallel,
    timeConstant => l10n.calcTimeConstant,
    timer555 => l10n.calc555,
    opAmp => l10n.calcOpAmp,
    batteryLife => l10n.calcBattery,
    wireGauge => l10n.calcWire,
    unitConverter => l10n.calcUnits,
    numberBase => l10n.calcBase,
  };

  String description(AppLocalizations l10n) => switch (this) {
    ohmsLaw => l10n.calcOhmsLawDesc,
    resistorColor => l10n.calcResistorColorDesc,
    smdCode => l10n.calcSmdDesc,
    capacitorCode => l10n.calcCapacitorDesc,
    voltageDivider => l10n.calcDividerDesc,
    ledResistor => l10n.calcLedDesc,
    seriesParallel => l10n.calcSeriesParallelDesc,
    timeConstant => l10n.calcTimeConstantDesc,
    timer555 => l10n.calc555Desc,
    opAmp => l10n.calcOpAmpDesc,
    batteryLife => l10n.calcBatteryDesc,
    wireGauge => l10n.calcWireDesc,
    unitConverter => l10n.calcUnitsDesc,
    numberBase => l10n.calcBaseDesc,
  };
}
