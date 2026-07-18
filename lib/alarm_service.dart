import 'package:alarm/alarm.dart';
import 'package:permission_handler/permission_handler.dart';

class AlarmService {
  AlarmService._();

  static const int eggAlarmId = 4200;
  static bool _ready = false;

  static Future<void> init() async {
    try {
      await Alarm.init();
      if (Alarm.android) {
        await Permission.notification.request();
        await Permission.scheduleExactAlarm.request();
      }
      _ready = true;
    } catch (_) {
      _ready = false;
    }
  }

  static Future<void> schedule({
    required Duration remaining,
    required String notificationTitle,
    required String notificationBody,
    required String stopButtonLabel,
  }) async {
    if (!_ready) return;
    try {
      await Alarm.set(
        alarmSettings: AlarmSettings(
          id: eggAlarmId,
          dateTime: DateTime.now().add(remaining),
          assetAudioPath: 'assets/sounds/alarm.wav',
          loopAudio: true,
          vibrate: true,
          warningNotificationOnKill: false,
          androidFullScreenIntent: true,
          volumeSettings: VolumeSettings.fade(
            volume: 0.9,
            fadeDuration: const Duration(seconds: 3),
          ),
          notificationSettings: NotificationSettings(
            title: notificationTitle,
            body: notificationBody,
            stopButton: stopButtonLabel,
          ),
        ),
      );
    } catch (_) {
    }
  }

  static Future<void> cancel() async {
    if (!_ready) return;
    try {
      await Alarm.stop(eggAlarmId);
    } catch (_) {
    }
  }
}
