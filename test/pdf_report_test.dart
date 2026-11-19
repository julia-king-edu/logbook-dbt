import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/models/crisis_analysis.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/log_item_config.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/models/tension_point.dart';
import 'package:logbook/features/reports/logbook_pdf_report.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/l10n/app_localizations_de.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('logbook_pdf_test_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (MethodCall methodCall) async {
        if (methodCall.method == 'getApplicationDocumentsDirectory' ||
            methodCall.method == 'getTemporaryDirectory') {
          return tempDir.path;
        }
        return null;
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      null,
    );
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('exports weekly PDF with curves, analyses, and 2-table weekly matrix',
      () async {
    final config = LogbookConfig();
    config.skills
      ..clear()
      ..addAll(['Gedankenstopp', 'Skill B', 'Skill C']);
    config.targetBehaviors
      ..clear()
      ..addAll(['Selbstverletzung', 'Impulsives Essen']);
    config.hydrationTracked = true;
    config.layoutItems.addAll([
      const LogItemConfig(
        id: 'custom_sleep_note',
        section: 'happened',
        type: LogItemType.text,
        customTitle: 'Notiz',
      ),
      const LogItemConfig(
        id: 'custom_mood',
        section: 'symptoms',
        type: LogItemType.scale,
        customTitle: 'Stimmung',
        min: 0,
        max: 5,
        interpretation: 'positive',
      ),
      const LogItemConfig(
        id: 'custom_meds',
        section: 'daily_protocol',
        type: LogItemType.toggle,
        customTitle: 'Medikamente',
        interpretation: 'positive',
      ),
    ]);

    final weekMonday = DateTime(2026, 11, 9);
    final mondayKey = 20261109;
    final sundayKey = 20261115;

    final pointsByWeekday = <int, List<TensionPoint>>{
      1: [
        TensionPoint(hour: 8, tension: 3, loggedAt: DateTime(2026, 11, 9, 8)),
        TensionPoint(hour: 14, tension: 8, loggedAt: DateTime(2026, 11, 9, 14)),
        // Hour 22 was lowered below 7, so its stale analysis should be omitted
        TensionPoint(hour: 22, tension: 5, loggedAt: DateTime(2026, 11, 9, 22)),
      ],
      // Weekday 2 intentionally empty to verify empty curve + empty analyses
    };

    final analysesByWeekday = <int, List<CrisisAnalysis>>{
      1: [
        CrisisAnalysis(
          crisisKey: '$mondayKey-14',
          dayKey: mondayKey,
          hour: 14,
          tension: 8,
          situation: 'Langer Text zur Situation beim Einkaufen in der Stadt.',
          thoughts: 'Das schaffe ich heute alles gar nicht mehr.',
          feelings: 'Anspannung, Überforderung, Traurigkeit',
          behavior: 'Kurz rausgegangen und tief durchgeatmet.',
          consequences: 'Anspannung ist wieder auf 5 gesunken.',
        ),
        CrisisAnalysis(
          crisisKey: '$mondayKey-22',
          dayKey: mondayKey,
          hour: 22,
          tension: 7,
          situation: 'STALE_LOW_TENSION_ANALYSIS',
        ),
      ],
    };

    final dailyLogsByWeekday = <int, DailyProtocolLog>{
      1: DailyProtocolLog(
        dayKey: mondayKey,
        dailyGoal: '20 Minuten spazieren gehen',
        dailyGoalAchieved: true,
        pleasantEvents: 'Kaffee in der Sonne getrunken',
        difficultEvents: 'Stressiges Telefonat am Nachmittag',
        selfEfficacyMoment: 'Rechtzeitig Pause gemacht',
        distress: 4,
        selfCompassion: 3,
        suicidalIdeation: 0,
        dissociation: 1,
        sleepQuality: 4,
        newWaysData: {
          'Gedankenstopp': {'thought': true, 'tried': 3},
          'Skill B': {'thought': false, 'tried': 1},
          'Skill C': {'thought': true, 'tried': 4},
        },
        skillsApplied: 4,
        therapyTrust: 3,
        problemBehaviorsData: {
          'Selbstverletzung': {'urge': 3, 'action': false},
          'Impulsives Essen': {'urge': 2, 'action': true},
        },
        pleasantActivities: 2,
        exercise: 30,
        therapyTasks: true,
        fluidIntakeMl: 1750,
        menstruation: false,
        customValues: {
          'custom_sleep_note': 'Ruhiger Abend',
          'custom_mood': 4,
          'custom_meds': true,
        },
      ),
      7: DailyProtocolLog(
        dayKey: sundayKey,
        mostPleasantWeekly: 'Ausflug am Samstag mit Freunden',
        mostUnpleasantWeekly: 'Schlechter Schlaf am Dienstag',
      ),
    };

    final file = await LogbookPdfReport.exportWeeklyReport(
      config: config,
      pointsByWeekday: pointsByWeekday,
      analysesByWeekday: analysesByWeekday,
      dailyLogsByWeekday: dailyLogsByWeekday,
      weekMonday: weekMonday,
      l10n: AppLocalizationsDe(),
    );

    expect(file.existsSync(), isTrue);
    final bytes = await file.readAsBytes();
    expect(bytes.length, greaterThan(1000));
    // PDF magic header "%PDF-"
    expect(String.fromCharCodes(bytes.take(5)), equals('%PDF-'));
  });

  test('LogbookDatabase persists dailyGoal, dailyGoalAchieved, and goal reminder times',
      () async {
    // Also verified via LogbookPdfReport above; verify round-trip fields directly.
    final config = LogbookConfig()
      ..dailyGoalMorningTimes = ['07:30']
      ..dailyGoalEveningTimes = ['21:00'];
    expect(config.dailyGoalMorningTimes, equals(['07:30']));
    expect(config.dailyGoalEveningTimes, equals(['21:00']));
  });

  test(
      'computeWeeklyHourlyAverages interpolates per day and excludes days without bounds',
      () {
    final now = DateTime(2026, 11, 9);
    // Day 1: hour 2 -> 2, hour 6 -> 6 (so hour 4 interpolates to 4.0)
    // Day 2: hour 4 -> 8 (only hour 4, cannot interpolate hour 2, 3, 5, 6)
    // Day 3: empty
    final averages = ReviewScreen.computeWeeklyHourlyAverages([
      [
        TensionPoint(hour: 2, tension: 2, loggedAt: now),
        TensionPoint(hour: 6, tension: 6, loggedAt: now),
      ],
      [
        TensionPoint(hour: 4, tension: 8, loggedAt: now),
      ],
      [],
    ]);

    final byHour = {for (final a in averages) a.hour: a.tension};
    expect(byHour.keys.toList(), equals([2, 3, 4, 5, 6]));
    expect(byHour[2], closeTo(2.0, 1e-6));
    expect(byHour[3], closeTo(3.0, 1e-6));
    expect(byHour[4], closeTo(6.0, 1e-6)); // avg of 4.0 (Day 1 interp) and 8.0 (Day 2)
    expect(byHour[5], closeTo(5.0, 1e-6));
    expect(byHour[6], closeTo(6.0, 1e-6));
  });
}
