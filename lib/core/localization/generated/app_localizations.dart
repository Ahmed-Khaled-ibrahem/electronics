import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get appTitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome, maker 👋'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Make it electronic'**
  String get welcomeSubtitle;

  /// No description provided for @featuresTitle.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get featuresTitle;

  /// No description provided for @featuresEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools are on the way'**
  String get featuresEmptyTitle;

  /// No description provided for @featuresEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Calculators, references and lessons will appear here soon.'**
  String get featuresEmptySubtitle;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemDefault;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @moreApps.
  ///
  /// In en, this message translates to:
  /// **'More apps by the developer'**
  String get moreApps;

  /// No description provided for @moreAppsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore other apps on the store'**
  String get moreAppsSubtitle;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @craftedBy.
  ///
  /// In en, this message translates to:
  /// **'Crafted with care by'**
  String get craftedBy;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link'**
  String get couldNotOpenLink;

  /// No description provided for @emailCopied.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get emailCopied;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorGeneric;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go home'**
  String get goHome;

  /// No description provided for @calculators.
  ///
  /// In en, this message translates to:
  /// **'Calculators'**
  String get calculators;

  /// No description provided for @enterValues.
  ///
  /// In en, this message translates to:
  /// **'Enter values to calculate'**
  String get enterValues;

  /// No description provided for @invalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid value'**
  String get invalidInput;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @formula.
  ///
  /// In en, this message translates to:
  /// **'Formula'**
  String get formula;

  /// No description provided for @calcOhmsLaw.
  ///
  /// In en, this message translates to:
  /// **'Ohm\'s Law'**
  String get calcOhmsLaw;

  /// No description provided for @calcOhmsLawDesc.
  ///
  /// In en, this message translates to:
  /// **'Find V, I, R and P from any two'**
  String get calcOhmsLawDesc;

  /// No description provided for @calcResistorColor.
  ///
  /// In en, this message translates to:
  /// **'Resistor Colors'**
  String get calcResistorColor;

  /// No description provided for @calcResistorColorDesc.
  ///
  /// In en, this message translates to:
  /// **'Color bands to value and back'**
  String get calcResistorColorDesc;

  /// No description provided for @calcSmd.
  ///
  /// In en, this message translates to:
  /// **'SMD Resistor'**
  String get calcSmd;

  /// No description provided for @calcSmdDesc.
  ///
  /// In en, this message translates to:
  /// **'Decode 103, 4R7 and EIA-96'**
  String get calcSmdDesc;

  /// No description provided for @calcCapacitor.
  ///
  /// In en, this message translates to:
  /// **'Capacitor Code'**
  String get calcCapacitor;

  /// No description provided for @calcCapacitorDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn 104 into 100 nF'**
  String get calcCapacitorDesc;

  /// No description provided for @calcDivider.
  ///
  /// In en, this message translates to:
  /// **'Voltage Divider'**
  String get calcDivider;

  /// No description provided for @calcDividerDesc.
  ///
  /// In en, this message translates to:
  /// **'Output voltage of two resistors'**
  String get calcDividerDesc;

  /// No description provided for @calcLed.
  ///
  /// In en, this message translates to:
  /// **'LED Resistor'**
  String get calcLed;

  /// No description provided for @calcLedDesc.
  ///
  /// In en, this message translates to:
  /// **'Series resistor for your LEDs'**
  String get calcLedDesc;

  /// No description provided for @calcSeriesParallel.
  ///
  /// In en, this message translates to:
  /// **'Series & Parallel'**
  String get calcSeriesParallel;

  /// No description provided for @calcSeriesParallelDesc.
  ///
  /// In en, this message translates to:
  /// **'Combine resistors or capacitors'**
  String get calcSeriesParallelDesc;

  /// No description provided for @calcTimeConstant.
  ///
  /// In en, this message translates to:
  /// **'RC / RL'**
  String get calcTimeConstant;

  /// No description provided for @calcTimeConstantDesc.
  ///
  /// In en, this message translates to:
  /// **'Time constant and cutoff frequency'**
  String get calcTimeConstantDesc;

  /// No description provided for @calc555.
  ///
  /// In en, this message translates to:
  /// **'555 Timer'**
  String get calc555;

  /// No description provided for @calc555Desc.
  ///
  /// In en, this message translates to:
  /// **'Astable and monostable timing'**
  String get calc555Desc;

  /// No description provided for @calcOpAmp.
  ///
  /// In en, this message translates to:
  /// **'Op-Amp Gain'**
  String get calcOpAmp;

  /// No description provided for @calcOpAmpDesc.
  ///
  /// In en, this message translates to:
  /// **'Inverting and non-inverting'**
  String get calcOpAmpDesc;

  /// No description provided for @calcBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery Life'**
  String get calcBattery;

  /// No description provided for @calcBatteryDesc.
  ///
  /// In en, this message translates to:
  /// **'How long will it run?'**
  String get calcBatteryDesc;

  /// No description provided for @calcWire.
  ///
  /// In en, this message translates to:
  /// **'Wire Gauge'**
  String get calcWire;

  /// No description provided for @calcWireDesc.
  ///
  /// In en, this message translates to:
  /// **'AWG size and voltage drop'**
  String get calcWireDesc;

  /// No description provided for @calcUnits.
  ///
  /// In en, this message translates to:
  /// **'Unit Converter'**
  String get calcUnits;

  /// No description provided for @calcUnitsDesc.
  ///
  /// In en, this message translates to:
  /// **'mA ↔ A, µF ↔ nF, dB'**
  String get calcUnitsDesc;

  /// No description provided for @calcBase.
  ///
  /// In en, this message translates to:
  /// **'Number Base'**
  String get calcBase;

  /// No description provided for @calcBaseDesc.
  ///
  /// In en, this message translates to:
  /// **'Binary, hex, octal, decimal'**
  String get calcBaseDesc;

  /// No description provided for @voltage.
  ///
  /// In en, this message translates to:
  /// **'Voltage'**
  String get voltage;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @resistance.
  ///
  /// In en, this message translates to:
  /// **'Resistance'**
  String get resistance;

  /// No description provided for @power.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get power;

  /// No description provided for @capacitance.
  ///
  /// In en, this message translates to:
  /// **'Capacitance'**
  String get capacitance;

  /// No description provided for @inductance.
  ///
  /// In en, this message translates to:
  /// **'Inductance'**
  String get inductance;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @ohmsHint.
  ///
  /// In en, this message translates to:
  /// **'Type any two values — the other two are calculated instantly.'**
  String get ohmsHint;

  /// No description provided for @colorsToValue.
  ///
  /// In en, this message translates to:
  /// **'Colors → Value'**
  String get colorsToValue;

  /// No description provided for @valueToColors.
  ///
  /// In en, this message translates to:
  /// **'Value → Colors'**
  String get valueToColors;

  /// No description provided for @bandsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} bands'**
  String bandsCount(int count);

  /// No description provided for @tolerance.
  ///
  /// In en, this message translates to:
  /// **'Tolerance'**
  String get tolerance;

  /// No description provided for @tempco.
  ///
  /// In en, this message translates to:
  /// **'Temperature coefficient'**
  String get tempco;

  /// No description provided for @tapBandHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a band, then pick its color'**
  String get tapBandHint;

  /// No description provided for @outOfRange.
  ///
  /// In en, this message translates to:
  /// **'Can\'t be encoded with color bands'**
  String get outOfRange;

  /// No description provided for @roundedTo.
  ///
  /// In en, this message translates to:
  /// **'Rounded to {value}'**
  String roundedTo(String value);

  /// No description provided for @colorBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get colorBlack;

  /// No description provided for @colorBrown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get colorBrown;

  /// No description provided for @colorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get colorRed;

  /// No description provided for @colorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get colorOrange;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colorYellow;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get colorViolet;

  /// No description provided for @colorGrey.
  ///
  /// In en, this message translates to:
  /// **'Grey'**
  String get colorGrey;

  /// No description provided for @colorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get colorWhite;

  /// No description provided for @colorGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get colorGold;

  /// No description provided for @colorSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get colorSilver;

  /// No description provided for @marking.
  ///
  /// In en, this message translates to:
  /// **'Marking'**
  String get marking;

  /// No description provided for @codeType.
  ///
  /// In en, this message translates to:
  /// **'Code type'**
  String get codeType;

  /// No description provided for @typicalTolerance.
  ///
  /// In en, this message translates to:
  /// **'Typical tolerance'**
  String get typicalTolerance;

  /// No description provided for @unknownCode.
  ///
  /// In en, this message translates to:
  /// **'Unrecognized code'**
  String get unknownCode;

  /// No description provided for @smdThreeDigit.
  ///
  /// In en, this message translates to:
  /// **'3-digit'**
  String get smdThreeDigit;

  /// No description provided for @smdFourDigit.
  ///
  /// In en, this message translates to:
  /// **'4-digit'**
  String get smdFourDigit;

  /// No description provided for @smdEia96.
  ///
  /// In en, this message translates to:
  /// **'EIA-96'**
  String get smdEia96;

  /// No description provided for @smdRNotation.
  ///
  /// In en, this message translates to:
  /// **'R = decimal point'**
  String get smdRNotation;

  /// No description provided for @smdJumper.
  ///
  /// In en, this message translates to:
  /// **'Zero-ohm jumper'**
  String get smdJumper;

  /// No description provided for @inputVoltage.
  ///
  /// In en, this message translates to:
  /// **'Input voltage'**
  String get inputVoltage;

  /// No description provided for @outputVoltage.
  ///
  /// In en, this message translates to:
  /// **'Output voltage'**
  String get outputVoltage;

  /// No description provided for @dividerRatio.
  ///
  /// In en, this message translates to:
  /// **'Ratio'**
  String get dividerRatio;

  /// No description provided for @powerIn.
  ///
  /// In en, this message translates to:
  /// **'Power in {name}'**
  String powerIn(String name);

  /// No description provided for @ledColor.
  ///
  /// In en, this message translates to:
  /// **'LED color'**
  String get ledColor;

  /// No description provided for @supplyVoltage.
  ///
  /// In en, this message translates to:
  /// **'Supply voltage'**
  String get supplyVoltage;

  /// No description provided for @forwardVoltage.
  ///
  /// In en, this message translates to:
  /// **'LED forward voltage'**
  String get forwardVoltage;

  /// No description provided for @ledCurrent.
  ///
  /// In en, this message translates to:
  /// **'LED current'**
  String get ledCurrent;

  /// No description provided for @ledCount.
  ///
  /// In en, this message translates to:
  /// **'LEDs in series'**
  String get ledCount;

  /// No description provided for @nearestStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard resistor (E12)'**
  String get nearestStandard;

  /// No description provided for @exactValue.
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get exactValue;

  /// No description provided for @recommendedRating.
  ///
  /// In en, this message translates to:
  /// **'Recommended rating'**
  String get recommendedRating;

  /// No description provided for @ledVoltageTooLow.
  ///
  /// In en, this message translates to:
  /// **'Supply voltage must be higher than the LEDs\' total forward voltage'**
  String get ledVoltageTooLow;

  /// No description provided for @resistors.
  ///
  /// In en, this message translates to:
  /// **'Resistors'**
  String get resistors;

  /// No description provided for @capacitors.
  ///
  /// In en, this message translates to:
  /// **'Capacitors'**
  String get capacitors;

  /// No description provided for @addComponent.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addComponent;

  /// No description provided for @series.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get series;

  /// No description provided for @parallel.
  ///
  /// In en, this message translates to:
  /// **'Parallel'**
  String get parallel;

  /// No description provided for @timeConstant.
  ///
  /// In en, this message translates to:
  /// **'Time constant (τ)'**
  String get timeConstant;

  /// No description provided for @settlingTime.
  ///
  /// In en, this message translates to:
  /// **'Settling time (5τ)'**
  String get settlingTime;

  /// No description provided for @cutoffFrequency.
  ///
  /// In en, this message translates to:
  /// **'Cutoff frequency'**
  String get cutoffFrequency;

  /// No description provided for @astable.
  ///
  /// In en, this message translates to:
  /// **'Astable'**
  String get astable;

  /// No description provided for @monostable.
  ///
  /// In en, this message translates to:
  /// **'Monostable'**
  String get monostable;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @highTime.
  ///
  /// In en, this message translates to:
  /// **'High time'**
  String get highTime;

  /// No description provided for @lowTime.
  ///
  /// In en, this message translates to:
  /// **'Low time'**
  String get lowTime;

  /// No description provided for @dutyCycle.
  ///
  /// In en, this message translates to:
  /// **'Duty cycle'**
  String get dutyCycle;

  /// No description provided for @pulseWidth.
  ///
  /// In en, this message translates to:
  /// **'Pulse width'**
  String get pulseWidth;

  /// No description provided for @trigger.
  ///
  /// In en, this message translates to:
  /// **'Trigger'**
  String get trigger;

  /// No description provided for @output.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get output;

  /// No description provided for @input.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get input;

  /// No description provided for @inverting.
  ///
  /// In en, this message translates to:
  /// **'Inverting'**
  String get inverting;

  /// No description provided for @nonInverting.
  ///
  /// In en, this message translates to:
  /// **'Non-inverting'**
  String get nonInverting;

  /// No description provided for @gain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get gain;

  /// No description provided for @gainDb.
  ///
  /// In en, this message translates to:
  /// **'Gain (dB)'**
  String get gainDb;

  /// No description provided for @batteryCapacity.
  ///
  /// In en, this message translates to:
  /// **'Battery capacity'**
  String get batteryCapacity;

  /// No description provided for @loadCurrent.
  ///
  /// In en, this message translates to:
  /// **'Load current'**
  String get loadCurrent;

  /// No description provided for @usableCapacity.
  ///
  /// In en, this message translates to:
  /// **'Usable capacity'**
  String get usableCapacity;

  /// No description provided for @batteryLife.
  ///
  /// In en, this message translates to:
  /// **'Battery life'**
  String get batteryLife;

  /// No description provided for @totalHours.
  ///
  /// In en, this message translates to:
  /// **'Total hours'**
  String get totalHours;

  /// No description provided for @effectiveCapacity.
  ///
  /// In en, this message translates to:
  /// **'Effective capacity'**
  String get effectiveCapacity;

  /// No description provided for @unitDay.
  ///
  /// In en, this message translates to:
  /// **'d'**
  String get unitDay;

  /// No description provided for @unitHour.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get unitHour;

  /// No description provided for @unitMinute.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get unitMinute;

  /// No description provided for @copper.
  ///
  /// In en, this message translates to:
  /// **'Copper'**
  String get copper;

  /// No description provided for @aluminum.
  ///
  /// In en, this message translates to:
  /// **'Aluminum'**
  String get aluminum;

  /// No description provided for @diameter.
  ///
  /// In en, this message translates to:
  /// **'Diameter'**
  String get diameter;

  /// No description provided for @crossSection.
  ///
  /// In en, this message translates to:
  /// **'Cross-section'**
  String get crossSection;

  /// No description provided for @resistancePerKm.
  ///
  /// In en, this message translates to:
  /// **'Resistance per km'**
  String get resistancePerKm;

  /// No description provided for @voltageDrop.
  ///
  /// In en, this message translates to:
  /// **'Voltage drop'**
  String get voltageDrop;

  /// No description provided for @wireLength.
  ///
  /// In en, this message translates to:
  /// **'Length (one way)'**
  String get wireLength;

  /// No description provided for @dropOfSupply.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of supply voltage'**
  String dropOfSupply(String percent);

  /// No description provided for @wireResistance.
  ///
  /// In en, this message translates to:
  /// **'Wire resistance (round trip)'**
  String get wireResistance;

  /// No description provided for @powerLoss.
  ///
  /// In en, this message translates to:
  /// **'Power loss'**
  String get powerLoss;

  /// No description provided for @decibels.
  ///
  /// In en, this message translates to:
  /// **'Decibels'**
  String get decibels;

  /// No description provided for @ratio.
  ///
  /// In en, this message translates to:
  /// **'Ratio'**
  String get ratio;

  /// No description provided for @decimal.
  ///
  /// In en, this message translates to:
  /// **'Decimal'**
  String get decimal;

  /// No description provided for @hexadecimal.
  ///
  /// In en, this message translates to:
  /// **'Hexadecimal'**
  String get hexadecimal;

  /// No description provided for @binary.
  ///
  /// In en, this message translates to:
  /// **'Binary'**
  String get binary;

  /// No description provided for @octal.
  ///
  /// In en, this message translates to:
  /// **'Octal'**
  String get octal;

  /// No description provided for @signedValue.
  ///
  /// In en, this message translates to:
  /// **'Signed (two\'s complement)'**
  String get signedValue;

  /// No description provided for @tapBitsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap bits to flip them'**
  String get tapBitsHint;

  /// No description provided for @tooLargeForBits.
  ///
  /// In en, this message translates to:
  /// **'Too large for {bits} bits'**
  String tooLargeForBits(int bits);

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reference;

  /// No description provided for @referenceSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search pinouts, ICs, sensors…'**
  String get referenceSearchHint;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @folders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get folders;

  /// No description provided for @learn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learn;

  /// No description provided for @learnSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search lessons…'**
  String get learnSearchHint;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String itemsCount(int count);

  /// No description provided for @searchResults.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No results} =1{1 result} other{{count} results}}'**
  String searchResults(int count);

  /// No description provided for @noResultsHint.
  ///
  /// In en, this message translates to:
  /// **'Try another word, like a part number or a tag.'**
  String get noResultsHint;

  /// No description provided for @emptyFolder.
  ///
  /// In en, this message translates to:
  /// **'This folder is empty for now.'**
  String get emptyFolder;

  /// No description provided for @addFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFavorite;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get copyCode;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get codeCopied;

  /// No description provided for @calloutNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get calloutNote;

  /// No description provided for @calloutTip.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get calloutTip;

  /// No description provided for @calloutWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get calloutWarning;

  /// No description provided for @pinColumn.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pinColumn;

  /// No description provided for @functionColumn.
  ///
  /// In en, this message translates to:
  /// **'Function'**
  String get functionColumn;

  /// No description provided for @truthTable.
  ///
  /// In en, this message translates to:
  /// **'Truth table'**
  String get truthTable;

  /// No description provided for @invalidBlock.
  ///
  /// In en, this message translates to:
  /// **'This part of the page could not be shown'**
  String get invalidBlock;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get notFound;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @bleTerminal.
  ///
  /// In en, this message translates to:
  /// **'BLE'**
  String get bleTerminal;

  /// No description provided for @classicTerminal.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Classic'**
  String get classicTerminal;

  /// No description provided for @terminalMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get terminalMessageHint;

  /// No description provided for @terminalNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get terminalNotConnected;

  /// No description provided for @terminalSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get terminalSend;

  /// No description provided for @terminalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get terminalEmptyTitle;

  /// No description provided for @terminalEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Type a command below. Whatever the device sends shows up here.'**
  String get terminalEmptyHint;

  /// No description provided for @terminalOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get terminalOptions;

  /// No description provided for @statusConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get statusConnecting;

  /// No description provided for @statusConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get statusConnected;

  /// No description provided for @statusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get statusDisconnected;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get statusFailed;

  /// No description provided for @lineEndingNone.
  ///
  /// In en, this message translates to:
  /// **'No line ending'**
  String get lineEndingNone;

  /// No description provided for @displayText.
  ///
  /// In en, this message translates to:
  /// **'Show as text'**
  String get displayText;

  /// No description provided for @displayHex.
  ///
  /// In en, this message translates to:
  /// **'Show as hex'**
  String get displayHex;

  /// No description provided for @showTimestamps.
  ///
  /// In en, this message translates to:
  /// **'Timestamps'**
  String get showTimestamps;

  /// No description provided for @clearLog.
  ///
  /// In en, this message translates to:
  /// **'Clear messages'**
  String get clearLog;

  /// No description provided for @setupGuide.
  ///
  /// In en, this message translates to:
  /// **'Setup guide'**
  String get setupGuide;

  /// No description provided for @howToConnect.
  ///
  /// In en, this message translates to:
  /// **'How to connect'**
  String get howToConnect;

  /// No description provided for @reconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get reconnect;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @sendFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send: {error}'**
  String sendFailed(String error);

  /// No description provided for @connectFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect: {error}'**
  String connectFailed(String error);

  /// No description provided for @connectedTo.
  ///
  /// In en, this message translates to:
  /// **'Connected to {name}'**
  String connectedTo(String name);

  /// No description provided for @disconnectedFrom.
  ///
  /// In en, this message translates to:
  /// **'Disconnected from {name}'**
  String disconnectedFrom(String name);

  /// No description provided for @connectionLost.
  ///
  /// In en, this message translates to:
  /// **'Connection lost'**
  String get connectionLost;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @stopScan.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopScan;

  /// No description provided for @scanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning…'**
  String get scanning;

  /// No description provided for @nearbyDevices.
  ///
  /// In en, this message translates to:
  /// **'Nearby devices'**
  String get nearbyDevices;

  /// No description provided for @noDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No devices found'**
  String get noDevicesFound;

  /// No description provided for @noDevicesHint.
  ///
  /// In en, this message translates to:
  /// **'Make sure your board is powered and advertising, then scan again.'**
  String get noDevicesHint;

  /// No description provided for @unnamedDevice.
  ///
  /// In en, this message translates to:
  /// **'Unnamed device'**
  String get unnamedDevice;

  /// No description provided for @showUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Show unnamed devices'**
  String get showUnnamed;

  /// No description provided for @hideUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Hide unnamed devices'**
  String get hideUnnamed;

  /// No description provided for @uartBadge.
  ///
  /// In en, this message translates to:
  /// **'UART'**
  String get uartBadge;

  /// No description provided for @bluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off'**
  String get bluetoothOff;

  /// No description provided for @bluetoothOffHint.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth to find and connect to devices.'**
  String get bluetoothOffHint;

  /// No description provided for @bluetoothOffHintIos.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth in Control Center or Settings.'**
  String get bluetoothOffHintIos;

  /// No description provided for @turnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get turnOn;

  /// No description provided for @bluetoothDenied.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth access needed'**
  String get bluetoothDenied;

  /// No description provided for @bluetoothDeniedHint.
  ///
  /// In en, this message translates to:
  /// **'Allow this app to use Bluetooth (Nearby devices) to scan and connect.'**
  String get bluetoothDeniedHint;

  /// No description provided for @allowAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow access'**
  String get allowAccess;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @bluetoothUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth isn\'t available'**
  String get bluetoothUnsupported;

  /// No description provided for @bluetoothUnsupportedHint.
  ///
  /// In en, this message translates to:
  /// **'This device has no Bluetooth adapter this feature can use.'**
  String get bluetoothUnsupportedHint;

  /// No description provided for @bleStep1.
  ///
  /// In en, this message translates to:
  /// **'Upload the BLE UART sketch from the setup guide to your ESP32.'**
  String get bleStep1;

  /// No description provided for @bleStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap Scan and pick your board. UART devices are marked and listed first.'**
  String get bleStep2;

  /// No description provided for @bleStep3.
  ///
  /// In en, this message translates to:
  /// **'Type a command and send it. Replies show up like a chat.'**
  String get bleStep3;

  /// No description provided for @dataChannel.
  ///
  /// In en, this message translates to:
  /// **'Data channel'**
  String get dataChannel;

  /// No description provided for @chooseChannel.
  ///
  /// In en, this message translates to:
  /// **'Choose data channel'**
  String get chooseChannel;

  /// No description provided for @chooseChannelHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the characteristic to receive from (notify) and the one to send to (write).'**
  String get chooseChannelHint;

  /// No description provided for @receiveChannel.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get receiveChannel;

  /// No description provided for @sendChannel.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendChannel;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @noUartFound.
  ///
  /// In en, this message translates to:
  /// **'No serial characteristic found. Choose one from Options → Data channel.'**
  String get noUartFound;

  /// No description provided for @channelInfo.
  ///
  /// In en, this message translates to:
  /// **'{profile} · MTU {mtu}'**
  String channelInfo(String profile, int mtu);

  /// No description provided for @customChannel.
  ///
  /// In en, this message translates to:
  /// **'Custom channel'**
  String get customChannel;

  /// No description provided for @pairedDevices.
  ///
  /// In en, this message translates to:
  /// **'Paired devices'**
  String get pairedDevices;

  /// No description provided for @noPairedDevices.
  ///
  /// In en, this message translates to:
  /// **'No paired devices'**
  String get noPairedDevices;

  /// No description provided for @noPairedDevicesHint.
  ///
  /// In en, this message translates to:
  /// **'Pair your HC-05 / HC-06 in Android\'s Bluetooth settings first (PIN 1234 or 0000).'**
  String get noPairedDevicesHint;

  /// No description provided for @pairNewDevice.
  ///
  /// In en, this message translates to:
  /// **'Pair new device'**
  String get pairNewDevice;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @classicStep1.
  ///
  /// In en, this message translates to:
  /// **'Wire the module and power it. Its LED blinks fast while waiting.'**
  String get classicStep1;

  /// No description provided for @classicStep2.
  ///
  /// In en, this message translates to:
  /// **'Pair it in Android\'s Bluetooth settings with PIN 1234 or 0000.'**
  String get classicStep2;

  /// No description provided for @classicStep3.
  ///
  /// In en, this message translates to:
  /// **'Pick it from the list below and start chatting.'**
  String get classicStep3;

  /// No description provided for @androidOnly.
  ///
  /// In en, this message translates to:
  /// **'Available on Android only'**
  String get androidOnly;

  /// No description provided for @androidOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'iPhone doesn\'t support Bluetooth Classic serial (SPP). Use BLE with an ESP32 or an HM-10 module instead.'**
  String get androidOnlyHint;

  /// No description provided for @mqttTerminal.
  ///
  /// In en, this message translates to:
  /// **'MQTT'**
  String get mqttTerminal;

  /// No description provided for @mqttPublicTitle.
  ///
  /// In en, this message translates to:
  /// **'Public and not secured'**
  String get mqttPublicTitle;

  /// No description provided for @mqttPublicBody.
  ///
  /// In en, this message translates to:
  /// **'Messages go through a public internet broker with no password or encryption. Anyone who knows your board\'s MAC address can read them and send it commands. Don\'t send passwords or control anything dangerous.'**
  String get mqttPublicBody;

  /// No description provided for @yourBoards.
  ///
  /// In en, this message translates to:
  /// **'Your boards'**
  String get yourBoards;

  /// No description provided for @noBoards.
  ///
  /// In en, this message translates to:
  /// **'No boards yet'**
  String get noBoards;

  /// No description provided for @noBoardsHint.
  ///
  /// In en, this message translates to:
  /// **'Add your ESP32 by its MAC address. The sketch prints it in the Serial Monitor.'**
  String get noBoardsHint;

  /// No description provided for @addBoard.
  ///
  /// In en, this message translates to:
  /// **'Add board'**
  String get addBoard;

  /// No description provided for @macAddress.
  ///
  /// In en, this message translates to:
  /// **'MAC address'**
  String get macAddress;

  /// No description provided for @invalidMac.
  ///
  /// In en, this message translates to:
  /// **'Enter 12 hex digits, like 24:6F:28:AB:CD:EF'**
  String get invalidMac;

  /// No description provided for @boardName.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get boardName;

  /// No description provided for @boardNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Garage ESP32'**
  String get boardNameHint;

  /// No description provided for @saveAndConnect.
  ///
  /// In en, this message translates to:
  /// **'Save and connect'**
  String get saveAndConnect;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @broker.
  ///
  /// In en, this message translates to:
  /// **'Broker'**
  String get broker;

  /// No description provided for @brokerHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get brokerHost;

  /// No description provided for @brokerPort.
  ///
  /// In en, this message translates to:
  /// **'TCP port'**
  String get brokerPort;

  /// No description provided for @brokerWsPort.
  ///
  /// In en, this message translates to:
  /// **'WebSocket port (web)'**
  String get brokerWsPort;

  /// No description provided for @brokerHint.
  ///
  /// In en, this message translates to:
  /// **'Your ESP32 sketch must use the same broker host and TCP port.'**
  String get brokerHint;

  /// No description provided for @useDefaultBroker.
  ///
  /// In en, this message translates to:
  /// **'Use the default broker'**
  String get useDefaultBroker;

  /// No description provided for @brokerValue.
  ///
  /// In en, this message translates to:
  /// **'Broker: {host}'**
  String brokerValue(String host);

  /// No description provided for @mqttConnectingTo.
  ///
  /// In en, this message translates to:
  /// **'Connecting to {host}…'**
  String mqttConnectingTo(String host);

  /// No description provided for @mqttListening.
  ///
  /// In en, this message translates to:
  /// **'Connected. Listening to board {mac}'**
  String mqttListening(String mac);

  /// No description provided for @mqttDeviceOnline.
  ///
  /// In en, this message translates to:
  /// **'Board is online'**
  String get mqttDeviceOnline;

  /// No description provided for @mqttDeviceOffline.
  ///
  /// In en, this message translates to:
  /// **'Board is offline. Check its power and Wi-Fi.'**
  String get mqttDeviceOffline;

  /// No description provided for @mqttStep1.
  ///
  /// In en, this message translates to:
  /// **'Upload the MQTT sketch from the setup guide to your ESP32, with your Wi-Fi name and password.'**
  String get mqttStep1;

  /// No description provided for @mqttStep2.
  ///
  /// In en, this message translates to:
  /// **'Open the Serial Monitor at 115200 baud and copy the MAC address it prints.'**
  String get mqttStep2;

  /// No description provided for @mqttStep3.
  ///
  /// In en, this message translates to:
  /// **'Tap Add board, paste the MAC and chat with your board from anywhere.'**
  String get mqttStep3;

  /// No description provided for @calcPower.
  ///
  /// In en, this message translates to:
  /// **'Resistor Power'**
  String get calcPower;

  /// No description provided for @calcPowerDesc.
  ///
  /// In en, this message translates to:
  /// **'Heat in a resistor and the rating to buy'**
  String get calcPowerDesc;

  /// No description provided for @calcFilter.
  ///
  /// In en, this message translates to:
  /// **'RC / RL Filter'**
  String get calcFilter;

  /// No description provided for @calcFilterDesc.
  ///
  /// In en, this message translates to:
  /// **'Low-pass and high-pass cutoff and response'**
  String get calcFilterDesc;

  /// No description provided for @calcLc.
  ///
  /// In en, this message translates to:
  /// **'LC Resonance'**
  String get calcLc;

  /// No description provided for @calcLcDesc.
  ///
  /// In en, this message translates to:
  /// **'Resonant frequency of a coil and a capacitor'**
  String get calcLcDesc;

  /// No description provided for @calcZener.
  ///
  /// In en, this message translates to:
  /// **'Zener Regulator'**
  String get calcZener;

  /// No description provided for @calcZenerDesc.
  ///
  /// In en, this message translates to:
  /// **'Series resistor and Zener power'**
  String get calcZenerDesc;

  /// No description provided for @calcPack.
  ///
  /// In en, this message translates to:
  /// **'Battery Pack'**
  String get calcPack;

  /// No description provided for @calcPackDesc.
  ///
  /// In en, this message translates to:
  /// **'Cells in series and parallel'**
  String get calcPackDesc;

  /// No description provided for @calcWireSize.
  ///
  /// In en, this message translates to:
  /// **'Wire Size'**
  String get calcWireSize;

  /// No description provided for @calcWireSizeDesc.
  ///
  /// In en, this message translates to:
  /// **'Thinnest wire for an allowed voltage drop'**
  String get calcWireSizeDesc;

  /// No description provided for @calcDecibel.
  ///
  /// In en, this message translates to:
  /// **'Decibels'**
  String get calcDecibel;

  /// No description provided for @calcDecibelDesc.
  ///
  /// In en, this message translates to:
  /// **'dB, power and voltage ratios, dBm'**
  String get calcDecibelDesc;

  /// No description provided for @calcWavelength.
  ///
  /// In en, this message translates to:
  /// **'Wavelength'**
  String get calcWavelength;

  /// No description provided for @calcWavelengthDesc.
  ///
  /// In en, this message translates to:
  /// **'Frequency ⇄ wavelength and antenna length'**
  String get calcWavelengthDesc;

  /// No description provided for @calcCurrentDivider.
  ///
  /// In en, this message translates to:
  /// **'Current Divider'**
  String get calcCurrentDivider;

  /// No description provided for @calcCurrentDividerDesc.
  ///
  /// In en, this message translates to:
  /// **'How current splits between branches'**
  String get calcCurrentDividerDesc;

  /// No description provided for @knownValue.
  ///
  /// In en, this message translates to:
  /// **'Known value'**
  String get knownValue;

  /// No description provided for @powerDissipated.
  ///
  /// In en, this message translates to:
  /// **'Power dissipated'**
  String get powerDissipated;

  /// No description provided for @safetyMarginNote.
  ///
  /// In en, this message translates to:
  /// **'Rating chosen at twice the dissipated power'**
  String get safetyMarginNote;

  /// No description provided for @lowPass.
  ///
  /// In en, this message translates to:
  /// **'Low-pass'**
  String get lowPass;

  /// No description provided for @highPass.
  ///
  /// In en, this message translates to:
  /// **'High-pass'**
  String get highPass;

  /// No description provided for @signalFrequency.
  ///
  /// In en, this message translates to:
  /// **'Signal frequency'**
  String get signalFrequency;

  /// No description provided for @phaseShift.
  ///
  /// In en, this message translates to:
  /// **'Phase shift'**
  String get phaseShift;

  /// No description provided for @outputLevel.
  ///
  /// In en, this message translates to:
  /// **'Output level'**
  String get outputLevel;

  /// No description provided for @resonantFrequency.
  ///
  /// In en, this message translates to:
  /// **'Resonant frequency'**
  String get resonantFrequency;

  /// No description provided for @angularFrequency.
  ///
  /// In en, this message translates to:
  /// **'Angular frequency (ω)'**
  String get angularFrequency;

  /// No description provided for @reactanceAtResonance.
  ///
  /// In en, this message translates to:
  /// **'Reactance at resonance'**
  String get reactanceAtResonance;

  /// No description provided for @characteristicImpedance.
  ///
  /// In en, this message translates to:
  /// **'Characteristic impedance'**
  String get characteristicImpedance;

  /// No description provided for @zenerVoltage.
  ///
  /// In en, this message translates to:
  /// **'Zener voltage'**
  String get zenerVoltage;

  /// No description provided for @zenerMinCurrent.
  ///
  /// In en, this message translates to:
  /// **'Minimum Zener current'**
  String get zenerMinCurrent;

  /// No description provided for @seriesResistor.
  ///
  /// In en, this message translates to:
  /// **'Series resistor'**
  String get seriesResistor;

  /// No description provided for @zenerPowerNoLoad.
  ///
  /// In en, this message translates to:
  /// **'Zener power (no load)'**
  String get zenerPowerNoLoad;

  /// No description provided for @resistorPower.
  ///
  /// In en, this message translates to:
  /// **'Resistor power'**
  String get resistorPower;

  /// No description provided for @zenerInputTooLow.
  ///
  /// In en, this message translates to:
  /// **'Input voltage must be higher than the Zener voltage'**
  String get zenerInputTooLow;

  /// No description provided for @zenerStandardNote.
  ///
  /// In en, this message translates to:
  /// **'Rounded down to E12 so the Zener always gets enough current'**
  String get zenerStandardNote;

  /// No description provided for @cellType.
  ///
  /// In en, this message translates to:
  /// **'Cell type'**
  String get cellType;

  /// No description provided for @chemistryAlkaline.
  ///
  /// In en, this message translates to:
  /// **'Alkaline'**
  String get chemistryAlkaline;

  /// No description provided for @cellCapacity.
  ///
  /// In en, this message translates to:
  /// **'Cell capacity'**
  String get cellCapacity;

  /// No description provided for @cellsInSeries.
  ///
  /// In en, this message translates to:
  /// **'Cells in series (S)'**
  String get cellsInSeries;

  /// No description provided for @stringsInParallel.
  ///
  /// In en, this message translates to:
  /// **'Strings in parallel (P)'**
  String get stringsInParallel;

  /// No description provided for @packVoltage.
  ///
  /// In en, this message translates to:
  /// **'Pack voltage (nominal)'**
  String get packVoltage;

  /// No description provided for @fullVoltage.
  ///
  /// In en, this message translates to:
  /// **'Fully charged'**
  String get fullVoltage;

  /// No description provided for @emptyVoltage.
  ///
  /// In en, this message translates to:
  /// **'Empty (cutoff)'**
  String get emptyVoltage;

  /// No description provided for @packCapacity.
  ///
  /// In en, this message translates to:
  /// **'Pack capacity'**
  String get packCapacity;

  /// No description provided for @packEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get packEnergy;

  /// No description provided for @cellCount.
  ///
  /// In en, this message translates to:
  /// **'Cells'**
  String get cellCount;

  /// No description provided for @maxDrop.
  ///
  /// In en, this message translates to:
  /// **'Allowed drop'**
  String get maxDrop;

  /// No description provided for @minimumWire.
  ///
  /// In en, this message translates to:
  /// **'Minimum wire size'**
  String get minimumWire;

  /// No description provided for @noWireFits.
  ///
  /// In en, this message translates to:
  /// **'Even 4/0 AWG is too thin for this drop'**
  String get noWireFits;

  /// No description provided for @powerRatio.
  ///
  /// In en, this message translates to:
  /// **'Power ratio'**
  String get powerRatio;

  /// No description provided for @voltageRatio.
  ///
  /// In en, this message translates to:
  /// **'Voltage ratio'**
  String get voltageRatio;

  /// No description provided for @linkedFieldsHint.
  ///
  /// In en, this message translates to:
  /// **'Type in any field; the others follow.'**
  String get linkedFieldsHint;

  /// No description provided for @absolutePower.
  ///
  /// In en, this message translates to:
  /// **'Absolute power (dBm)'**
  String get absolutePower;

  /// No description provided for @rmsInto50.
  ///
  /// In en, this message translates to:
  /// **'RMS voltage into 50 Ω'**
  String get rmsInto50;

  /// No description provided for @peakToPeakInto50.
  ///
  /// In en, this message translates to:
  /// **'Peak-to-peak into 50 Ω'**
  String get peakToPeakInto50;

  /// No description provided for @wavelength.
  ///
  /// In en, this message translates to:
  /// **'Wavelength'**
  String get wavelength;

  /// No description provided for @velocityFactor.
  ///
  /// In en, this message translates to:
  /// **'Velocity factor'**
  String get velocityFactor;

  /// No description provided for @velocityFactorHint.
  ///
  /// In en, this message translates to:
  /// **'1 in air, about 0.66 in coax, 0.95 for wire antennas'**
  String get velocityFactorHint;

  /// No description provided for @halfWave.
  ///
  /// In en, this message translates to:
  /// **'Half wave (λ/2)'**
  String get halfWave;

  /// No description provided for @quarterWave.
  ///
  /// In en, this message translates to:
  /// **'Quarter wave (λ/4)'**
  String get quarterWave;

  /// No description provided for @totalCurrent.
  ///
  /// In en, this message translates to:
  /// **'Total current'**
  String get totalCurrent;

  /// No description provided for @currentIn.
  ///
  /// In en, this message translates to:
  /// **'Current in {name}'**
  String currentIn(String name);

  /// No description provided for @equivalentResistance.
  ///
  /// In en, this message translates to:
  /// **'Equivalent resistance'**
  String get equivalentResistance;

  /// No description provided for @branchVoltage.
  ///
  /// In en, this message translates to:
  /// **'Voltage across branches'**
  String get branchVoltage;

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get rateApp;

  /// No description provided for @rateAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying it? A review helps a lot'**
  String get rateAppSubtitle;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share the app'**
  String get shareApp;

  /// No description provided for @shareAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send it to a friend who builds electronics'**
  String get shareAppSubtitle;

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Electronics: calculators, pinouts and beginner lessons for makers. Free on Android and iPhone:'**
  String get shareAppMessage;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard'**
  String get linkCopied;

  /// No description provided for @enjoyAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying the app?'**
  String get enjoyAppTitle;

  /// No description provided for @enjoyAppBody.
  ///
  /// In en, this message translates to:
  /// **'Rate it on the store or share it with a friend who builds electronics. It really helps.'**
  String get enjoyAppBody;

  /// No description provided for @enjoyAppBodyShareOnly.
  ///
  /// In en, this message translates to:
  /// **'Share it with a friend who builds electronics. It really helps.'**
  String get enjoyAppBodyShareOnly;

  /// No description provided for @rateButton.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rateButton;

  /// No description provided for @shareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'Share with friends'**
  String get shareWithFriends;

  /// No description provided for @photoComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Photo coming soon'**
  String get photoComingSoon;

  /// No description provided for @gamepad.
  ///
  /// In en, this message translates to:
  /// **'Gamepad'**
  String get gamepad;

  /// No description provided for @gamepadStep1.
  ///
  /// In en, this message translates to:
  /// **'Upload the gamepad sketch from the setup guide to your ESP32.'**
  String get gamepadStep1;

  /// No description provided for @gamepadStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap Scan and pick your board (ESP32-Gamepad).'**
  String get gamepadStep2;

  /// No description provided for @gamepadStep3.
  ///
  /// In en, this message translates to:
  /// **'Use the controls. Every press and stick move is sent as a short text line your code reads.'**
  String get gamepadStep3;

  /// No description provided for @gamepadLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get gamepadLayout;

  /// No description provided for @layoutJoystickButtons.
  ///
  /// In en, this message translates to:
  /// **'Joystick + buttons'**
  String get layoutJoystickButtons;

  /// No description provided for @layoutDpadButtons.
  ///
  /// In en, this message translates to:
  /// **'D-pad + buttons'**
  String get layoutDpadButtons;

  /// No description provided for @layoutTwoJoysticks.
  ///
  /// In en, this message translates to:
  /// **'Two joysticks'**
  String get layoutTwoJoysticks;

  /// No description provided for @gamepadSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get gamepadSent;

  /// No description provided for @gamepadReceived.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get gamepadReceived;

  /// No description provided for @gamepadSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get gamepadSelect;

  /// No description provided for @gamepadStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get gamepadStart;

  /// No description provided for @gamepadOptions.
  ///
  /// In en, this message translates to:
  /// **'Gamepad options'**
  String get gamepadOptions;

  /// No description provided for @joystickLabel.
  ///
  /// In en, this message translates to:
  /// **'{side} joystick'**
  String joystickLabel(String side);

  /// No description provided for @joystickLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get joystickLeft;

  /// No description provided for @joystickRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get joystickRight;

  /// No description provided for @dpadUp.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get dpadUp;

  /// No description provided for @dpadDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get dpadDown;

  /// No description provided for @dpadLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get dpadLeft;

  /// No description provided for @dpadRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get dpadRight;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
