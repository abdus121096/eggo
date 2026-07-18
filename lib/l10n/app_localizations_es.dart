// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Cocer un huevo';

  @override
  String get modeSoft => 'Pasado por agua';

  @override
  String get modeJammy => 'Mollet';

  @override
  String get modeHard => 'Duro';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get stageRaw => 'Crudo';

  @override
  String get stageWhiteSetting => 'La clara se está cuajando…';

  @override
  String get stageDone => '¡Listo!';

  @override
  String get buttonStart => 'Iniciar';

  @override
  String get buttonPause => 'Pausa';

  @override
  String get buttonResume => 'Continuar';

  @override
  String get buttonStop => 'Parar';

  @override
  String get buttonReset => 'Reiniciar';

  @override
  String get notificationTitle => '¡El huevo está listo! 🥚';

  @override
  String notificationBody(String modeLabel) {
    return '«$modeLabel» — es hora de sacar el huevo de la olla';
  }

  @override
  String get languageMenuLabel => 'Idioma';

  @override
  String get languageSystemDefault => 'Sistema';
}
