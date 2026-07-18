// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Boil an Egg';

  @override
  String get modeSoft => 'Soft-boiled';

  @override
  String get modeJammy => 'Jammy';

  @override
  String get modeHard => 'Hard-boiled';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get stageRaw => 'Raw';

  @override
  String get stageWhiteSetting => 'White is setting…';

  @override
  String get stageDone => 'Done!';

  @override
  String get buttonStart => 'Start';

  @override
  String get buttonPause => 'Pause';

  @override
  String get buttonResume => 'Resume';

  @override
  String get buttonStop => 'Stop';

  @override
  String get buttonReset => 'Reset';

  @override
  String get notificationTitle => 'Egg is ready! 🥚';

  @override
  String notificationBody(String modeLabel) {
    return '\"$modeLabel\" — time to take the egg out of the pot';
  }

  @override
  String get languageMenuLabel => 'Language';

  @override
  String get languageSystemDefault => 'System';
}
