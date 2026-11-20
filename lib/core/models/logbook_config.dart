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
  bool hydrationTracked = false;
  int sleepHours = 7;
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

  int get checkInHour => skillsLibrary.checkInHour;
  set checkInHour(int value) {
    final currentMin = checkInMinute;
    final timeStr = '${value.toString().padLeft(2, '0')}:${currentMin.toString().padLeft(2, '0')}';
    final updatedTimes = List<String>.from(skillsLibrary.checkInTimes);
    if (updatedTimes.isNotEmpty) {
      updatedTimes[0] = timeStr;
    } else {
      updatedTimes.add(timeStr);
    }
    skillsLibrary = skillsLibrary.copyWith(
      checkInHour: value,
      checkInTimes: updatedTimes,
    );
  }

  int get checkInMinute => skillsLibrary.checkInMinute;
  set checkInMinute(int value) {
    final currentHour = checkInHour;
    final timeStr = '${currentHour.toString().padLeft(2, '0')}:${value.toString().padLeft(2, '0')}';
    final updatedTimes = List<String>.from(skillsLibrary.checkInTimes);
    if (updatedTimes.isNotEmpty) {
      updatedTimes[0] = timeStr;
    } else {
      updatedTimes.add(timeStr);
    }
    skillsLibrary = skillsLibrary.copyWith(
      checkInMinute: value,
      checkInTimes: updatedTimes,
    );
  }

  List<String> get checkInTimes => skillsLibrary.checkInTimes;
  set checkInTimes(List<String> value) {
    skillsLibrary = skillsLibrary.copyWith(checkInTimes: value);
  }

  List<String> dailyGoalMorningTimes = ['06:00'];
  List<String> dailyGoalEveningTimes = [];
  List<String> curveReminderTimes = ['10:00', '17:00'];
  String defaultTab = 'curve';
}
