import 'app_localizations.dart';
import 'skills/skills_localizations.dart';
import 'skills/skills_localizations_en.dart';

class AppLocalizationsEn extends AppLocalizations {
  const AppLocalizationsEn();

  @override
  String get appTitle => 'Logbook';

  @override
  String get navLog => 'Log';

  @override
  String get navCurve => 'Curve';

  @override
  String get navSkills => 'Skills';

  @override
  String get navReview => 'Review';

  @override
  String get navSetup => 'Setup';

  @override
  String get openEmergencyKit => 'Open emergency skill kit';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get cancel => 'Cancel';

  @override
  String get continueAction => 'Continue';

  @override
  String get finish => 'Finish';

  @override
  String get back => 'Back';

  @override
  String get export => 'Export';

  @override
  String get save => 'Save';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get noItems => 'No items';

  @override
  SkillsLocalizations get skills => const SkillsLocalizationsEn();

  @override
  String pointsCount(int count) => '$count ${count == 1 ? 'point' : 'points'}';

  @override
  String skillsCount(int count) =>
      '$count ${count == 1 ? 'skill' : 'skills'} ready when you need them.';

  @override
  String formatWeekday(int weekday) {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return weekdays[(weekday - 1) % 7];
  }

  @override
  String formatMonth(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[(month - 1) % 12];
  }

  @override
  String formatShortDate(DateTime date) {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${weekdays[date.weekday - 1]}, ${formatMonth(date.month)} ${date.day}';
  }

  @override
  String formatFullDate(DateTime date) {
    return '${formatWeekday(date.weekday)}, ${formatMonth(date.month)} ${date.day}';
  }

  @override
  String get dailyLogHeader => 'DAILY LOG';

  @override
  String get dailyLogTitle => 'Daily Protocol';

  @override
  String get dailyLogSubtitle =>
      'Zero-friction daily check-in. Fill what feels right, leave the rest blank.';

  // 1. Reflection
  @override
  String get whatHappenedHeader => '1. Daily reflection';

  @override
  String get pleasantEventsLabel => 'Pleasant events';

  @override
  String get pleasantEventsHint => 'What pleasant things happened today?';

  @override
  String get difficultEventsLabel => 'Unpleasant events';

  @override
  String get difficultEventsHint => 'What difficult things happened today?';

  @override
  String get selfEfficacyLabel => 'Self-efficacy moment';

  @override
  String get selfEfficacyHint => 'What did I handle well today?';

  // 2. Symptome
  @override
  String get symptomsHeader => '2. Symptoms';

  @override
  String get distressLabel => 'Distress';

  @override
  String get distressScale => '0 = none – 5 = very high';

  @override
  String get selfCompassionLabel => 'Self-compassion';

  @override
  String get selfCompassionScale => '0 = none – 5 = very high';

  @override
  String get suicidalIdeationLabel => 'Suicidal ideation';

  @override
  String suicidalIdeationLevel(int level) {
    switch (level) {
      case 0:
        return '0 = none';
      case 1:
        return '1 = fleeting/passive, barely distressing';
      case 2:
        return '2 = recurring, distressing, but manageable';
      case 3:
        return '3 = persistent, painful, hard to distract';
      case 4:
        return '4 = very intense, overwhelming, borderline controllable';
      case 5:
        return '5 = acute impulses to act, strong urge to act';
      case 6:
        return '6 = concrete action or execution';
      default:
        return '$level / 6';
    }
  }

  @override
  String suicidalIdeationWarning(int score) =>
      'Your suicidal ideation score is $score/6. You do not have to complete the rest of the log right now.';

  @override
  String get dissociationLabel => 'Dissociative symptoms';

  @override
  String get dissociationScale => '0 = none – 5 = very severe';

  @override
  String get sleepQualityLabel => 'Sleep quality';

  @override
  String get sleepQualityScale => '0 = not restful – 5 = excellent';

  // 3. Neue Wege
  @override
  String get newWaysHeader => '3. New ways';

  @override
  String get thoughtOfIt => 'Thought of it';

  @override
  String get triedIt => 'Tried it';

  @override
  String get triedItScale => '0 = not at all – 5 = frequently';

  @override
  String get skillsAppliedLabel => 'Skills applied?';

  @override
  String get skillsAppliedScale => '0 = not at all – 5 = frequently';

  @override
  String get therapyTrustLabel => 'Trust in therapy';

  @override
  String get therapyTrustScale => '0 = none – 5 = very strong';

  // 4. Problemverhalten
  @override
  String get problemBehaviorHeader => '4. Problem behavior';

  @override
  String get urgeLabel => 'Urge';

  @override
  String get urgeScale => '0 = none – 5 = very strong';

  @override
  String get actionTakenLabel => 'Action taken';

  // 5. Influence factors
  @override
  String get dailyProtocolSectionHeader => '5. Influences';

  @override
  String get pleasantActivitiesLabel => 'Pleasant activities pursued?';

  @override
  String get pleasantActivitiesScale => '0 = none – 5 = many';

  @override
  String get exerciseLabel => 'Exercised?';

  @override
  String get exerciseScale => '0 = none – 5 = intensive – 6 = too much';

  @override
  String get therapyTasksLabel => 'Therapy homework completed?';

  @override
  String get fluidIntakeLabel => 'Fluid intake';

  @override
  String get fluidIntakeUnit => 'ml';

  @override
  String get menstruationLabel => 'Menstruation';

  // Weekly Events / Highlights
  @override
  String get weeklyEventsSection => 'Weekly Events';

  @override
  String get sundayWeeklyHighlights => 'Sunday weekly highlights';

  @override
  String get sundayWeeklyHighlightsSubtitle =>
      'Select the week\'s most significant events or write custom ones.';

  @override
  String get mostPleasantWeekLabel => 'Most pleasant event of the week';

  @override
  String get mostUnpleasantWeekLabel => 'Most unpleasant event of the week';

  @override
  String get selectFromWeek => 'Choose from this week\'s entries...';

  @override
  String get customEntryOption => 'Custom / free text...';

  @override
  String get noEntriesThisWeek => 'No entries recorded earlier this week';

  // Tension Curve
  @override
  String get tensionCurveHeader => 'TENSION CURVE';

  @override
  String get tensionCurveTitle => 'Notice the shape.';

  @override
  String tensionCurveSubtitle(String start, String end) =>
      '$start to $end  •  tap anywhere to place a point';

  @override
  String get tensionLabel => 'Tension';

  @override
  String get highTensionBanner =>
      'High tension recorded. Your 5-step analysis is deferred until you feel grounded.';

  @override
  String get groundButton => 'Ground';

  @override
  String get groundReason =>
      'You marked a high-tension moment. Choose one grounding step before doing any analysis.';

  @override
  String tensionCrisisRecorded(int tension, String time) =>
      'A tension point of $tension/10 was recorded at $time. Your curve is saved in this moment; the rest can wait.';

  @override
  String analyzeCrisisPoint(String time) => 'Analyze $time crisis point';

  @override
  String deferredAnalysisTrigger(String time, int tension) =>
      'High tension at $time ($tension/10). Continue only if you feel grounded.';

  @override
  String get exportLocalPdfReport => 'Export local PDF report';

  @override
  String reportSaved(String path) => 'Report saved to $path';

  @override
  String get loggedTension => 'Logged tension';

  @override
  String get groundingThreshold => 'High-Tension Threshold';

  @override
  String get reviewHeader => 'REVIEW';

  @override
  String get reviewTitle => 'A week at a glance.';

  @override
  String get exportVectorPdfTooltip => 'Export vector PDF';

  @override
  String get reviewSubtitle =>
      'A therapist-facing view of the same familiar worksheet rhythms.';

  @override
  String get weeklyMatrixSection => 'Weekly matrix';

  @override
  String get tensionPatternsSection => 'Tension patterns';

  @override
  String get currentWeekLabel => 'Current week';

  @override
  String get previousWeekLabel => 'Previous week';

  @override
  String get offlineExportSection => 'Offline export';

  @override
  String get offlineExportSubtitle =>
      'Generate the Wochenprotokoll and seven day curve pages locally.';

  @override
  String reviewPdfSaved(String path) => 'Review PDF saved to $path';

  @override
  String get matrixMetric => 'Metric';

  @override
  List<String> get matrixWeekdays => const [
    'Mo',
    'Tu',
    'We',
    'Th',
    'Fr',
    'Sa',
    'Su',
  ];

  @override
  String get crisisSafetyTitle => 'Let us make this moment safer.';

  @override
  String get emergencyKitTitle => 'A softer next minute';

  @override
  String get emergencyKitSubtitle =>
      'Choose one small thing. Nothing else needs your attention right now.';

  @override
  String get skillTemperatureTitle => 'Temperature';

  @override
  String get skillTemperatureDetail =>
      'Hold something cold against your cheeks for 30 seconds.';

  @override
  String get skillBreathingTitle => 'Paced breathing';

  @override
  String get skillBreathingDetail =>
      'Inhale for 4 seconds. Exhale for 6. Repeat five times.';

  @override
  String get skillBreathingVisualDetail =>
      'Inhale for 4 seconds. Exhale for 6. Follow the circle.';

  @override
  String get skillReleaseTensionTitle => 'Release tension';

  @override
  String get skillReleaseTensionDetail =>
      'Press your feet into the floor, then let your shoulders drop.';

  @override
  String get callTherapist => 'Therapist';

  @override
  String get crisisLine => 'Crisis line';

  @override
  String get safeEnoughButton => 'I am safe enough to continue';

  @override
  String get deferredAnalysisTitle => 'Deferred analysis';

  @override
  String get stepSituationTitle => 'Situation';

  @override
  String get stepSituationQuestion =>
      'What was happening just before the tension rose?';

  @override
  String get stepThoughtsTitle => 'Thoughts';

  @override
  String get stepThoughtsQuestion => 'What thoughts or images showed up?';

  @override
  String get stepFeelingsTitle => 'Feelings';

  @override
  String get stepFeelingsQuestion =>
      'What feelings, body sensations, or urges did you notice?';

  @override
  String get stepBehaviorTitle => 'Behavior';

  @override
  String get stepBehaviorQuestion =>
      'What did you do next, including skills you tried?';

  @override
  String get stepConsequencesTitle => 'Consequences';

  @override
  String get stepConsequencesQuestion =>
      'What happened immediately after, and what do you need now?';

  @override
  String get analysisInputHint => 'A few words are enough...';

  @override
  String get previousDayTooltip => 'Previous day';

  @override
  String get nextDayTooltip => 'Next day';

  @override
  String get setupHeader => 'SETUP';

  @override
  String get setupTitle => 'Make it yours.';

  @override
  String get setupSubtitle =>
      'These settings shape your daily log. Keep them simple enough to use on difficult days.';

  @override
  String get languageSection => 'Language';

  @override
  String get languageSubtitle => 'App display language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageEn => 'English';

  @override
  String get languageDe => 'Deutsch';

  @override
  String get themeSection => 'Theme';

  @override
  String get themeSystemRegular => 'Follow system (regular)';

  @override
  String get themeSystemMaterialYou => 'Follow system (Material You)';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeMaterialYouLight => 'Material You (Light)';

  @override
  String get themeMaterialYouDark => 'Material You (Dark)';

  @override
  String get dayCycleTitle => 'Your day cycle';

  @override
  String get dayCycleSubtitle =>
      'Choose when your 24-hour day begins. This keeps night-shift routines intact.';

  @override
  String get saveDayCycle => 'Save day cycle';

  @override
  String get targetBehaviorsTitle => 'Target behaviors';

  @override
  String get skillsTitle => 'New ways & skills';

  @override
  String get hintBehavior => 'e.g. Self-harm';

  @override
  String get hintSkill => 'e.g. Thought stopping';

  @override
  String get crisisSafetySection => 'Crisis safety';

  @override
  String get crisisSafetySubtitle =>
      'Show the safety popup only for a recent high-tension point.';

  @override
  String get popupRecencyWindow => 'Popup recency window';

  @override
  String get minutesUnit => 'min';

  @override
  String get showContactsSwitch =>
      'Show psychologist and crisis line buttons';

  @override
  String get privacyRhythmTitle => 'Privacy and rhythm';

  @override
  String get privacyRhythmSubtitle =>
      'Keep a protected copy and make check-ins easier to remember.';

  @override
  String get exportBackup => 'Export backup';

  @override
  String get restoreBackup => 'Restore';

  @override
  String get scheduleCheckIn => 'Schedule daily check-in';

  @override
  String get privateByDesignTitle => 'Private by design';

  @override
  String get privateByDesignBody =>
      'Your configuration is stored in the local Logbook database. Encryption and backup are controlled by the app foundation.';

  @override
  String get backupPasswordTitle => 'Backup password';

  @override
  String get backupPasswordHint => 'Required to encrypt or restore';

  @override
  String backupSaved(String path) => 'Encrypted backup saved to $path';

  @override
  String backupFailed(String error) => 'Backup failed: $error';

  @override
  String get backupRestored =>
      'Backup restored. Reopen Logbook to refresh all screens.';

  @override
  String get backupRestoreFailed =>
      'Could not restore that backup. Check the password and file.';

  @override
  String get checkInScheduled => 'Daily check-in scheduled.';

  @override
  String get notificationsUnavailableLinux =>
      'Recurring notifications are unavailable on Linux desktop.';

  @override
  String get notificationsUnavailable =>
      'Notifications are unavailable on this device.';

  // Layout customization in setup
  @override
  String get layoutCustomizationTitle => 'Protocol layout & items';

  @override
  String get layoutCustomizationSubtitle =>
      'Customize visible sections and items or add your own.';

  @override
  String get customizeLayoutButton => 'Customize layout';

  @override
  String get resetLayoutButton => 'Reset to DBT defaults';

  @override
  String get resetLayoutConfirm =>
      'Reset all fields and sections to standard DBT protocol?';

  @override
  String get addField => 'Add custom field';

  @override
  String get fieldTitle => 'Field title';

  @override
  String get fieldType => 'Field type';

  @override
  String get fieldSection => 'Section';

  @override
  String get typeText => 'Free text';

  @override
  String get typeScale => 'Scale slider';

  @override
  String get typeToggle => 'Toggle switch';

  @override
  String get typeNumber => 'Number input';

  @override
  String get delete => 'Delete';

  @override
  String get archive => 'Archive';

  @override
  String get unarchive => 'Unarchive';

  @override
  String get archivedHeader => 'Archived';

  @override
  String get nameCannotBeBlankOrDuplicate =>
      'Name cannot be blank or duplicate an existing item.';

  @override
  String get interpretationLabel => 'Interpretation';

  @override
  String get interpretationPositive => 'Positive (higher = better)';

  @override
  String get interpretationNegative => 'Negative (higher = worse)';

  @override
  String get interpretationNeutral => 'Neutral';

  @override
  String get interpretationCustom => 'Custom (own colors)';

  @override
  String get scaleMinLabel => 'Minimum';

  @override
  String get scaleMaxLabel => 'Maximum (max. 6)';

  @override
  String get scaleStepValuesTitle => 'Meaning of scale values';

  @override
  String get scaleStepValuesSubtitle => 'Describe what each number means:';

  @override
  String get colorPositiveGreen => 'Green';

  @override
  String get colorDefault => 'Default';

  @override
  String get colorAmber => 'Amber / Orange';

  @override
  String get colorCoral => 'Coral / Critical';

  @override
  String get nextStep => 'Next';

  @override
  String get backStep => 'Back';

  @override
  String get substantiveMeaningHint => 'Enter meaning...';

  // PDF Export
  @override
  String get pdfWeeklyProtocolTitle => 'DBT Weekly Protocol';

  @override
  String pdfWeekOf(int day, int month, int year) =>
      'Week of $day.$month.$year';

  @override
  String get pdfPleasantEvents => 'Pleasant events';

  @override
  String get pdfUnpleasantEvents => 'Unpleasant events';

  @override
  String get pdfSelfEfficacyMoment => 'Self-efficacy moment';

  @override
  String get pdfDistress => 'Distress (0 - 5)';

  @override
  String get pdfSelfCompassion => 'Self-compassion (0 - 5)';

  @override
  String get pdfSuicidalIdeation => 'Suicidal ideation (0 - 6)';

  @override
  String get pdfDissociation => 'Dissociative symptoms (0 - 5)';

  @override
  String get pdfSleepQuality => 'Sleep restorativeness (0 - 5)';

  @override
  String get pdfNewWaysThought => 'New ways: thought of it?';

  @override
  String get pdfNewWaysTried => 'New ways: tried it? (0 - 5)';

  @override
  String get pdfSkillsApplied => 'Skills applied? (0 - 5)';

  @override
  String get pdfTherapyTrust => 'Trust in therapy (0 - 5)';

  @override
  String get pdfPleasantActivities => 'Pleasant activities (0 - 5)';

  @override
  String get pdfExercise => 'Exercise (0 - 6)';

  @override
  String get pdfTherapyTasks => 'Therapy tasks completed?';

  @override
  String get pdfProblemBehaviorUrge => 'Problem behavior: urge (0 - 5)';

  @override
  String get pdfProblemBehaviorAction => 'Problem behavior: action';

  @override
  String get pdfHydration => 'Fluid intake (ml)';

  @override
  String get pdfMenstruation => 'Menstruation';

  @override
  String get pdfMostPleasantWeek => 'Most pleasant event of the week:';

  @override
  String get pdfMostUnpleasantWeek => 'Most unpleasant event of the week:';

  @override
  String get pdfGeneratedLocally =>
      'Generated locally by Logbook. No data was uploaded.';

  @override
  String get pdfTensionCurveTitle => 'Tension Curve';

  @override
  String get pdfTensionScaleLabel => 'Tension 1 - 10';

  @override
  String pdfHourlyPointsLogged(int count) =>
      '$count hourly ${count == 1 ? 'point' : 'points'} logged. Points at 7 or higher are flagged for deferred analysis.';

  @override
  String get pdfNoPointsLogged => 'No tension points logged.';

  @override
  String get pdfDeferredEvaluations => 'Deferred crisis evaluations';

  @override
  String get pdfDayCycle => 'Day cycle';
}
