import '../l10n/app_localizations.dart';

enum EggDoneness { soft, jammy, hard }

String eggDonenessLabel(AppLocalizations l10n, EggDoneness doneness) {
  switch (doneness) {
    case EggDoneness.soft:
      return l10n.modeSoft;
    case EggDoneness.jammy:
      return l10n.modeJammy;
    case EggDoneness.hard:
      return l10n.modeHard;
  }
}


class EggMode {
  final EggDoneness doneness;
  final Duration duration;

  const EggMode(this.doneness, this.duration);
}

const List<EggMode> eggModes = [
  EggMode(EggDoneness.soft, Duration(minutes: 4)),
  EggMode(EggDoneness.jammy, Duration(minutes: 6)),
  EggMode(EggDoneness.hard, Duration(minutes: 10)),
];

const int fullDoneSeconds = 600;
const int whiteSetSeconds = 150;
