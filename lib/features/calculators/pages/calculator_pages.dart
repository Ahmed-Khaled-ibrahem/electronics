import 'package:cupertino_ui/cupertino_ui.dart';

import '../models/calculator_type.dart';
import 'battery_life_page.dart';
import 'resistor_power_page.dart';
import 'current_divider_page.dart';
import 'filter_page.dart';
import 'lc_resonance_page.dart';
import 'zener_page.dart';
import 'battery_pack_page.dart';
import 'wire_size_page.dart';
import 'decibel_page.dart';
import 'wavelength_page.dart';
import 'capacitor_code_page.dart';
import 'led_resistor_page.dart';
import 'number_base_page.dart';
import 'ohms_law_page.dart';
import 'op_amp_page.dart';
import 'resistor_color_page.dart';
import 'series_parallel_page.dart';
import 'smd_code_page.dart';
import 'time_constant_page.dart';
import 'timer555_page.dart';
import 'unit_converter_page.dart';
import 'voltage_divider_page.dart';
import 'wire_gauge_page.dart';

/// The page widget for each calculator.
Widget calculatorPage(CalculatorType type) => switch (type) {
  CalculatorType.ohmsLaw => const OhmsLawPage(),
  CalculatorType.resistorColor => const ResistorColorPage(),
  CalculatorType.smdCode => const SmdCodePage(),
  CalculatorType.capacitorCode => const CapacitorCodePage(),
  CalculatorType.voltageDivider => const VoltageDividerPage(),
  CalculatorType.ledResistor => const LedResistorPage(),
  CalculatorType.seriesParallel => const SeriesParallelPage(),
  CalculatorType.timeConstant => const TimeConstantPage(),
  CalculatorType.timer555 => const Timer555Page(),
  CalculatorType.opAmp => const OpAmpPage(),
  CalculatorType.batteryLife => const BatteryLifePage(),
  CalculatorType.wireGauge => const WireGaugePage(),
  CalculatorType.unitConverter => const UnitConverterPage(),
  CalculatorType.numberBase => const NumberBasePage(),
  CalculatorType.resistorPower => const ResistorPowerPage(),
  CalculatorType.currentDivider => const CurrentDividerPage(),
  CalculatorType.filter => const FilterPage(),
  CalculatorType.lcResonance => const LcResonancePage(),
  CalculatorType.zener => const ZenerPage(),
  CalculatorType.batteryPack => const BatteryPackPage(),
  CalculatorType.wireSize => const WireSizePage(),
  CalculatorType.decibel => const DecibelPage(),
  CalculatorType.wavelength => const WavelengthPage(),
};
