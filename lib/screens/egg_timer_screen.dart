import 'package:flutter/material.dart';

import '../controllers/egg_timer_controller.dart';
import '../l10n/app_localizations.dart';
import '../models/egg_mode.dart';
import '../widgets/egg_painter.dart';
import '../widgets/language_picker_button.dart';
import '../widgets/mode_selector.dart';

class EggTimerScreen extends StatefulWidget {
  final Locale? currentLocale;
  final ValueChanged<Locale?> onLocaleChanged;

  const EggTimerScreen({
    super.key,
    required this.currentLocale,
    required this.onLocaleChanged,
  });

  @override
  State<EggTimerScreen> createState() => _EggTimerScreenState();
}

class _EggTimerScreenState extends State<EggTimerScreen>
    with SingleTickerProviderStateMixin {
  late final EggTimerController _controller;
  late final AnimationController _steamController;

  @override
  void initState() {
    super.initState();
    _controller = EggTimerController();
    _steamController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    _steamController.dispose();
    super.dispose();
  }

  void _toggleStartStop() {
    if (_controller.running) {
      _controller.pause();
      return;
    }

    if (_controller.finished) {
      _controller.stopAlarm();
      return;
    }

    final l10n = AppLocalizations.of(context);
    _controller.start(
      notificationTitle: l10n.notificationTitle,
      notificationBody: l10n.notificationBody(
        eggDonenessLabel(l10n, _controller.selectedEggMode.doneness),
      ),
      stopButtonLabel: l10n.buttonStop,
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  String _stageLabel(AppLocalizations l10n) {
    final s = _controller.elapsed.inSeconds;
    if (_controller.finished) return l10n.stageDone;
    if (s < 30) return l10n.stageRaw;
    if (s < 150) return l10n.stageWhiteSetting;
    if (s < 270) return l10n.modeSoft;
    if (s < 420) return l10n.modeJammy;
    return l10n.modeHard;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final remaining = _controller.target - _controller.elapsed;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(color: Color(0xFF6B4423)),
            actions: [
              LanguagePickerButton(
                currentLocale: widget.currentLocale,
                onChanged: widget.onLocaleChanged,
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Text(
                    l10n.appTitle,
                    style:
                        Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF6B4423),
                            ),
                  ),
                  const SizedBox(height: 12),
                  ModeSelector(
                    selectedIndex: _controller.selectedMode,
                    enabled: !_controller.running,
                    onSelected: _controller.selectMode,
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Center(
                      child: AnimatedBuilder(
                        animation: _steamController,
                        builder: (context, _) {
                          return CustomPaint(
                            size: const Size(240, 320),
                            painter: EggPainter(
                              whiteProgress:
                                  (_controller.elapsed.inMilliseconds /
                                          (whiteSetSeconds * 1000))
                                      .clamp(0.0, 1.0),
                              yolkProgress: (_controller.elapsed.inMilliseconds /
                                      (fullDoneSeconds * 1000))
                                  .clamp(0.0, 1.0),
                              ringProgress: _controller.progress,
                              steamPhase: _steamController.value,
                              showSteam: _controller.running,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _stageLabel(l10n),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: const Color(0xFF8A5A2E),
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _formatDuration(remaining),
                    style: const TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      fontFeatures: [FontFeature.tabularFigures()],
                      color: Color(0xFF3E2A1A),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_controller.elapsed > Duration.zero &&
                          !_controller.finished)
                        Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: OutlinedButton.icon(
                            onPressed: _controller.reset,
                            icon: const Icon(Icons.refresh),
                            label: Text(l10n.buttonReset),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 16),
                            ),
                          ),
                        ),
                      ElevatedButton.icon(
                        onPressed: _toggleStartStop,
                        icon: Icon(_controller.finished
                            ? Icons.alarm_off
                            : (_controller.running
                                ? Icons.pause
                                : Icons.play_arrow)),
                        label: Text(_controller.running
                            ? l10n.buttonPause
                            : (_controller.finished
                                ? l10n.buttonStop
                                : (_controller.elapsed > Duration.zero
                                    ? l10n.buttonResume
                                    : l10n.buttonStart))),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _controller.finished
                              ? const Color(0xFFD9534F)
                              : const Color(0xFFE8A33D),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 16),
                          textStyle: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
