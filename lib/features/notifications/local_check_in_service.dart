import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Manages local daily check-in reminder notifications across Android, iOS,
/// and macOS using the device's local timezone.
class LocalCheckInService {
  LocalCheckInService._();

  static final instance = LocalCheckInService._();
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _tzInitialized = false;
  bool _initialized = false;

  void _ensureTimeZoneInitialized() {
    if (_tzInitialized) return;
    try {
      tz.initializeTimeZones();
      final now = DateTime.now();
      final targetOffset = now.timeZoneOffset;
      final tzName = now.timeZoneName;

      tz.Location? fallbackMatch;
      tz.Location? exactAbbrevMatch;
      for (final loc in tz.timeZoneDatabase.locations.values) {
        final current = loc.currentTimeZone;
        if (current.offset == targetOffset) {
          fallbackMatch ??= loc;
          if (current.abbreviation == tzName) {
            exactAbbrevMatch = loc;
            break;
          }
        }
      }
      final chosen = exactAbbrevMatch ?? fallbackMatch;
      if (chosen != null) {
        tz.setLocalLocation(chosen);
      }
      _tzInitialized = true;
    } catch (_) {}
  }

  Future<void> initialize() async {
    _ensureTimeZoneInitialized();
    if (!_initialized) {
      const settings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
        linux: LinuxInitializationSettings(defaultActionName: 'Open Logbook'),
      );
      await _plugin.initialize(settings: settings);
      _initialized = true;
    }
    if (Platform.isAndroid) {
      final androidImpl = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await androidImpl?.requestNotificationsPermission();
    }
  }

  Future<bool> scheduleDailyCheckIns(List<String> timeStrings) async {
    if (Platform.isLinux) return false;
    await initialize();

    AndroidScheduleMode scheduleMode = AndroidScheduleMode.inexactAllowWhileIdle;
    if (Platform.isAndroid) {
      final androidImpl = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final canExact = await androidImpl?.canScheduleExactNotifications();
      if (canExact == true) {
        scheduleMode = AndroidScheduleMode.exactAllowWhileIdle;
      }
    }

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
      _ensureTimeZoneInitialized();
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
        if (!scheduledDate.isAfter(now)) {
          scheduledDate = scheduledDate.add(const Duration(days: 1));
        }
        await _plugin.zonedSchedule(
          id: 1001 + i,
          title: 'A small check-in',
          body: 'Logbook is ready when you are. A few taps are enough.',
          scheduledDate: scheduledDate,
          notificationDetails: details,
          androidScheduleMode: scheduleMode,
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
          androidScheduleMode: scheduleMode,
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
