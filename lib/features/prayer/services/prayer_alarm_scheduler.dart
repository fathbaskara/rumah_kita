import 'dart:ui';

import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../../core/profile/device_profile.dart';
import '../../../database/app_database.dart';
import '../domain/offline_prayer_calculator.dart';

const int kDailyRolloverAlarmId = 7001;
const int kRollingDays = 7;

const MethodChannel _nativeAlarmChannel = MethodChannel(
  'id.rumahkita/native_alarm',
);

final FlutterLocalNotificationsPlugin _plugin =
    FlutterLocalNotificationsPlugin();

/// Background entry point (runs in its own isolate, no UI, no internet):
/// recomputes prayer times and re-registers the rolling 7-day alarm window.
@pragma('vm:entry-point')
Future<void> prayerDailyRolloverCallback() async {
  DartPluginRegistrant.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  final db = AppDatabase();
  try {
    await PrayerAlarmScheduler.rescheduleAll(
      db: db,
      prefs: prefs,
      allowNotificationFallback: false,
    );
  } finally {
    await db.close();
  }
}

class PrayerAlarmScheduler {
  static Future<void> _ensureInit() async {
    tzdata.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
  }

  static Future<void> requestPermissions() async {
    await _ensureInit();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.requestNotificationsPermission();
    await android?.requestExactAlarmsPermission();
  }

  static Future<bool> canUseFullScreenIntent() async {
    if (defaultTargetPlatform != TargetPlatform.android) return true;
    try {
      final res = await _nativeAlarmChannel.invokeMethod<bool>(
        'canUseFullScreenIntent',
      );
      return res ?? true;
    } catch (_) {
      return true;
    }
  }

  static Future<void> openFullScreenIntentSettings() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _nativeAlarmChannel.invokeMethod('openFullScreenIntentSettings');
    } catch (_) {}
  }

  static Future<bool> canDrawOverlays() async {
    if (defaultTargetPlatform != TargetPlatform.android) return true;
    try {
      final res = await _nativeAlarmChannel.invokeMethod<bool>(
        'canDrawOverlays',
      );
      return res ?? true;
    } catch (_) {
      return true;
    }
  }

  static Future<void> openOverlaySettings() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _nativeAlarmChannel.invokeMethod('openOverlaySettings');
    } catch (_) {}
  }

  /// Registers the once-per-day background rollover (00:05 local) so alarms
  /// follow each day's new prayer times automatically, even if app is closed.
  static Future<void> registerDailyRollover() async {
    final now = DateTime.now();
    var start = DateTime(now.year, now.month, now.day, 0, 5);
    if (!start.isAfter(now)) start = start.add(const Duration(days: 1));
    await AndroidAlarmManager.periodic(
      const Duration(days: 1),
      kDailyRolloverAlarmId,
      prayerDailyRolloverCallback,
      startAt: start,
      exact: true,
      wakeup: true,
      allowWhileIdle: true,
      rescheduleOnReboot: true,
    );
  }

  static Future<List<PrayerAlarmConfig>> _loadConfigs(AppDatabase db) =>
      db.select(db.prayerAlarmConfigs).get();

  static Future<void> rescheduleAll({
    required AppDatabase db,
    required SharedPreferences prefs,
    bool allowNotificationFallback = true,
  }) async {
    await _ensureInit();
    final profile = DeviceProfileStore(prefs).load();
    final configs = {for (final c in await _loadConfigs(db)) c.prayerKey: c};

    await _plugin.cancelAll();

    final now = DateTime.now();
    var idCounter = 100;
    final nativeItems = <Map<String, Object>>[];

    for (var d = 0; d < kRollingDays; d++) {
      final day = DateTime(now.year, now.month, now.day + d);
      final slots = OfflinePrayerCalculator.timesFor(
        lat: profile.latitude,
        lng: profile.longitude,
        date: day,
        method: profile.prayerMethod,
        ihtiyathMinutes: profile.ihtiyathMinutes,
      );
      for (final slot in slots) {
        final cfg = configs[slot.key];
        if (cfg == null || !cfg.isEnabled) continue;
        final fireAt = OfflinePrayerCalculator.alarmTime(
          slot.time,
          cfg.offsetMinutes,
        );
        if (!fireAt.isAfter(now)) continue;

        final when = cfg.offsetMinutes == 0
            ? 'Waktu Adzan ${slot.label} telah tiba'
            : '${cfg.offsetMinutes.abs()} menit ${cfg.offsetMinutes < 0 ? 'menuju' : 'setelah'} Adzan ${slot.label}';
        final hh = slot.time.hour.toString().padLeft(2, '0');
        final mm = slot.time.minute.toString().padLeft(2, '0');
        final alarmId = idCounter++;

        nativeItems.add({
          'id': alarmId,
          'triggerAtMs': fireAt.millisecondsSinceEpoch,
          'title': 'Sholat ${slot.label}',
          'body': '$when • Adzan $hh:$mm',
          'sound': cfg.soundEnabled,
          'vibrate': cfg.vibrate,
        });
      }
    }

    var scheduledNatively = false;
    if (defaultTargetPlatform == TargetPlatform.android) {
      try {
        await _nativeAlarmChannel.invokeMethod('scheduleAlarms', nativeItems);
        scheduledNatively = true;
      } catch (e) {
        debugPrint('Native alarm channel fallback: $e');
      }
    }

    if (!scheduledNatively && allowNotificationFallback) {
      for (final item in nativeItems) {
        final fireAt = DateTime.fromMillisecondsSinceEpoch(
          item['triggerAtMs'] as int,
        );
        await _plugin.zonedSchedule(
          id: item['id'] as int,
          title: item['title'] as String,
          body: item['body'] as String,
          scheduledDate: tz.TZDateTime.from(fireAt, tz.UTC),
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              'prayer_alarm_v1',
              'Alarm Sholat',
              channelDescription: 'Pengingat sebelum Adzan (offline)',
              importance: Importance.max,
              priority: Priority.max,
              category: AndroidNotificationCategory.alarm,
              fullScreenIntent: true,
              playSound: item['sound'] as bool,
              enableVibration: item['vibrate'] as bool,
              audioAttributesUsage: AudioAttributesUsage.alarm,
            ),
          ),
          androidScheduleMode: AndroidScheduleMode.alarmClock,
        );
      }
    }

    debugPrint('Prayer alarms rescheduled: ${nativeItems.length} entries');
  }

  static Future<void> testNativeAlarmIn5Seconds() async {
    await requestPermissions();
    if (defaultTargetPlatform == TargetPlatform.android) {
      try {
        await _nativeAlarmChannel.invokeMethod('testNativeAlarmIn5Seconds');
        return;
      } catch (_) {}
    }
    await _plugin.show(
      id: 99,
      title: 'Tes Alarm Sholat',
      body: 'Alarm berfungsi (offline).',
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'prayer_alarm_v1',
          'Alarm Sholat',
          importance: Importance.max,
          priority: Priority.max,
          category: AndroidNotificationCategory.alarm,
        ),
      ),
    );
  }
}
