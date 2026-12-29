import '../../features/skills/models/skill_models.dart';
import 'log_item_config.dart';

class ReviewBlockConfig {
  const ReviewBlockConfig({
    required this.id,
    this.archived = false,
  });

  static const String weeklyGoals = 'weekly_goals';
  static const String weeklyEvents = 'weekly_events';
  static const String weeklyMatrix = 'weekly_matrix';
  static const String tensionPatterns = 'tension_patterns';
  static const String crisisSummary = 'crisis_summary';
  static const String dissociationSummary = 'dissociation_summary';
  static const String skillsBehaviorSummary = 'skills_behavior_summary';
  static const String daysSinceBehavior = 'days_since_problem_behavior';
  static const String completenessSummary = 'completeness_summary';

  static List<ReviewBlockConfig> defaultLayout() => [
    const ReviewBlockConfig(id: weeklyGoals),
    const ReviewBlockConfig(id: weeklyEvents),
    const ReviewBlockConfig(id: weeklyMatrix),
    const ReviewBlockConfig(id: tensionPatterns),
    const ReviewBlockConfig(id: crisisSummary, archived: true),
    const ReviewBlockConfig(id: dissociationSummary, archived: true),
    const ReviewBlockConfig(id: skillsBehaviorSummary, archived: true),
    const ReviewBlockConfig(id: daysSinceBehavior, archived: true),
    const ReviewBlockConfig(id: completenessSummary),
  ];

  final String id;
  final bool archived;

  ReviewBlockConfig copyWith({bool? archived}) =>
      ReviewBlockConfig(id: id, archived: archived ?? this.archived);

  Map<String, dynamic> toJson() => {'id': id, 'archived': archived};

  factory ReviewBlockConfig.fromJson(Map<String, dynamic> json) =>
      ReviewBlockConfig(
        id: json['id'] as String,
        archived: (json['archived'] as bool?) ?? false,
      );
}

class DayCycleConfig {
  DayCycleConfig({this.startHour = 4});

  int startHour;

  String get startLabel => '${startHour.toString().padLeft(2, '0')}:00';

  String get endLabel => startLabel;
}

class LogbookConfig {
  LogbookConfig({DayCycleConfig? cycle}) : cycle = cycle ?? DayCycleConfig();

  static const List<String> defaultLogSectionOrder = [
    'whatHappened',
    'symptoms',
    'newWays',
    'problemBehavior',
    'dailyProtocol',
  ];

  static List<String> defaultTargetBehaviorsForLanguage(String languageCode) =>
      languageCode == 'en' ? ['Self-harm'] : ['Selbstverletzung'];

  static List<String> defaultSkillsForLanguage(String languageCode) =>
      languageCode == 'en' ? ['Thought stopping'] : ['Gedankenstopp'];

  final DayCycleConfig cycle;
  final List<String> targetBehaviors = ['Selbstverletzung'];
  final List<String> archivedTargetBehaviors = [];
  final Set<String> partialActionBehaviors = {};
  final List<String> skills = ['Gedankenstopp'];
  final List<String> archivedSkills = [];
  final Set<String> partialThoughtSkills = {};
  final List<LogItemConfig> layoutItems = LogItemConfig.defaultLayout();
  final List<String> logSectionOrder = List<String>.from(defaultLogSectionOrder);
  final List<ReviewBlockConfig> reviewLayout = ReviewBlockConfig.defaultLayout();
  bool reviewCollapseIncompleteWeeklyGoals = true;
  bool reviewCollapseIncompleteWeeklyEvents = true;
  bool reviewShowDailyGoalsInWeeklyGoals = true;
  bool reviewShowDailyEntriesInWeeklyEvents = true;
  String reviewDaysSinceBehavior = '';
  bool setupCompleted = false;
  int weekStartDay = DateTime.monday; // 1 = Monday .. 7 = Sunday
  int? lastBackupAtMillis;
  bool showDissociationDiary = true;
  bool showTensionDotNumbers = true;
  bool showDissociationDotNumbers = true;
  int curveIntervalMinutes = 60; // 30, 60, or 120
  int crisisPopupWindowMinutes = 90;
  bool showCrisisContacts = true;
  String trustedContactNumber = '';
  String crisisHotlineNumber = '';
  String userName = '';
  bool userNamePrompted = false;
  String? languageCode; // null or 'system', 'en', 'de'
  String themeMode = 'system_material_you'; // 'system_material_you', 'system_regular', 'dark', 'light', 'material_you_light', 'material_you_dark'
  SkillLibraryState skillsLibrary = SkillLibraryState.initial();

  static String defaultCrisisHotlineForLanguage(String languageCode) =>
      languageCode == 'de' ? '116 123' : '988';

  String effectiveCrisisHotline(String languageCode) {
    final trimmed = crisisHotlineNumber.trim();
    return trimmed.isNotEmpty
        ? trimmed
        : defaultCrisisHotlineForLanguage(languageCode);
  }

  List<String> checkInTimes = ['20:00'];

  List<String> dailyGoalMorningTimes = ['06:00'];
  List<String> dailyGoalEveningTimes = [];
  List<String> curveReminderTimes = ['10:00', '17:00'];
  String defaultTab = 'curve';
  String curveLockMode = curveLockOnIfEntry;
  String goalsLockMode = goalsLockEmptyUnlocked;
  String logLockMode = logLockPastDays;

  static const String curveLockAllOff = 'all_off';
  static const String curveLockOnIfEntry = 'on_if_entry';
  static const String curveLockAllOn = 'all_on';

  static const String goalsLockStrict = 'strict';
  static const String goalsLockEmptyUnlocked = 'empty_unlocked';
  static const String goalsLockPastWeeksOnly = 'past_weeks_only';
  static const String goalsLockPastWeeksEmptyUnlocked =
      'past_weeks_empty_unlocked';
  static const String goalsLockAllOff = 'all_off';

  static const String logLockPastDays = 'past_days';
  static const String logLockAllOff = 'all_off';
}
