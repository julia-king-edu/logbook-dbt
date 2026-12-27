import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

import '../../core/database/logbook_database.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../core/utils/date_key.dart';

/// Bridges the Android home-screen quick tension widget (`0–10`) with the
/// encrypted SQLCipher database.
class TensionWidgetService {
  TensionWidgetService._();

  static const MethodChannel _channel = MethodChannel('com.jk.logbook/widget');

  static Future<void> syncAndDrain({
    required LogbookConfig config,
    required LogbookDatabase database,
  }) async {
    if (!Platform.isAndroid) return;
    try {
      final rawPending =
          await _channel.invokeMethod<String>('drainPendingPoints');
      if (rawPending != null && rawPending.isNotEmpty && rawPending != '[]') {
        final decoded = jsonDecode(rawPending);
        if (decoded is List) {
          for (final item in decoded) {
            if (item is! Map) continue;
            final occurredAtMillis = (item['occurredAtMillis'] as num?)?.toInt();
            final level = (item['level'] as num?)?.toInt();
            final loggedAtMillis =
                (item['loggedAtMillis'] as num?)?.toInt() ??
                    DateTime.now().millisecondsSinceEpoch;
            if (occurredAtMillis == null || level == null) continue;
            final occurredAt =
                DateTime.fromMillisecondsSinceEpoch(occurredAtMillis);
            final dayStartHour = config.cycle.startHour;
            final cycleDate =
                cycleDateFor(occurredAt, dayStartHour: dayStartHour);
            final dk = dayKeyFromDate(cycleDate);
            final slotHour = (occurredAt.hour - dayStartHour + 24) % 24;
            if (level == 0) {
              await database.deleteTensionPoint(
                dk,
                slotHour,
                dayStartHour: dayStartHour,
                minute: occurredAt.minute,
              );
            } else if (level >= 1 && level <= 10) {
              await database.saveTensionPoint(
                dk,
                TensionPoint(
                  hour: slotHour,
                  tension: level,
                  loggedAt:
                      DateTime.fromMillisecondsSinceEpoch(loggedAtMillis),
                  occurredAt: occurredAt,
                ),
                dayStartHour: dayStartHour,
              );
            }
          }
        }
      }

      final interval = config.curveIntervalMinutes;
      final now = DateTime.now();
      final totalMins = now.hour * 60 + now.minute;
      final flooredMins = (totalMins ~/ interval) * interval;
      final activeSlot = DateTime(
        now.year,
        now.month,
        now.day,
        flooredMins ~/ 60,
        flooredMins % 60,
      );
      final dayStartHour = config.cycle.startHour;
      final cycleDk = dayKeyFromDate(
        cycleDateFor(activeSlot, dayStartHour: dayStartHour),
      );
      final todayPoints = await database.loadTensionPoints(
        cycleDk,
        dayStartHour: dayStartHour,
      );
      final currentPoint = todayPoints
          .where(
            (p) =>
                p.occurredAt?.millisecondsSinceEpoch ==
                activeSlot.millisecondsSinceEpoch,
          )
          .firstOrNull;

      await _channel.invokeMethod<void>('syncConfig', {
        'intervalMinutes': interval,
        'dayStartHour': dayStartHour,
        'currentSlotMillis': activeSlot.millisecondsSinceEpoch,
        'currentLevel': currentPoint?.tension ?? -1,
      });
    } catch (_) {}
  }
}
