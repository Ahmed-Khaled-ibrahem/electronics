import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/generated/app_localizations.dart';

/// Every calculator, in selector order, with its icon. All calculators share
/// the theme's primary color so the UI stays calm and consistent.
enum CalculatorType {
  ohmsLaw(Symbols.electric_bolt_rounded),
  resistorColor(Symbols.palette_rounded),
  smdCode(Symbols.memory_rounded),
  capacitorCode(Symbols.adjust_rounded),
  voltageDivider(Symbols.call_split_rounded),
  ledResistor(Symbols.lightbulb_rounded),
  seriesParallel(Symbols.account_tree_rounded),
  timeConstant(Symbols.show_chart_rounded),
  timer555(Symbols.timelapse_rounded),
  opAmp(Symbols.change_history_rounded),
  batteryLife(Symbols.battery_charging_full_rounded),
  wireGauge(Symbols.cable_rounded),
  unitConverter(Symbols.swap_horiz_rounded),
  numberBase(Symbols.data_array_rounded);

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
