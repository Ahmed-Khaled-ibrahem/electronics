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
  String get navHome => 'Home';

  @override
  String get navSettings => 'Settings';

  @override
  String get homeGreeting => 'What are we building today?';

  @override
  String get homeSubtitle => 'Calculators, references and tools for makers.';

  @override
  String get categoryCalculators => 'Calculators';

  @override
  String get categoryCalculatorsDesc =>
      'Ohm\'s law, resistor codes, 555 timer and more';

  @override
  String get categoryReference => 'Reference';

  @override
  String get categoryReferenceDesc => 'Pinouts, ICs, sensors and protocols';

  @override
  String get categoryLearning => 'Learning';

  @override
  String get categoryLearningDesc =>
      'Step-by-step lessons, quizzes and projects';

  @override
  String get categoryTools => 'Tools';

  @override
  String get categoryToolsDesc => 'Bluetooth terminal, serial monitor, MQTT';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get themeChanged => 'Theme updated';

  @override
  String get languageChanged => 'Language updated';

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get retry => 'Retry';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get goHome => 'Go home';
}
