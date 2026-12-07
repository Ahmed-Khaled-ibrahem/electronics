// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Electronics';

  @override
  String get settings => 'Settings';

  @override
  String get welcomeTitle => 'Welcome, maker 👋';

  @override
  String get welcomeSubtitle => 'Make it electronic ⚡';

  @override
  String get featuresTitle => 'Features';

  @override
  String get featuresEmptyTitle => 'Tools are on the way';

  @override
  String get featuresEmptySubtitle =>
      'Calculators, references and lessons will appear here soon.';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsAbout => 'About';

  @override
  String get systemDefault => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get moreApps => 'More apps by the developer';

  @override
  String get moreAppsSubtitle => 'Explore other apps on the store';

  @override
  String get contactUs => 'Contact us';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get craftedBy => 'Crafted with care by';

  @override
  String get couldNotOpenLink => 'Couldn\'t open the link';

  @override
  String get emailCopied => 'Email copied to clipboard';

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get retry => 'Retry';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get goHome => 'Go home';

  @override
  String get calculators => 'Calculators';

  @override
  String get enterValues => 'Enter values to calculate';

  @override
  String get invalidInput => 'Invalid value';

  @override
  String get copied => 'Copied';

  @override
  String get formula => 'Formula';

  @override
  String get calcOhmsLaw => 'Ohm\'s Law';

  @override
  String get calcOhmsLawDesc => 'Find V, I, R and P from any two';

  @override
  String get calcResistorColor => 'Resistor Colors';

  @override
  String get calcResistorColorDesc => 'Color bands to value and back';

  @override
  String get calcSmd => 'SMD Resistor';

  @override
  String get calcSmdDesc => 'Decode 103, 4R7 and EIA-96';

  @override
  String get calcCapacitor => 'Capacitor Code';

  @override
  String get calcCapacitorDesc => 'Turn 104 into 100 nF';

  @override
  String get calcDivider => 'Voltage Divider';

  @override
  String get calcDividerDesc => 'Output voltage of two resistors';

  @override
  String get calcLed => 'LED Resistor';

  @override
  String get calcLedDesc => 'Series resistor for your LEDs';

  @override
  String get calcSeriesParallel => 'Series & Parallel';

  @override
  String get calcSeriesParallelDesc => 'Combine resistors or capacitors';

  @override
  String get calcTimeConstant => 'RC / RL';

  @override
  String get calcTimeConstantDesc => 'Time constant and cutoff frequency';

  @override
  String get calc555 => '555 Timer';

  @override
  String get calc555Desc => 'Astable and monostable timing';

  @override
  String get calcOpAmp => 'Op-Amp Gain';

  @override
  String get calcOpAmpDesc => 'Inverting and non-inverting';

  @override
  String get calcBattery => 'Battery Life';

  @override
  String get calcBatteryDesc => 'How long will it run?';

  @override
  String get calcWire => 'Wire Gauge';

  @override
  String get calcWireDesc => 'AWG size and voltage drop';

  @override
  String get calcUnits => 'Unit Converter';

  @override
  String get calcUnitsDesc => 'mA ↔ A, µF ↔ nF, dB';

  @override
  String get calcBase => 'Number Base';

  @override
  String get calcBaseDesc => 'Binary, hex, octal, decimal';

  @override
  String get voltage => 'Voltage';

  @override
  String get current => 'Current';

  @override
  String get resistance => 'Resistance';

  @override
  String get power => 'Power';

  @override
  String get capacitance => 'Capacitance';

  @override
  String get inductance => 'Inductance';

  @override
  String get frequency => 'Frequency';

  @override
  String get ohmsHint =>
      'Type any two values — the other two are calculated instantly.';

  @override
  String get colorsToValue => 'Colors → Value';

  @override
  String get valueToColors => 'Value → Colors';

  @override
  String bandsCount(int count) {
    return '$count bands';
  }

  @override
  String get tolerance => 'Tolerance';

  @override
  String get tempco => 'Temperature coefficient';

  @override
  String get tapBandHint => 'Tap a band, then pick its color';

  @override
  String get outOfRange => 'Can\'t be encoded with color bands';

  @override
  String roundedTo(String value) {
    return 'Rounded to $value';
  }

  @override
  String get colorBlack => 'Black';

  @override
  String get colorBrown => 'Brown';

  @override
  String get colorRed => 'Red';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorViolet => 'Violet';

  @override
  String get colorGrey => 'Grey';

  @override
  String get colorWhite => 'White';

  @override
  String get colorGold => 'Gold';

  @override
  String get colorSilver => 'Silver';

  @override
  String get marking => 'Marking';

  @override
  String get codeType => 'Code type';

  @override
  String get typicalTolerance => 'Typical tolerance';

  @override
  String get unknownCode => 'Unrecognized code';

  @override
  String get smdThreeDigit => '3-digit';

  @override
  String get smdFourDigit => '4-digit';

  @override
  String get smdEia96 => 'EIA-96';

  @override
  String get smdRNotation => 'R = decimal point';

  @override
  String get smdJumper => 'Zero-ohm jumper';

  @override
  String get inputVoltage => 'Input voltage';

  @override
  String get outputVoltage => 'Output voltage';

  @override
  String get dividerRatio => 'Ratio';

  @override
  String powerIn(String name) {
    return 'Power in $name';
  }

  @override
  String get ledColor => 'LED color';

  @override
  String get supplyVoltage => 'Supply voltage';

  @override
  String get forwardVoltage => 'LED forward voltage';

  @override
  String get ledCurrent => 'LED current';

  @override
  String get ledCount => 'LEDs in series';

  @override
  String get nearestStandard => 'Standard resistor (E12)';

  @override
  String get exactValue => 'Exact';

  @override
  String get recommendedRating => 'Recommended rating';

  @override
  String get ledVoltageTooLow =>
      'Supply voltage must be higher than the LEDs\' total forward voltage';

  @override
  String get resistors => 'Resistors';

  @override
  String get capacitors => 'Capacitors';

  @override
  String get addComponent => 'Add';

  @override
  String get series => 'Series';

  @override
  String get parallel => 'Parallel';

  @override
  String get timeConstant => 'Time constant (τ)';

  @override
  String get settlingTime => 'Settling time (5τ)';

  @override
  String get cutoffFrequency => 'Cutoff frequency';

  @override
  String get astable => 'Astable';

  @override
  String get monostable => 'Monostable';

  @override
  String get period => 'Period';

  @override
  String get highTime => 'High time';

  @override
  String get lowTime => 'Low time';

  @override
  String get dutyCycle => 'Duty cycle';

  @override
  String get pulseWidth => 'Pulse width';

  @override
  String get trigger => 'Trigger';

  @override
  String get output => 'Output';

  @override
  String get input => 'Input';

  @override
  String get inverting => 'Inverting';

  @override
  String get nonInverting => 'Non-inverting';

  @override
  String get gain => 'Gain';

  @override
  String get gainDb => 'Gain (dB)';

  @override
  String get batteryCapacity => 'Battery capacity';

  @override
  String get loadCurrent => 'Load current';

  @override
  String get usableCapacity => 'Usable capacity';

  @override
  String get batteryLife => 'Battery life';

  @override
  String get totalHours => 'Total hours';

  @override
  String get effectiveCapacity => 'Effective capacity';

  @override
  String get unitDay => 'd';

  @override
  String get unitHour => 'h';

  @override
  String get unitMinute => 'm';

  @override
  String get copper => 'Copper';

  @override
  String get aluminum => 'Aluminum';

  @override
  String get diameter => 'Diameter';

  @override
  String get crossSection => 'Cross-section';

  @override
  String get resistancePerKm => 'Resistance per km';

  @override
  String get voltageDrop => 'Voltage drop';

  @override
  String get wireLength => 'Length (one way)';

  @override
  String dropOfSupply(String percent) {
    return '$percent% of supply voltage';
  }

  @override
  String get wireResistance => 'Wire resistance (round trip)';

  @override
  String get powerLoss => 'Power loss';

  @override
  String get decibels => 'Decibels';

  @override
  String get ratio => 'Ratio';

  @override
  String get decimal => 'Decimal';

  @override
  String get hexadecimal => 'Hexadecimal';

  @override
  String get binary => 'Binary';

  @override
  String get octal => 'Octal';

  @override
  String get signedValue => 'Signed (two\'s complement)';

  @override
  String get tapBitsHint => 'Tap bits to flip them';

  @override
  String tooLargeForBits(int bits) {
    return 'Too large for $bits bits';
  }

  @override
  String get reference => 'Reference';

  @override
  String get referenceSearchHint => 'Search pinouts, ICs, sensors…';

  @override
  String get favorites => 'Favorites';

  @override
  String get folders => 'Folders';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get noResultsHint => 'Try another word, like a part number or a tag.';

  @override
  String get emptyFolder => 'This folder is empty for now.';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get copyCode => 'Copy code';

  @override
  String get codeCopied => 'Code copied';

  @override
  String get calloutNote => 'Note';

  @override
  String get calloutTip => 'Tip';

  @override
  String get calloutWarning => 'Warning';

  @override
  String get pinColumn => 'Pin';

  @override
  String get functionColumn => 'Function';

  @override
  String get truthTable => 'Truth table';

  @override
  String get invalidBlock => 'This part of the page could not be shown';

  @override
  String get notFound => 'Not found';

  @override
  String get clearSearch => 'Clear search';
}
