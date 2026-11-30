import '../../features/skills/models/skill_models.dart';
import 'log_item_config.dart';

class DayCycleConfig {
  DayCycleConfig({this.startHour = 4});

  int startHour;

  String get startLabel => '${startHour.toString().padLeft(2, '0')}:00';

  String get endLabel => startLabel;
}

class LogbookConfig {
  LogbookConfig({DayCycleConfig? cycle}) : cycle = cycle ?? DayCycleConfig();

  final DayCycleConfig cycle;
  final List<String> targetBehaviors = ['Selbstverletzung'];
  final List<String> archivedTargetBehaviors = [];
  final Set<String> partialActionBehaviors = {};
  final List<String> skills = ['Gedankenstopp'];
  final List<String> archivedSkills = [];
  final Set<String> partialThoughtSkills = {};
  final List<LogItemConfig> layoutItems = LogItemConfig.defaultLayout();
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
