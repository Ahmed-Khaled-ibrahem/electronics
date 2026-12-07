import '../../../../core/localization/generated/app_localizations.dart';
import '../../logic/resistor_color.dart';

String bandColorName(AppLocalizations l10n, BandColor c) => switch (c) {
  BandColor.black => l10n.colorBlack,
  BandColor.brown => l10n.colorBrown,
  BandColor.red => l10n.colorRed,
  BandColor.orange => l10n.colorOrange,
  BandColor.yellow => l10n.colorYellow,
  BandColor.green => l10n.colorGreen,
  BandColor.blue => l10n.colorBlue,
  BandColor.violet => l10n.colorViolet,
  BandColor.grey => l10n.colorGrey,
  BandColor.white => l10n.colorWhite,
  BandColor.gold => l10n.colorGold,
  BandColor.silver => l10n.colorSilver,
};
