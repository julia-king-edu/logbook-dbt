import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class LocalCheckInService {
  LocalCheckInService._();

  static final instance = LocalCheckInService._();
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _tzInitialized = false;

  Future<void> initialize() async {
    if (!_tzInitialized) {
      try {
        tz.initializeTimeZones();
        _tzInitialized = true;
      } catch (_) {}
    }
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
      linux: LinuxInitializationSettings(defaultActionName: 'Open Logbook'),
    );
    await _plugin.initialize(settings: settings);
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  Future<bool> scheduleDailyCheckIns(List<String> timeStrings) async {
    if (Platform.isLinux) return false;
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'logbook_check_ins',
        'Logbook check-ins',
        channelDescription: 'Gentle reminders to make a short daily log.',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
      iOS: DarwinNotificationDetails(),
      linux: LinuxNotificationDetails(),
    );

    await cancelAllDailyCheckIns();

    if (timeStrings.isEmpty) {
      return true;
    }

    try {
      if (!_tzInitialized) {
        tz.initializeTimeZones();
        _tzInitialized = true;
      }
      for (int i = 0; i < timeStrings.length; i++) {
        final parts = timeStrings[i].split(':');
        final hour = parts.isNotEmpty ? (int.tryParse(parts[0]) ?? 20) : 20;
        final minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

        final now = tz.TZDateTime.now(tz.local);
        var scheduledDate = tz.TZDateTime(
          tz.local,
          now.year,
          now.month,
          now.day,
          hour,
          minute,
        );
        if (scheduledDate.isBefore(now)) {
          scheduledDate = scheduledDate.add(const Duration(days: 1));
        }
        await _plugin.zonedSchedule(
          id: 1001 + i,
          title: 'A small check-in',
          body: 'Logbook is ready when you are. A few taps are enough.',
          scheduledDate: scheduledDate,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }
    } catch (_) {
      for (int i = 0; i < timeStrings.length; i++) {
        await _plugin.periodicallyShow(
          id: 1001 + i,
          title: 'A small check-in',
          body: 'Logbook is ready when you are. A few taps are enough.',
          repeatInterval: RepeatInterval.daily,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    }
    return true;
  }

  Future<bool> scheduleDailyCheckIn({int hour = 20, int minute = 0}) async {
    final timeStr =
        '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
    return scheduleDailyCheckIns([timeStr]);
  }

  Future<void> cancelAllDailyCheckIns() async {
    for (int i = 0; i < 50; i++) {
      await _plugin.cancel(id: 1001 + i);
    }
  }

  Future<void> cancelDailyCheckIn() => cancelAllDailyCheckIns();
}
