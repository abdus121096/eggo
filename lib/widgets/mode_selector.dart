import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/egg_mode.dart';

class ModeSelector extends StatelessWidget {
  final int selectedIndex;
  final bool enabled;
  final ValueChanged<int> onSelected;

  const ModeSelector({
    super.key,
    required this.selectedIndex,
    required this.enabled,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: IgnorePointer(
        ignoring: !enabled,
        child: Wrap(
          spacing: 8,
          alignment: WrapAlignment.center,
          children: List.generate(eggModes.length, (i) {
            final mode = eggModes[i];
            final selected = i == selectedIndex;
            return ChoiceChip(
              label: Text(
                  '${eggDonenessLabel(l10n, mode.doneness)} · '
                  '${l10n.minutesShort(mode.duration.inMinutes)}'),
              selected: selected,
              onSelected: (_) => onSelected(i),
              selectedColor: const Color(0xFFE8A33D),
              labelStyle: TextStyle(
                color: selected ? Colors.white : const Color(0xFF6B4423),
                fontWeight: FontWeight.w600,
              ),
              backgroundColor: Colors.white,
              side: const BorderSide(color: Color(0xFFE8CBA0)),
            );
          }),
        ),
      ),
    );
  }
}
