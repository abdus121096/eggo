// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Варка яйца';

  @override
  String get modeSoft => 'Всмятку';

  @override
  String get modeJammy => 'В мешочек';

  @override
  String get modeHard => 'Вкрутую';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get stageRaw => 'Сырое';

  @override
  String get stageWhiteSetting => 'Белок схватывается…';

  @override
  String get stageDone => 'Готово!';

  @override
  String get buttonStart => 'Старт';

  @override
  String get buttonPause => 'Пауза';

  @override
  String get buttonResume => 'Продолжить';

  @override
  String get buttonStop => 'Стоп';

  @override
  String get buttonReset => 'Сброс';

  @override
  String get notificationTitle => 'Яйцо готово! 🥚';

  @override
  String notificationBody(String modeLabel) {
    return '«$modeLabel» — самое время достать яйцо из кастрюли';
  }

  @override
  String get languageMenuLabel => 'Язык';

  @override
  String get languageSystemDefault => 'Системный';
}
