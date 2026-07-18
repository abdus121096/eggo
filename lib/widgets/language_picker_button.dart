import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class LanguagePickerButton extends StatelessWidget {
  final Locale? currentLocale;
  final ValueChanged<Locale?> onChanged;

  const LanguagePickerButton({
    super.key,
    required this.currentLocale,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopupMenuButton<Locale?>(
      tooltip: l10n.languageMenuLabel,
      icon: const Icon(Icons.language),
      onSelected: onChanged,
      itemBuilder: (context) => [
        CheckedPopupMenuItem(
          value: null,
          checked: currentLocale == null,
          child: Text(l10n.languageSystemDefault),
        ),
        const PopupMenuDivider(),
        CheckedPopupMenuItem(
          value: const Locale('ru'),
          checked: currentLocale?.languageCode == 'ru',
          child: const Text('Русский'),
        ),
        CheckedPopupMenuItem(
          value: const Locale('en'),
          checked: currentLocale?.languageCode == 'en',
          child: const Text('English'),
        ),
        CheckedPopupMenuItem(
          value: const Locale('es'),
          checked: currentLocale?.languageCode == 'es',
          child: const Text('Español'),
        ),
      ],
    );
  }
}
