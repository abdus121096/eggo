import 'dart:async';
import 'package:alarm/alarm.dart';
import 'package:alarm/utils/alarm_set.dart';
import 'package:flutter/widgets.dart';
import '../alarm_service.dart';
import '../models/egg_mode.dart';

class EggTimerController extends ChangeNotifier with WidgetsBindingObserver {
  EggTimerController() {
    WidgetsBinding.instance.addObserver(this);
    _ringingSub = Alarm.ringing.listen(_onRingingChanged);
  }

  int _selectedMode = 1;

  Duration _pausedElapsed = Duration.zero;
  DateTime? _runStartTime;

  Timer? _uiTicker;
  bool _running = false;
  bool _finished = false;

  late final StreamSubscription<AlarmSet> _ringingSub;

  int get selectedMode => _selectedMode;
  bool get running => _running;
  bool get finished => _finished;

  EggMode get selectedEggMode => eggModes[_selectedMode];
  Duration get target => selectedEggMode.duration;

  Duration get elapsed {
    final live = _running
        ? _pausedElapsed + DateTime.now().difference(_runStartTime!)
        : _pausedElapsed;
    return live > target ? target : live;
  }

  double get progress {
    final total = target.inMilliseconds;
    if (total == 0) return 0;
    return (elapsed.inMilliseconds / total).clamp(0.0, 1.0);
  }

  void selectMode(int index) {
    if (_running) return;
    _selectedMode = index;
    _pausedElapsed = Duration.zero;
    _finished = false;
    notifyListeners();
  }

  void start({
    required String notificationTitle,
    required String notificationBody,
    required String stopButtonLabel,
  }) {
    _runStartTime = DateTime.now();
    _running = true;
    notifyListeners();

    AlarmService.schedule(
      remaining: target - _pausedElapsed,
      notificationTitle: notificationTitle,
      notificationBody: notificationBody,
      stopButtonLabel: stopButtonLabel,
    );

    _uiTicker = Timer.periodic(const Duration(milliseconds: 200), (_) {
      _checkForCompletion();
    });
  }

  void pause() {
    _uiTicker?.cancel();
    _pausedElapsed = elapsed;
    _runStartTime = null;
    _running = false;
    notifyListeners();
    AlarmService.cancel();
  }

  void stopAlarm() {
    AlarmService.cancel();
    _finished = false;
    _pausedElapsed = Duration.zero;
    _runStartTime = null;
    notifyListeners();
  }

  void reset() {
    _uiTicker?.cancel();
    _running = false;
    _finished = false;
    _pausedElapsed = Duration.zero;
    _runStartTime = null;
    notifyListeners();
    AlarmService.cancel();
  }

  void _checkForCompletion() {
    if (elapsed >= target) {
      _uiTicker?.cancel();
      _pausedElapsed = target;
      _runStartTime = null;
      _running = false;
      _finished = true;
    }
    notifyListeners();
  }

  void _onRingingChanged(AlarmSet alarmSet) {
    final isRinging = alarmSet.containsId(AlarmService.eggAlarmId);
    if (isRinging && !_finished) {
      _uiTicker?.cancel();
      _pausedElapsed = target;
      _runStartTime = null;
      _running = false;
      _finished = true;
      notifyListeners();
    } else if (!isRinging && _finished) {
      _finished = false;
      _pausedElapsed = Duration.zero;
      _runStartTime = null;
      notifyListeners();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_running) {
      _checkForCompletion();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _uiTicker?.cancel();
    _ringingSub.cancel();
    super.dispose();
  }
}
