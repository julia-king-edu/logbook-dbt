import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalCheckInService {
  LocalCheckInService._();

  static final instance = LocalCheckInService._();
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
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

  Future<bool> scheduleDailyCheckIn() async {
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
    await _plugin.periodicallyShow(
      id: 1001,
      title: 'A small check-in',
      body: 'Logbook is ready when you are. A few taps are enough.',
      repeatInterval: RepeatInterval.daily,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
    return true;
  }

  Future<void> cancelDailyCheckIn() => _plugin.cancel(id: 1001);
}
