import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'alarm_service.dart';
import 'l10n/app_localizations.dart';
import 'screens/egg_timer_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AlarmService.init();
  runApp(const EggApp());
}

class EggApp extends StatefulWidget {
  const EggApp({super.key});

  @override
  State<EggApp> createState() => _EggAppState();
}

class _EggAppState extends State<EggApp> {
  Locale? _locale;

  void _setLocale(Locale? locale) => setState(() => _locale = locale);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: _locale,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        ...AppLocalizations.localizationsDelegates,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE8A33D)),
        scaffoldBackgroundColor: const Color(0xFFFFF8ED),
      ),
      home: EggTimerScreen(
        currentLocale: _locale,
        onLocaleChanged: _setLocale,
      ),
    );
  }
}
