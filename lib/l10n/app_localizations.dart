import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('ru')
  ];

  /// App title / on-screen heading
  ///
  /// In en, this message translates to:
  /// **'Boil an Egg'**
  String get appTitle;

  /// Shortest doneness level, ~4 minutes
  ///
  /// In en, this message translates to:
  /// **'Soft-boiled'**
  String get modeSoft;

  /// Medium doneness level, ~6 minutes
  ///
  /// In en, this message translates to:
  /// **'Jammy'**
  String get modeJammy;

  /// Longest doneness level, ~10 minutes
  ///
  /// In en, this message translates to:
  /// **'Hard-boiled'**
  String get modeHard;

  /// Abbreviated minutes label shown on a mode chip
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// Egg stage label for the first few seconds of cooking
  ///
  /// In en, this message translates to:
  /// **'Raw'**
  String get stageRaw;

  /// Egg stage label while the white is turning opaque
  ///
  /// In en, this message translates to:
  /// **'White is setting…'**
  String get stageWhiteSetting;

  /// Egg stage label once the timer reaches the target time
  ///
  /// In en, this message translates to:
  /// **'Done!'**
  String get stageDone;

  /// Button label to begin the timer
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get buttonStart;

  /// Button label to pause the running timer
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get buttonPause;

  /// Button label to resume a paused timer
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get buttonResume;

  /// Button label to silence the ringing alarm
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get buttonStop;

  /// Button label to clear the current timer
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get buttonReset;

  /// Title of the alarm notification shown when the egg is done
  ///
  /// In en, this message translates to:
  /// **'Egg is ready! 🥚'**
  String get notificationTitle;

  /// Body of the alarm notification shown when the egg is done
  ///
  /// In en, this message translates to:
  /// **'\"{modeLabel}\" — time to take the egg out of the pot'**
  String notificationBody(String modeLabel);

  /// Tooltip for the top-right language picker icon button
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageMenuLabel;

  /// Menu option to follow the device's system language instead of a manually picked one
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystemDefault;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'ru': return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
