import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/models/tension_point.dart';
import 'package:logbook/features/tension_curve/tension_curve_screen.dart';

void main() {
  late LogbookDatabase database;

  setUp(() {
    database = LogbookDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  test('LogbookDatabase persists curveIntervalMinutes (30, 60, 120)', () async {
    for (final interval in [30, 120, 60]) {
      final config = LogbookConfig()..curveIntervalMinutes = interval;
      await database.saveConfig(config);
      final loaded = await database.loadConfig();
      expect(loaded.curveIntervalMinutes, interval);
    }
  });

  test('Saves and deletes :30 tension points independently from :00 points',
      () async {
    const dayKey = 20261226;
    const dayStartHour = 4;
    final p00 = TensionPoint(
      hour: 10,
      tension: 5,
      loggedAt: DateTime(2026, 12, 26, 14, 0),
      occurredAt: DateTime(2026, 12, 26, 14, 0),
    );
    final p30 = TensionPoint(
      hour: 10,
      tension: 8,
      loggedAt: DateTime(2026, 12, 26, 14, 30),
      occurredAt: DateTime(2026, 12, 26, 14, 30),
    );

    await database.saveTensionPoint(dayKey, p00, dayStartHour: dayStartHour);
    await database.saveTensionPoint(dayKey, p30, dayStartHour: dayStartHour);

    var points = await database.loadTensionPoints(
      dayKey,
      dayStartHour: dayStartHour,
    );
    expect(points.length, 2);
    expect(points[0].cycleMinute(dayStartHour), 600);
    expect(points[1].cycleMinute(dayStartHour), 630);
    expect(points[1].cycleHourPosition(dayStartHour), 10.5);

    await database.deleteTensionPoint(
      dayKey,
      10,
      dayStartHour: dayStartHour,
      minute: 30,
    );
    points = await database.loadTensionPoints(
      dayKey,
      dayStartHour: dayStartHour,
    );
    expect(points.length, 1);
    expect(points.first.tension, 5);
    expect(points.first.cycleMinute(dayStartHour), 600);
  });

  test('floorCycleMinuteForTime always rounds down to the most recent slot',
      () {
    expect(
      floorCycleMinuteForTime(
        DateTime(2026, 12, 28, 18, 55),
        dayStartHour: 4,
        intervalMinutes: 60,
      ),
      14 * 60,
    );
    expect(
      floorCycleMinuteForTime(
        DateTime(2026, 12, 28, 18, 55),
        dayStartHour: 4,
        intervalMinutes: 30,
      ),
      14 * 60 + 30,
    );
    expect(
      floorCycleMinuteForTime(
        DateTime(2026, 12, 28, 18, 29),
        dayStartHour: 4,
        intervalMinutes: 30,
      ),
      14 * 60,
    );
    expect(
      floorCycleMinuteForTime(
        DateTime(2026, 12, 28, 19, 55),
        dayStartHour: 4,
        intervalMinutes: 120,
      ),
      14 * 60,
    );
    expect(
      floorCycleMinuteForTime(
        DateTime(2026, 12, 28, 3, 59),
        dayStartHour: 4,
        intervalMinutes: 60,
      ),
      23 * 60,
    );
    expect(
      floorCycleMinuteForTime(
        DateTime(2026, 12, 28, 4, 0),
        dayStartHour: 4,
        intervalMinutes: 60,
      ),
      0,
    );
  });
}
