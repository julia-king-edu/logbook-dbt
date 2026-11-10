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
  final List<String> skills = ['Gedankenstopp'];
  final List<String> archivedSkills = [];
  final List<LogItemConfig> layoutItems = LogItemConfig.defaultLayout();
  bool hydrationTracked = false;
  int sleepHours = 7;
  int crisisPopupWindowMinutes = 90;
  bool showCrisisContacts = true;
  String? languageCode; // null or 'system', 'en', 'de'
  String themeMode = 'dark'; // 'dark', 'light', 'material_you_light', 'material_you_dark'
  SkillLibraryState skillsLibrary = SkillLibraryState.initial();
}
