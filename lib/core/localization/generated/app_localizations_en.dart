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
  String get welcomeSubtitle =>
      'Your pocket toolkit for circuits, components and code.';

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
}
