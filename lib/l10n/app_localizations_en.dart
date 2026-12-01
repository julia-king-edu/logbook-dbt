import 'app_localizations.dart';
import 'skills/skills_localizations.dart';
import 'skills/skills_localizations_en.dart';

class AppLocalizationsEn extends AppLocalizations {
  const AppLocalizationsEn();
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
  String formatShortDate(DateTime date) {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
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
    return '${weekdays[date.weekday - 1]}, ${months[(date.month - 1) % 12]} ${date.day}';
  }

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
  String get selfEfficacyHint => 'What did I do well today?';

  // 2. Symptoms
  @override
  String get symptomsHeader => '2. Symptoms';

  @override
  String get distressLabel => 'Distress';

  @override
  String get distressScale => '0 = none – 5 = very high';

  @override
  String get selfCompassionLabel => 'Self-compassion';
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
      'Your suicidal ideation score is $score/6. Please consider seeking support. You do not have to fill out the rest of the log right now.';

  @override
  String get dissociationLabel => 'Dissociative symptoms';

  @override
  String get dissociationScale => '0 = none – 5 = very severe';

  @override
  String get sleepQualityLabel => 'Sleep quality';

  @override
  String get sleepQualityScale => '0 = not restful – 5 = excellent';

  // 3. New ways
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
  String get therapyTrustLabel => 'Trust in therapy';

  @override
  String get therapyTrustScale => '0 = none – 5 = very strong';

  // 4. Problem behavior
  @override
  String get problemBehaviorHeader => '4. Problem behavior';

  @override
  String get urgeLabel => 'Urge';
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
  String get weeklyEventsSection => 'Events of the week';

  @override
  String get mostPleasantWeekLabel => 'Most pleasant event of the week';

  @override
  String get mostUnpleasantWeekLabel => 'Most unpleasant event of the week';

  @override
  String get selectFromWeek => 'Choose from this week\'s entries...';

  @override
  String get customEntryOption => 'Custom / free text...';

  // Tension Curve
  @override
  String get tensionLabel => 'Tension';

  @override
  String get highTensionBanner =>
      'You are or were recently in high tension. Use skills before completing the analysis.';

  @override
  String get groundButton => 'Open skill kit';

  @override
  String tensionCrisisRecorded(int tension, String time) =>
      'A tension level of $tension/10 was logged at $time. The analysis can be completed now or later.';

  @override
  String analyzeCrisisPoint(String time) => 'Analyze high tension at $time';

  @override
  String deferredAnalysisTrigger(String time, int tension) =>
      'High tension at $time ($tension/10).';

  @override
  String get loggedTension => 'Logged tension';

  @override
  String get groundingThreshold => 'High-Tension Threshold';

  @override
  String get exportVectorPdfTooltip =>
      'Export weekly protocol and tension curves as PDF';

  @override
  String get weeklyMatrixSection => 'Weekly table';

  @override
  String get tensionPatternsSection => 'Tension pattern';

  @override
  String get currentWeekLabel => 'Current week';

  @override
  String get previousWeekLabel => 'Previous week';

  @override
  String reviewPdfSaved(String path) => 'Review PDF saved to $path';

  @override
  String get matrixMetric => '';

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
  String get emergencyKitTitle => 'Skill chain';

  @override
  String get skillTemperatureTitle => 'Cold';

  @override
  String get skillTemperatureDetail =>
      'Hold something cold against your cheeks for 30 seconds.';

  @override
  String get skillBreathingTitle => 'Paced breathing';
  @override
  String get skillBreathingVisualDetail =>
      'Inhale for 4 seconds. Exhale for 6. The circle visualizes the breathing pattern.';

  @override
  String get skillReleaseTensionTitle => 'Release tension';

  @override
  String get skillReleaseTensionDetail =>
      'Press your feet into the floor, then let your shoulders drop.';

  @override
  String get callTrustedIndividual => 'Trusted individual';

  @override
  String get crisisLine => 'Crisis line';
  @override
  String get deferredAnalysisTitle => 'Crisis analysis';

  @override
  String get stepSituationTitle => 'Situation';

  @override
  String get stepSituationQuestion =>
      'What happened?';

  @override
  String get stepThoughtsTitle => 'Thoughts';

  @override
  String get stepThoughtsQuestion => 'What did you think?';

  @override
  String get stepFeelingsTitle => 'Feelings';

  @override
  String get stepFeelingsQuestion =>
      'How did you feel?';

  @override
  String get stepBehaviorTitle => 'Behavior';

  @override
  String get stepBehaviorQuestion =>
      'What actions did you take?';

  @override
  String get stepConsequencesTitle => 'Consequences';

  @override
  String get stepConsequencesQuestion =>
      'Short-term? Long-term?';

  @override
  String get analysisInputHint => 'Enter here...';

  @override
  String get previousDayTooltip => 'Previous day';

  @override
  String get nextDayTooltip => 'Next day';

  @override
  String get languageSection => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageEn => 'English';

  @override
  String get languageDe => 'Deutsch';
  @override
  String get themeSystemRegular => 'Follow system (regular)';
  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';
  @override
  String get dayCycleTitle => 'Your day cycle';

  @override
  String get dayCycleSubtitle =>
      'Choose when your 24-hour day begins. The tension curve will adjust accordingly.';

  @override
  String get saveDayCycle => 'Save day cycle';
  @override
  String get hintBehavior => 'e.g. Self-harm';

  @override
  String get hintSkill => 'e.g. Thought stopping';

  @override
  String get crisisSafetySection => 'Crisis safety';

  @override
  String get curveLockSection => 'Curve lock';

  @override
  String get curveLockSubtitle =>
      'Protects past days from accidental edits.';

  @override
  String get curveLockAllOff => 'Lock nothing';

  @override
  String get curveLockAllOffDesc => 'Does not lock any days.';

  @override
  String get curveLockOnIfEntry => 'Past days with entries';

  @override
  String get curveLockOnIfEntryDesc =>
      'Locks past days that have at least one entry.';

  @override
  String get curveLockAllOn => 'Past days';

  @override
  String get curveLockAllOnDesc =>
      'Locks all past days.';

  @override
  String get curveLockLockedTooltip => 'Tap to unlock';

  @override
  String get curveLockUnlockedTooltip =>
      'Tap to lock';

  @override
  String get curveLockOpenTooltip => 'Unlocked';

  @override
  String get goalsLockSection => 'Goals lock';

  @override
  String get goalsLockSubtitle =>
      'Protects past goals from accidental edits.';

  @override
  String get goalsLockStrict => 'Past days & weeks';

  @override
  String get goalsLockStrictDesc =>
      'Locks all past daily and weekly goals.';

  @override
  String get goalsLockEmptyUnlocked => 'Filled past days & weeks';

  @override
  String get goalsLockEmptyUnlockedDesc =>
      'Locks all past daily and weekly goals with entries.';

  @override
  String get goalsLockPastWeeksOnly => 'Other weeks';

  @override
  String get goalsLockPastWeeksOnlyDesc =>
      'Locks all goals outside the current week.';

  @override
  String get goalsLockPastWeeksEmptyUnlocked => 'Filled other weeks';

  @override
  String get goalsLockPastWeeksEmptyUnlockedDesc =>
      'Locks all filled goals outside the current week.';

  @override
  String get goalsLockAllOff => 'Lock nothing';

  @override
  String get goalsLockAllOffDesc => 'Does not lock any goals.';

  @override
  String get logLockSection => 'Log lock';

  @override
  String get logLockSubtitle =>
      'Protects past logs from accidental edits.';

  @override
  String get logLockPastDays => 'All past days';

  @override
  String get logLockPastDaysDesc => 'Locks all past daily logs.';

  @override
  String get logLockAllOff => 'Lock nothing';

  @override
  String get logLockAllOffDesc => 'Does not lock any daily logs.';

  @override
  String get lockPageLockedTooltip => 'Tap to unlock';

  @override
  String get lockPageUnlockedTooltip => 'Tap to lock';

  @override
  String get lockPageOpenTooltip => 'Unlocked';

  @override
  String get popupRecencyWindow => 'Time window for skills popup';

  @override
  String get minutesUnit => 'min';

  @override
  String get showContactsSwitch =>
      'Show buttons for trusted individual and crisis hotline';

  @override
  String get trustedContactNumberLabel => 'Trusted individual number';

  @override
  String get crisisHotlineNumberLabel => 'Crisis hotline number';

  @override
  String get notSetLabel => 'Not set';

  @override
  String defaultNumberHint(String number) => 'Default: $number';

  @override
  String get phoneNumberHint => 'Enter phone number';

  @override
  String get clearAction => 'Clear';

  @override
  String numberCopiedSnackbar(String number) =>
      'Copied $number to clipboard';

  @override
  String get exportBackup => 'Export backup';

  @override
  String get restoreBackup => 'Restore backup';

  @override
  String get privateByDesignTitle => 'Privacy notice';

  @override
  String get privateByDesignBody =>
      'Your settings and data are stored only in the local database. No connection to external servers is made.';

  @override
  String get backupPasswordTitle => 'Backup password';

  @override
  String get backupPasswordHint => 'Required to encrypt or restore your backup.';

  @override
  String backupSaved(String path) => 'Encrypted backup saved to $path';

  @override
  String backupFailed(String error) => 'Backup failed: $error';

  @override
  String get backupRestored =>
      'Backup restored. Restart logbook to refresh entries.';

  @override
  String get backupRestoreFailed =>
      'Could not restore that backup. Check the password and file.';

  @override
  String get notificationsUnavailableLinux =>
      'Recurring notifications are not available on this device.';

  @override
  String get notificationsUnavailable =>
      'Notifications are unavailable on this device.';

  // Layout customization in setup
  @override
  String get layoutCustomizationTitle => 'Protocol layout & items';

  @override
  String get customizeLayoutButton => 'Customize layout';
  @override
  String get resetLayoutConfirm =>
      'Reset all fields and sections to standard DBT protocol?';

  @override
  String get addField => 'Add custom field';

  @override
  String get fieldTitle => 'Field name';

  @override
  String get fieldType => 'Field type';

  @override
  String get typeText => 'Free text';

  @override
  String get typeScale => 'Scale slider';

  @override
  String get typeToggle => 'Yes/No selection';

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
  String get scaleStepValuesSubtitle =>
      'Describe what each number means (Optional):';

  @override
  String get colorPositiveGreen => 'Green';

  @override
  String get colorDefault => 'Default';

  @override
  String get colorAmber => 'Yellow / Warning';

  @override
  String get colorCoral => 'Coral / Critical';

  @override
  String get nextStep => 'Next';
  @override
  String get substantiveMeaningHint => 'Enter meaning...';

  // PDF Export
  @override
  String get pdfWeeklyProtocolTitle => 'Weekly Protocol';

  @override
  String pdfWeekOf(int day, int month, int year) =>
      'Week of $day.$month.$year';
  @override
  String get pdfMostPleasantWeek => 'Most pleasant event of the week:';

  @override
  String get pdfMostUnpleasantWeek => 'Most unpleasant event of the week:';

  @override
  String get pdfTensionCurveTitle => 'Tension Curve';

  @override
  String get pdfTensionScaleLabel => 'Tension 1 - 10';

  @override
  String pdfHourlyPointsLogged(int count) =>
      '$count ${count == 1 ? 'tension point' : ' tension points'} logged.';

  @override
  String get pdfNoPointsLogged => 'No tension points logged.';

  @override
  String get pdfDayCycle => 'Day cycle';

  @override
  String get editItem => 'Edit item';

  @override
  String get globalSettingsTitle => 'Global Settings';

  @override
  String get goalsSettingsTitle => 'Goal Settings';

  @override
  String get curveSettingsTitle => 'Curve Settings';

  @override
  String get logSettingsTitle => 'Log Settings';

  @override
  String get reviewSettingsTitle => 'Review Settings';

  @override
  String get notificationsSectionTitle => 'Notifications';
  @override
  String get addNotification => 'Add reminder';

  @override
  String get noNotificationsConfigured =>
      'No reminders set.';

  @override
  String get deleteNotificationTooltip => 'Delete reminder';
  @override
  String get backupSectionTitle => 'Backup & Export';

  @override
  String get backupSectionSubtitle =>
      'Create an encrypted backup of your data or restore an existing one.';

  @override
  String get archiveSkillTooltip => 'Archive skill';

  @override
  String get favoritedCannotBeArchivedTooltip =>
      'Skills in your chain cannot be archived.';

  @override
  String skillArchivedSnackbar(String name) => 'Skill "$name" archived.';

  @override
  String get undo => 'Undo';

  @override
  String get reset => 'Reset';

  @override
  String get notRecorded => '';

  @override
  String get jumpToToday => 'Today';

  @override
  String get nowButton => 'Now';

  @override
  String editCrisisAnalysis(String hourLabel) => 'Edit analysis ($hourLabel)';

  @override
  String get searchSkillsHint => 'Search skills...';

  @override
  String get noMatchingSkills => 'No matching skills found.';

  @override
  String get startSkillChain => 'Start chain';

  @override
  String skillChainStepOf(int step, int total) => 'Step $step of $total';

  @override
  String get openSkillGuide => 'Open guide';

  @override
  String get previousStep => 'Previous';

  @override
  String get done => 'Done';

  @override
  String get openPdfAction => 'Open';
  @override
  String get dailyGoalTab => 'Goal';

  @override
  String get dailyGoalHeader => 'Daily goal';
  @override
  String dailyGoalHint(String weekday) => 'Daily goal for $weekday';

  @override
  String get dailyGoalAchievedLabel => 'Daily goal achieved?';
  @override
  String get dailyGoalNotSet => 'No daily goal set.';

  @override
  String get defaultTabTitle => 'Default launch tab';

  @override
  String remindersActiveSummary(int count) =>
      '$count ${count == 1 ? 'reminder' : 'reminders'} active';

  @override
  String get goalNotificationsSubtitle =>
      'Remind you to set your daily goal.';

  @override
  String get curveNotificationsSubtitle =>
      'Remind you to log your current tension level.';

  @override
  String get logNotificationsSubtitle =>
      'Remind you to complete your daily log and review your daily goal.';

  @override
  String get notificationLogTitle => 'Daily Log';

  @override
  String get notificationLogBody =>
      'Remember to fill out your daily log and review your daily goal.';

  @override
  String get notificationLogChannelName => 'Daily log check-ins';

  @override
  String get notificationLogChannelDescription =>
      'Reminders to fill out your daily log.';

  @override
  String get notificationCurveTitle => 'Tension Curve';

  @override
  String get notificationCurveBody => 'How high is your tension right now?';

  @override
  String get notificationCurveChannelName => 'Tension curve check-ins';

  @override
  String get notificationCurveChannelDescription =>
      'Reminders to log your current tension level.';

  @override
  String get notificationGoalTitle => 'Set daily goal';

  @override
  String get notificationGoalBody =>
      'What would you like to achieve or put into practice today?';

  @override
  String get notificationGoalChannelName => 'Daily goal';

  @override
  String get notificationGoalChannelDescription =>
      'Reminders to set your daily goal.';

  @override
  String get unitLabel => 'Unit (optional)';

  @override
  String get unitHint => 'e.g. ml, kg, \$';

  @override
  String get unitPrefixLabel => 'Display unit before value (e.g. \$400)';

  @override
  String get numberRangeLabel => 'Number range (optional)';

  @override
  String get placeholderTextLabel => 'Placeholder text (optional)';

  @override
  String get placeholderTextHint => 'e.g. What happened?';

  @override
  String get numberMinLabel => 'Min';

  @override
  String get numberMaxLabel => 'Max';

  @override
  String get unitPreLabel => 'pre';

  @override
  String get unitPostLabel => 'post';

  @override
  String get numberStepsLabel => 'Quick +/- buttons (optional)';

  @override
  String get numberStepsHint => 'e.g. -100, -10, 10, 100';

  @override
  String get invalidNumberRange =>
      'Please enter valid integers with minimum < maximum.';

  @override
  String get invalidNumberSteps =>
      'Quick buttons must be comma-separated non-zero integers (e.g. -10, 10).';

  @override
  String get invalidPhoneNumber =>
      'Please enter a valid phone number (at least 3 digits).';

  @override
  String get userNameLabel => 'Name';

  @override
  String get userNameHint => 'Enter your name (optional)';

  @override
  String get weeklyGoalHeader => 'Weekly goals';

  @override
  String weeklyGoalHint(int index) => 'Weekly goal $index';

  @override
  String get weeklyGoalsNotSet => 'No weekly goals set.';

  @override
  String get pdfGoalsAndNotesTitle => 'Weekly & Daily Goals';

  @override
  String get pdfTherapistNotesLabel => 'Therapist Notes';

  @override
  String get pdfBezugspflegeNotesLabel => 'Bezugspflege Notes';

  @override
  String get pdfGoalColumnLabel => 'Goal';

  @override
  String get pdfStatusColumnLabel => 'Status';

  @override
  String get allowPartialToggleLabel => 'Allow partial (~) option';

  @override
  String get allowPartialThoughtLabel =>
      'Allow partial (~) for “Thought of it”';

  @override
  String get allowPartialActionLabel => 'Allow partial (~) for “Action taken”';

  @override
  String get lastWeekGoalsTitle => 'Last Week';

  @override
  String get mostSelfEfficaciousWeekLabel =>
      'Self-efficacious moment of the week';

  @override
  String get pdfMostSelfEfficaciousWeek =>
      'Self-efficacious moment of the week:';

  @override
  String weeklyHighlightFor(String title) => '$title (week)';

  @override
  String pdfWeeklyHighlightFor(String title) => '$title (week):';

  @override
  String get weeklyHighlightTitleLabel => 'Weekly highlight title (optional)';

  @override
  String get weeklyHighlightTitleHint => 'e.g. Best moment of the week';

  @override
  String get deleteCustomItemTitle => 'Delete category permanently?';

  @override
  String deleteCustomItemConfirm(String title) =>
      'Permanently delete "$title"? This cannot be undone.';

  @override
  String get deleteAction => 'Delete';

  @override
  String get dailyEntriesLabel => 'Daily entries';

  @override
  String get reviewBehaviorSection => 'Display & behavior';

  @override
  String get reviewCollapseIncompleteGoals =>
      'Start weekly goals collapsed during current week';

  @override
  String get reviewCollapseIncompleteEvents =>
      'Start events of the week collapsed during current week';

  @override
  String get reviewShowDailyGoals => 'Show daily goals under weekly goals';

  @override
  String get reviewShowDailyEntries =>
      'Show daily entries under events of the week';

  @override
  String get customizeReviewLayoutTitle => 'Customize review';

  @override
  String get reviewCrisisSummaryTitle => 'Weekly crisis analyses';

  @override
  String get reviewSkillsBehaviorTitle => 'Skills & behavior';

  @override
  String get reviewCompletenessTitle => 'Weekly completeness';

  @override
  String get reviewDaysSinceTitle => 'Days since problem behavior';

  @override
  String reviewDaysSinceLabel(String behavior) =>
      'Days without $behavior';

  @override
  String get reviewSelectBehaviorLabel => 'Select problem behavior';

  @override
  String get reviewNoBehaviorActionYet => 'No action recorded yet';

  @override
  String get review28DaysSubtitle => 'Last 4 weeks (28 days)';

  @override
  String get reviewCurveLabel => 'Curve';

  @override
  String get reviewLogLabel => 'Log';

  @override
  String get reviewThoughtDays => 'Thought of';

  @override
  String get reviewTriedDays => 'Tried';

  @override
  String get reviewAvgHelpfulness => 'Avg tried';

  @override
  String get reviewAvgUrge => 'Avg urge';

  @override
  String get reviewActionDays => 'Action';
}
