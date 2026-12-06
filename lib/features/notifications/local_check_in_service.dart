import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../l10n/app_localizations.dart';
import '../../l10n/app_localizations_en.dart';

/// Manages local daily check-in reminder notifications across Android, iOS,
/// and macOS using the device's local timezone.
class LocalCheckInService {
  LocalCheckInService._();

  static final instance = LocalCheckInService._();
  static const _tzChannel = MethodChannel('com.jk.logbook/timezone');
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final ValueNotifier<String?> pendingTabPayload = ValueNotifier<String?>(null);
  bool _tzInitialized = false;
  bool _initialized = false;
  Future<void>? _initFuture;

  bool get _isUnsupportedOrTestEnvironment =>
      Platform.isLinux || Platform.environment.containsKey('FLUTTER_TEST');

  Future<void> _ensureTimeZoneInitialized() async {
    if (_tzInitialized) return;
    try {
      tz.initializeTimeZones();
      String? nativeTzId;
      try {
        nativeTzId = await _tzChannel.invokeMethod<String>('getLocalTimeZone');
      } catch (_) {}

      if (nativeTzId != null &&
          nativeTzId.isNotEmpty &&
          tz.timeZoneDatabase.locations.containsKey(nativeTzId)) {
        tz.setLocalLocation(tz.getLocation(nativeTzId));
        _tzInitialized = true;
        return;
      }

      // Fallback when platform timezone channel is unavailable (e.g. desktop).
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
    await _ensureTimeZoneInitialized();
    if (_isUnsupportedOrTestEnvironment) {
      _initialized = true;
      return;
    }
    if (_initialized) return;
    _initFuture ??= _doInitialize();
    try {
      await _initFuture;
    } catch (e) {
      _initFuture = null;
      rethrow;
    }
  }

  Future<void> _doInitialize() async {
    Future<void> initWithAndroidIcon(String androidIcon) async {
      final settings = InitializationSettings(
        android: AndroidInitializationSettings(androidIcon),
        iOS: const DarwinInitializationSettings(),
        linux: const LinuxInitializationSettings(
          defaultActionName: 'Open Logbook',
        ),
      );
      await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: (response) {
          final payload = response.payload;
          if (payload != null && payload.isNotEmpty) {
            pendingTabPayload.value = payload;
          }
        },
      );
    }

    try {
      await initWithAndroidIcon('ic_notification');
    } catch (_) {
      await initWithAndroidIcon('@mipmap/ic_launcher');
    }
    try {
      final launchDetails = await _plugin.getNotificationAppLaunchDetails();
      if (launchDetails?.didNotificationLaunchApp == true) {
        final payload = launchDetails?.notificationResponse?.payload;
        if (payload != null && payload.isNotEmpty) {
          pendingTabPayload.value = payload;
        }
      }
    } catch (_) {}
    if (Platform.isAndroid) {
      try {
        final androidImpl = _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
        await androidImpl?.requestNotificationsPermission();
      } catch (_) {}
    }
    _initialized = true;
  }

  Future<AndroidScheduleMode> _resolveAndroidScheduleMode() async {
    AndroidScheduleMode scheduleMode = AndroidScheduleMode.inexactAllowWhileIdle;
    if (Platform.isAndroid) {
      try {
        final androidImpl = _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
        final canExact = await androidImpl?.canScheduleExactNotifications();
        if (canExact == true) {
          scheduleMode = AndroidScheduleMode.exactAllowWhileIdle;
        }
      } catch (_) {}
    }
    return scheduleMode;
  }

  Future<void> _cancelGroup(int baseId) async {
    try {
      final pending = await _plugin.pendingNotificationRequests();
      for (final req in pending) {
        if (req.id >= baseId && req.id < baseId + 50) {
          await _plugin.cancel(id: req.id);
        }
      }
    } catch (_) {
      for (int i = 0; i < 10; i++) {
        await _plugin.cancel(id: baseId + i);
      }
    }
  }

  Future<void> _scheduleReminderGroup({
    required List<String> timeStrings,
    required int baseId,
    required String title,
    required String body,
    required String payload,
    required NotificationDetails details,
    required AndroidScheduleMode scheduleMode,
  }) async {
    await _cancelGroup(baseId);
    if (timeStrings.isEmpty) return;

    Future<void> scheduleZoned(AndroidScheduleMode mode) async {
      await _ensureTimeZoneInitialized();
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
          id: baseId + i,
          title: title,
          body: body,
          scheduledDate: scheduledDate,
          notificationDetails: details,
          androidScheduleMode: mode,
          matchDateTimeComponents: DateTimeComponents.time,
          payload: payload,
        );
      }
    }

    try {
      await scheduleZoned(scheduleMode);
    } catch (_) {
      if (scheduleMode != AndroidScheduleMode.inexactAllowWhileIdle) {
        try {
          await scheduleZoned(AndroidScheduleMode.inexactAllowWhileIdle);
          return;
        } catch (_) {}
      }
      for (int i = 0; i < timeStrings.length; i++) {
        await _plugin.periodicallyShow(
          id: baseId + i,
          title: title,
          body: body,
          repeatInterval: RepeatInterval.daily,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          payload: payload,
        );
      }
    }
  }

  Future<bool> scheduleDailyCheckIns(
    List<String> timeStrings, {
    AppLocalizations? l10n,
  }) async {
    if (_isUnsupportedOrTestEnvironment) return false;
    final loc = l10n ?? AppLocalizationsEn();
    await initialize();
    final scheduleMode = await _resolveAndroidScheduleMode();
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        'logbook_check_ins',
        loc.notificationLogChannelName,
        channelDescription: loc.notificationLogChannelDescription,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
      iOS: const DarwinNotificationDetails(),
      linux: const LinuxNotificationDetails(),
    );

    await _scheduleReminderGroup(
      timeStrings: timeStrings,
      baseId: 1001,
      title: loc.notificationLogTitle,
      body: loc.notificationLogBody,
      payload: 'log',
      details: details,
      scheduleMode: scheduleMode,
    );
    return true;
  }

  Future<bool> scheduleCurveReminders(
    List<String> timeStrings, {
    AppLocalizations? l10n,
  }) async {
    if (_isUnsupportedOrTestEnvironment) return false;
    final loc = l10n ?? AppLocalizationsEn();
    await initialize();
    final scheduleMode = await _resolveAndroidScheduleMode();
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        'logbook_tension_curve',
        loc.notificationCurveChannelName,
        channelDescription: loc.notificationCurveChannelDescription,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
      iOS: const DarwinNotificationDetails(),
      linux: const LinuxNotificationDetails(),
    );

    await _scheduleReminderGroup(
      timeStrings: timeStrings,
      baseId: 3001,
      title: loc.notificationCurveTitle,
      body: loc.notificationCurveBody,
      payload: 'curve',
      details: details,
      scheduleMode: scheduleMode,
    );
    return true;
  }

  Future<bool> scheduleDailyGoalReminders({
    required List<String> morningTimes,
    List<String> eveningTimes = const [],
    AppLocalizations? l10n,
  }) async {
    if (_isUnsupportedOrTestEnvironment) return false;
    final loc = l10n ?? AppLocalizationsEn();
    await initialize();
    final scheduleMode = await _resolveAndroidScheduleMode();

    final morningDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        'logbook_daily_goal_morning',
        loc.notificationGoalChannelName,
        channelDescription: loc.notificationGoalChannelDescription,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
      iOS: const DarwinNotificationDetails(),
      linux: const LinuxNotificationDetails(),
    );

    await _scheduleReminderGroup(
      timeStrings: morningTimes,
      baseId: 2001,
      title: loc.notificationGoalTitle,
      body: loc.notificationGoalBody,
      payload: 'goal',
      details: morningDetails,
      scheduleMode: scheduleMode,
    );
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
