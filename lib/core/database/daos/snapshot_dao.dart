import 'package:drift/drift.dart';

import '../../models/crisis_analysis.dart';
import '../../models/daily_log.dart';
import '../../models/dissociation_entry.dart';
import '../../models/log_item_config.dart';
import '../../models/logbook_config.dart';
import '../../models/tension_point.dart';
import '../../utils/date_key.dart';
import '../../../features/skills/models/skill_models.dart';
import '../db_json_helpers.dart';
import '../logbook_database.dart';
import 'settings_dao.dart';

part 'snapshot_dao.g.dart';

@DriftAccessor(
  tables: [
    LogbookSettings,
    CrisisAnalyses,
    WeeklyReviews,
    DailyLogs,
    TensionLogs,
    DissociationEntries,
  ],
)
class SnapshotDao extends DatabaseAccessor<LogbookDatabase>
    with _$SnapshotDaoMixin {
  SnapshotDao(super.db);

  Future<Map<String, dynamic>> exportSnapshot() async {
    final config = await db.loadConfig();
    final dailyLogs = await db.loadDailyLogs(weekStartDay: config.weekStartDay);
    final analyses = await db.loadCrisisAnalyses(
      dayStartHour: config.cycle.startHour,
    );
    final tensionLogs = await db.loadAllTensionPoints(
      dayStartHour: config.cycle.startHour,
    );
    final dissociationEntries = await db.loadAllDissociationEntries(
      dayStartHour: config.cycle.startHour,
      activeOnly: false,
    );
    return {
      'version': 2,
      'schemaVersion': db.schemaVersion,
      'config': {
        'dayStartHour': config.cycle.startHour,
        'targetBehaviors': config.targetBehaviors,
        'archivedTargetBehaviors': config.archivedTargetBehaviors,
        'partialActionBehaviors': config.partialActionBehaviors.toList(),
        'skills': config.skills,
        'archivedSkills': config.archivedSkills,
        'partialThoughtSkills': config.partialThoughtSkills.toList(),
        'crisisPopupWindowMinutes': config.crisisPopupWindowMinutes,
        'showCrisisContacts': config.showCrisisContacts,
        'trustedContactNumber': config.trustedContactNumber,
        'crisisHotlineNumber': config.crisisHotlineNumber,
        'languageCode': config.languageCode,
        'themeMode': config.themeMode,
        'skillsLibrary': config.skillsLibrary.toJson(),
        'checkInTimes': config.checkInTimes,
        'dailyGoalMorningTimes': config.dailyGoalMorningTimes,
        'dailyGoalEveningTimes': config.dailyGoalEveningTimes,
        'curveReminderTimes': config.curveReminderTimes,
        'defaultTab': config.defaultTab,
        'userName': config.userName,
        'userNamePrompted': config.userNamePrompted,
        'curveLockMode': config.curveLockMode,
        'goalsLockMode': config.goalsLockMode,
        'logLockMode': config.logLockMode,
        'layoutItems': config.layoutItems.map((e) => e.toJson()).toList(),
        'reviewSettings': SettingsDao.encodeReviewSettings(config),
        'showDissociationDiary': config.showDissociationDiary,
        'showTensionDotNumbers': config.showTensionDotNumbers,
        'showDissociationDotNumbers': config.showDissociationDotNumbers,
      },
      'dailyLogs': dailyLogs.values
          .map(
            (log) => {
              'dayKey': log.dayKey,
              'dailyGoal': log.dailyGoal,
              'dailyGoalAchieved': log.dailyGoalAchieved,
              'dailyGoalStatus': log.effectiveDailyGoalStatus?.storageValue,
              'weeklyGoals': log.weeklyGoals.map((g) => g.toJson()).toList(),
              'pleasantEvents': log.pleasantEvents,
              'difficultEvents': log.difficultEvents,
              'selfEfficacyMoment': log.selfEfficacyMoment,
              'distress': log.distress,
              'selfCompassion': log.selfCompassion,
              'suicidalIdeation': log.suicidalIdeation,
              'dissociation': log.dissociation,
              'sleepQuality': log.sleepQuality,
              'newWaysData': log.newWaysData,
              'skillsApplied': log.skillsApplied,
              'therapyTrust': log.therapyTrust,
              'problemBehaviorsData': log.problemBehaviorsData,
              'pleasantActivities': log.pleasantActivities,
              'exercise': log.exercise,
              'therapyTasks': log.therapyTasks,
              'therapyTasksStatus':
                  log.effectiveTherapyTasksStatus?.storageValue,
              'fluidIntakeMl': log.fluidIntakeMl,
              'menstruation': log.menstruation,
              'mostPleasantWeekly': log.mostPleasantWeekly,
              'mostUnpleasantWeekly': log.mostUnpleasantWeekly,
              'customValues': log.customValues,
            },
          )
          .toList(),
      'crisisAnalyses': analyses
          .map(
            (analysis) => {
              'crisisKey': analysis.crisisKey,
              'dayKey': analysis.dayKey,
              'hour': analysis.hour,
              'tension': analysis.tension,
              if (analysis.occurredAt != null)
                'occurredAtMillis': analysis.occurredAt!.millisecondsSinceEpoch,
              'situation': analysis.situation,
              'thoughts': analysis.thoughts,
              'feelings': analysis.feelings,
              'behavior': analysis.behavior,
              'consequences': analysis.consequences,
            },
          )
          .toList(),
      'tensionPoints': tensionLogs.entries
          .expand(
            (entry) => entry.value.map(
              (point) => {
                'dayKey': entry.key,
                'hour': point.hour,
                'tension': point.tension,
                'loggedAtMillis': point.loggedAt.millisecondsSinceEpoch,
                if (point.occurredAt != null)
                  'occurredAtMillis': point.occurredAt!.millisecondsSinceEpoch,
              },
            ),
          )
          .toList(),
      'dissociationEntries': dissociationEntries
          .map(
            (entry) => {
              'occurredAtMillis': entry.occurredAt.millisecondsSinceEpoch,
              'active': entry.active,
              'linkedHighTension': entry.linkedHighTension,
              'symptoms': entry.symptoms,
              'intensity': entry.intensity,
              'triggers': entry.triggers,
              'vulnerability': entry.vulnerability,
              'earlyWarnings': entry.earlyWarnings,
              'skillsTried': entry.skillsTried,
              'skillsHelpful': entry.skillsHelpful?.storageValue,
              'consequences': entry.consequences,
            },
          )
          .toList(),
    };
  }

  Future<void> restoreSnapshot(Map<String, dynamic> snapshot) async {
    final rawConfig = Map<String, dynamic>.from(snapshot['config'] as Map);
    final config =
        LogbookConfig(
            cycle: DayCycleConfig(startHour: rawConfig['dayStartHour'] as int),
          )
          ..targetBehaviors.replaceRange(
            0,
            1,
            List<String>.from(rawConfig['targetBehaviors'] as List),
          )
          ..skills.replaceRange(
            0,
            1,
            List<String>.from(rawConfig['skills'] as List),
          );

    if (rawConfig['archivedTargetBehaviors'] is List) {
      config.archivedTargetBehaviors
        ..clear()
        ..addAll(
          List<String>.from(rawConfig['archivedTargetBehaviors'] as List),
        );
    }
    if (rawConfig['archivedSkills'] is List) {
      config.archivedSkills
        ..clear()
        ..addAll(List<String>.from(rawConfig['archivedSkills'] as List));
    }
    if (rawConfig['partialActionBehaviors'] is List) {
      config.partialActionBehaviors
        ..clear()
        ..addAll(
          List<String>.from(rawConfig['partialActionBehaviors'] as List),
        );
    }
    if (rawConfig['partialThoughtSkills'] is List) {
      config.partialThoughtSkills
        ..clear()
        ..addAll(List<String>.from(rawConfig['partialThoughtSkills'] as List));
    }

    config
      ..crisisPopupWindowMinutes =
          rawConfig['crisisPopupWindowMinutes'] as int
      ..showCrisisContacts = rawConfig['showCrisisContacts'] as bool
      ..trustedContactNumber =
          (rawConfig['trustedContactNumber'] as String?) ?? ''
      ..crisisHotlineNumber =
          (rawConfig['crisisHotlineNumber'] as String?) ?? ''
      ..languageCode = rawConfig['languageCode'] as String?
      ..themeMode = (rawConfig['themeMode'] as String?) ?? 'system_material_you'
      ..curveLockMode =
          (rawConfig['curveLockMode'] as String?) ??
          LogbookConfig.curveLockOnIfEntry
      ..goalsLockMode =
          (rawConfig['goalsLockMode'] as String?) ??
          LogbookConfig.goalsLockEmptyUnlocked
      ..logLockMode =
          (rawConfig['logLockMode'] as String?) ??
          LogbookConfig.logLockPastDays;

    if (rawConfig['skillsLibrary'] is Map) {
      config.skillsLibrary = SkillLibraryState.fromJson(
        Map<String, dynamic>.from(rawConfig['skillsLibrary'] as Map),
      );
    }
    if (rawConfig['checkInTimes'] is List) {
      config.checkInTimes = List<String>.from(rawConfig['checkInTimes'] as List);
    } else if (rawConfig['skillsLibrary'] is Map) {
      config.checkInTimes = SkillLibraryState.extractLegacyCheckInTimes(
            Map<String, dynamic>.from(rawConfig['skillsLibrary'] as Map),
          ) ??
          const ['20:00'];
    }

    if (rawConfig['dailyGoalMorningTimes'] is List) {
      config.dailyGoalMorningTimes =
          List<String>.from(rawConfig['dailyGoalMorningTimes'] as List);
    }
    if (rawConfig['dailyGoalEveningTimes'] is List) {
      config.dailyGoalEveningTimes =
          List<String>.from(rawConfig['dailyGoalEveningTimes'] as List);
    }
    if (rawConfig['curveReminderTimes'] is List) {
      config.curveReminderTimes =
          List<String>.from(rawConfig['curveReminderTimes'] as List);
    }
    if (rawConfig['defaultTab'] is String) {
      config.defaultTab = rawConfig['defaultTab'] as String;
    }
    if (rawConfig['userName'] is String) {
      config.userName = rawConfig['userName'] as String;
    }
    if (rawConfig['userNamePrompted'] is bool) {
      config.userNamePrompted = rawConfig['userNamePrompted'] as bool;
    }

    if (rawConfig['layoutItems'] is List) {
      config.layoutItems
        ..clear()
        ..addAll(
          (rawConfig['layoutItems'] as List)
              .map(
                (e) =>
                    LogItemConfig.fromJson(Map<String, dynamic>.from(e as Map)),
              )
              .where(
                (item) =>
                    !(item.section == 'whatHappened' &&
                        item.type != LogItemType.text),
              ),
        );
    }
    if (rawConfig['reviewSettings'] is Map) {
      SettingsDao.applyReviewSettingsMap(
        config,
        Map<String, dynamic>.from(rawConfig['reviewSettings'] as Map),
      );
    }
    if (rawConfig['showDissociationDiary'] is bool) {
      config.showDissociationDiary =
          rawConfig['showDissociationDiary'] as bool;
    }
    if (rawConfig['showTensionDotNumbers'] is bool) {
      config.showTensionDotNumbers =
          rawConfig['showTensionDotNumbers'] as bool;
    }
    if (rawConfig['showDissociationDotNumbers'] is bool) {
      config.showDissociationDotNumbers =
          rawConfig['showDissociationDotNumbers'] as bool;
    }

    await db.saveConfig(config);

    for (final raw in (snapshot['dailyLogs'] as List)) {
      final log = Map<String, dynamic>.from(raw as Map);
      await db.saveDailyLog(
        DailyProtocolLog(
          dayKey: log['dayKey'] as int,
          dailyGoal: log['dailyGoal']?.toString() ?? '',
          dailyGoalAchieved: log['dailyGoalAchieved'] as bool?,
          dailyGoalStatus:
              GoalStatus.fromValue(log['dailyGoalStatus']) ??
              GoalStatus.fromValue(log['dailyGoalAchieved']),
          weeklyGoals: log['weeklyGoals'] is List
              ? (log['weeklyGoals'] as List)
                    .whereType<Map>()
                    .map(
                      (e) => WeeklyGoal.fromJson(Map<String, dynamic>.from(e)),
                    )
                    .toList()
              : const <WeeklyGoal>[],
          pleasantEvents: decodeDbText(log['pleasantEvents']?.toString() ?? ''),
          difficultEvents: decodeDbText(
            log['difficultEvents']?.toString() ?? '',
          ),
          selfEfficacyMoment: log['selfEfficacyMoment']?.toString() ?? '',
          distress: (log['distress'] as num?)?.toInt(),
          selfCompassion: (log['selfCompassion'] as num?)?.toInt(),
          dissociation: (log['dissociation'] as num?)?.toInt(),
          suicidalIdeation: (log['suicidalIdeation'] as num?)?.toInt(),
          sleepQuality: (log['sleepQuality'] as num?)?.toInt(),
          newWaysData: log['newWaysData'] is Map
              ? Map<String, dynamic>.from(log['newWaysData'] as Map)
              : {},
          skillsApplied: (log['skillsApplied'] as num?)?.toInt(),
          therapyTrust: (log['therapyTrust'] as num?)?.toInt(),
          problemBehaviorsData: log['problemBehaviorsData'] is Map
              ? Map<String, dynamic>.from(log['problemBehaviorsData'] as Map)
              : {},
          pleasantActivities: (log['pleasantActivities'] as num?)?.toInt(),
          exercise: (log['exercise'] as num?)?.toInt(),
          therapyTasks: log['therapyTasks'] as bool?,
          therapyTasksStatus:
              GoalStatus.fromValue(log['therapyTasksStatus']) ??
              GoalStatus.fromValue(log['therapyTasks']),
          fluidIntakeMl: (log['fluidIntakeMl'] as num?)?.toInt() ?? 0,
          menstruation: log['menstruation'] as bool?,
          mostPleasantWeekly: log['mostPleasantWeekly']?.toString() ?? '',
          mostUnpleasantWeekly: log['mostUnpleasantWeekly']?.toString() ?? '',
          customValues: log['customValues'] is Map
              ? Map<String, dynamic>.from(log['customValues'] as Map)
              : {},
        ),
        weekStartDay: config.weekStartDay,
      );
    }

    for (final raw in (snapshot['crisisAnalyses'] as List)) {
      final analysis = Map<String, dynamic>.from(raw as Map);
      final occurredMillis = (analysis['occurredAtMillis'] as num?)?.toInt();
      await db.saveCrisisAnalysis(
        CrisisAnalysis(
          crisisKey: analysis['crisisKey'] as String,
          dayKey: analysis['dayKey'] as int,
          hour: analysis['hour'] as int,
          tension: analysis['tension'] as int,
          occurredAt: occurredMillis != null
              ? DateTime.fromMillisecondsSinceEpoch(occurredMillis)
              : null,
          situation: analysis['situation'] as String,
          thoughts: analysis['thoughts'] as String,
          feelings: analysis['feelings'] as String,
          behavior: analysis['behavior'] as String,
          consequences: analysis['consequences'] as String,
        ),
        dayStartHour: config.cycle.startHour,
      );
    }

    for (final raw in (snapshot['tensionPoints'] as List? ?? const [])) {
      final point = Map<String, dynamic>.from(raw as Map);
      final occurredMillis = (point['occurredAtMillis'] as num?)?.toInt();
      await db.saveTensionPoint(
        point['dayKey'] as int,
        TensionPoint(
          hour: point['hour'] as int,
          tension: point['tension'] as int,
          loggedAt: DateTime.fromMillisecondsSinceEpoch(
            point['loggedAtMillis'] as int,
          ),
          occurredAt: occurredMillis != null
              ? DateTime.fromMillisecondsSinceEpoch(occurredMillis)
              : null,
        ),
        dayStartHour: config.cycle.startHour,
      );
    }

    for (final raw in (snapshot['dissociationEntries'] as List? ?? const [])) {
      final entry = Map<String, dynamic>.from(raw as Map);
      final occurredMillis = (entry['occurredAtMillis'] as num?)?.toInt();
      if (occurredMillis == null) continue;
      final occurredAt = DateTime.fromMillisecondsSinceEpoch(occurredMillis);
      final dayKey = dayKeyFromDate(
        cycleDateFor(occurredAt, dayStartHour: config.cycle.startHour),
      );
      final hour = (occurredAt.hour - config.cycle.startHour + 24) % 24;
      await db.saveDissociationEntry(
        DissociationEntry(
          dayKey: dayKey,
          hour: hour,
          occurredAt: occurredAt,
          active: (entry['active'] as bool?) ?? true,
          linkedHighTension: (entry['linkedHighTension'] as bool?) ?? false,
          symptoms: (entry['symptoms'] as String?) ?? '',
          intensity: (entry['intensity'] as num?)?.toInt(),
          triggers: (entry['triggers'] as String?) ?? '',
          vulnerability: (entry['vulnerability'] as String?) ?? '',
          earlyWarnings: (entry['earlyWarnings'] as String?) ?? '',
          skillsTried: (entry['skillsTried'] as String?) ?? '',
          skillsHelpful: GoalStatus.fromValue(entry['skillsHelpful']),
          consequences: (entry['consequences'] as String?) ?? '',
        ),
      );
    }
  }
}
