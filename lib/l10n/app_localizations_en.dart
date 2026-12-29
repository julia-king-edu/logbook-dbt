// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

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
  String get dailyGoalTab => 'Goal';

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
  String get previousStep => 'Previous';

  @override
  String get done => 'Done';

  @override
  String get nextStep => 'Next';

  @override
  String get export => 'Export';

  @override
  String get save => 'Save';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get delete => 'Delete';

  @override
  String get deleteAction => 'Delete';

  @override
  String get clearAction => 'Clear';

  @override
  String get archive => 'Archive';

  @override
  String get unarchive => 'Unarchive';

  @override
  String get archivedHeader => 'Archived';

  @override
  String get undo => 'Undo';

  @override
  String get reset => 'Reset';

  @override
  String get noItems => 'No items';

  @override
  String get notRecorded => '';

  @override
  String get previousDayTooltip => 'Previous day';

  @override
  String get nextDayTooltip => 'Next day';

  @override
  String get jumpToToday => 'Today';

  @override
  String get nowButton => 'Now';

  @override
  String get lockPageLockedTooltip => 'Tap to unlock';

  @override
  String get lockPageUnlockedTooltip => 'Tap to lock';

  @override
  String get lockPageOpenTooltip => 'Unlocked';

  @override
  String get pressBackAgainToExit => 'Press back again to close the app';

  @override
  String get tensionLabel => 'Tension';

  @override
  String pointsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return '$_temp0';
  }

  @override
  String get curveLegendTension => 'Tension';

  @override
  String get curveLegendNotAnalyzed => 'Undefined';

  @override
  String get curveLegendHighTension => 'Tension';

  @override
  String get curveLegendDissociation => 'Dissociation';

  @override
  String get highTensionBanner =>
      'You are or were recently in high tension. Use skills before completing the analysis.';

  @override
  String get groundButton => 'Open skill kit';

  @override
  String tensionCrisisRecorded(int tension, String time) {
    return 'A tension level of $tension/10 was logged at $time. The analysis can be completed now or later.';
  }

  @override
  String analyzeCrisisPoint(String time) {
    return 'Analyze event at $time';
  }

  @override
  String editCrisisAnalysis(String hourLabel) {
    return 'Edit analysis ($hourLabel)';
  }

  @override
  String analyzeDissociationAt(String time) {
    return 'Analyze dissociation at $time';
  }

  @override
  String editDissociationAt(String time) {
    return 'Edit dissociation at $time';
  }

  @override
  String get analysisTypeChooserTitle => 'Choose analysis type';

  @override
  String get analysisTypeGeneralTitle => 'General questionnaire';

  @override
  String get analysisTypeGeneralSubtitle =>
      'Situation, thoughts, feelings, behavior, consequences';

  @override
  String get analysisTypeDissociationTitle => 'Dissociation diary';

  @override
  String get analysisTypeDissociationSubtitle =>
      'Symptoms, triggers, vulnerability, early warning signs, skills, consequences';

  @override
  String get deferredAnalysisTitle => 'Crisis analysis';

  @override
  String deferredAnalysisTrigger(String time, int tension) {
    return 'High tension at $time ($tension/10).';
  }

  @override
  String get stepSituationTitle => 'Situation';

  @override
  String get stepSituationQuestion => 'What happened?';

  @override
  String get stepThoughtsTitle => 'Thoughts';

  @override
  String get stepThoughtsQuestion => 'What did you think?';

  @override
  String get stepFeelingsTitle => 'Feelings';

  @override
  String get stepFeelingsQuestion => 'How did you feel?';

  @override
  String get stepBehaviorTitle => 'Behavior';

  @override
  String get stepBehaviorQuestion => 'What actions did you take?';

  @override
  String get stepConsequencesTitle => 'Consequences';

  @override
  String get stepConsequencesQuestion => 'Short-term? Long-term?';

  @override
  String get analysisInputHint => 'Enter here...';

  @override
  String get dissociationHeader => 'Dissociation Analysis';

  @override
  String dissociationTrigger(String time) {
    return 'Dissociation at $time';
  }

  @override
  String dissociationIntensityLabel(int level) {
    return 'Intensity $level/10';
  }

  @override
  String get dissociationSymptomsTitle => 'Dissociative symptoms';

  @override
  String get dissociationSymptomsHint =>
      'e.g. derealization, depersonalization, tunnel vision, numbness…';

  @override
  String get dissociationTriggersTitle => 'Triggers';

  @override
  String get dissociationTriggersHint => 'What triggered the dissociation?';

  @override
  String get dissociationVulnerabilityEarlyTitle =>
      'Vulnerability & early signs';

  @override
  String get dissociationVulnerabilityLabel => 'General vulnerability factors';

  @override
  String get dissociationVulnerabilityHint =>
      'e.g. little sleep, low energy, unprocessed feelings…';

  @override
  String get dissociationEarlyWarningsLabel => 'Early warning signs';

  @override
  String get dissociationEarlyWarningsHint =>
      'e.g. narrowing vision, trouble understanding speech, numbing…';

  @override
  String get dissociationSkillsTriedTitle => 'Skills tried?';

  @override
  String get dissociationSkillsTriedHint => 'Which skills did you try?';

  @override
  String get dissociationSkillsHelpfulLabel => 'Were the skills helpful?';

  @override
  String get weeklyGoalHeader => 'Weekly goals';

  @override
  String weeklyGoalHint(int index) {
    return 'Weekly goal $index';
  }

  @override
  String get weeklyGoalsNotSet => 'No weekly goals set.';

  @override
  String get lastWeekGoalsTitle => 'Last Week';

  @override
  String get dailyGoalHeader => 'Daily goal';

  @override
  String dailyGoalHint(String weekday) {
    return 'Daily goal for $weekday';
  }

  @override
  String get dailyGoalAchievedLabel => 'Daily goal achieved?';

  @override
  String get dailyGoalNotSet => 'No daily goal set.';

  @override
  String get whatHappenedHeader => 'Daily reflection';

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

  @override
  String get symptomsHeader => 'Symptoms';

  @override
  String get distressLabel => 'Distress';

  @override
  String get distressScale => '0 = none – 5 = very high';

  @override
  String get selfCompassionLabel => 'Self-compassion';

  @override
  String get suicidalIdeationLabel => 'Suicidal ideation';

  @override
  String suicidalIdeationWarning(int score) {
    return 'Your suicidal ideation score is $score/6. Please consider seeking support. You do not have to fill out the rest of the log right now.';
  }

  @override
  String get dissociationLabel => 'Dissociative symptoms';

  @override
  String get dissociationScale => '0 = none – 5 = very severe';

  @override
  String get sleepQualityLabel => 'Sleep quality';

  @override
  String get sleepQualityScale => '0 = not restful – 5 = excellent';

  @override
  String get newWaysHeader => 'New ways';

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

  @override
  String get problemBehaviorHeader => 'Problem behavior';

  @override
  String get urgeLabel => 'Urge';

  @override
  String get actionTakenLabel => 'Action taken';

  @override
  String get dailyProtocolSectionHeader => 'Influences';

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

  @override
  String get weeklyEventsSection => 'Events of the week';

  @override
  String get mostPleasantWeekLabel => 'Most pleasant event of the week';

  @override
  String get mostUnpleasantWeekLabel => 'Most unpleasant event of the week';

  @override
  String get mostSelfEfficaciousWeekLabel =>
      'Self-efficacious moment of the week';

  @override
  String weeklyHighlightFor(String title) {
    return '$title (week)';
  }

  @override
  String get selectFromWeek => 'Choose from this week\'s entries...';

  @override
  String get customEntryOption => 'Custom / free text...';

  @override
  String get openEmergencyKit => 'Open emergency skill kit';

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
  String get searchSkillsHint => 'Search skills...';

  @override
  String get noMatchingSkills => 'No matching skills found.';

  @override
  String get startSkillChain => 'Start chain';

  @override
  String skillChainStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get openSkillGuide => 'Open guide';

  @override
  String get archiveSkillTooltip => 'Archive skill';

  @override
  String get favoritedCannotBeArchivedTooltip =>
      'Skills in your chain cannot be archived.';

  @override
  String skillArchivedSnackbar(String name) {
    return 'Skill \"$name\" archived.';
  }

  @override
  String get weeklyMatrixSection => 'Weekly table';

  @override
  String get matrixMetric => '';

  @override
  String get tensionPatternsSection => 'Tension pattern';

  @override
  String get currentWeekLabel => 'Current week';

  @override
  String get previousWeekLabel => 'Previous week';

  @override
  String get reviewHighTensionThreshold => 'High tension (≥ 7)';

  @override
  String get dailyEntriesLabel => 'Daily entries';

  @override
  String get reviewCrisisSummaryTitle => 'Weekly crisis analyses';

  @override
  String get reviewDissociationSummaryTitle => 'Dissociation diary';

  @override
  String get seeDissociationDiary => 'see dissociation diary';

  @override
  String get reviewSkillsBehaviorTitle => 'Skills & behavior';

  @override
  String get reviewCompletenessTitle => 'Weekly completeness';

  @override
  String get reviewDaysSinceTitle => 'Days since problem behavior';

  @override
  String reviewDaysSinceLabel(String behavior) {
    return 'Days without $behavior';
  }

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

  @override
  String get exportVectorPdfTooltip =>
      'Export weekly protocol and tension curves as PDF';

  @override
  String reviewPdfSaved(String path) {
    return 'Review PDF saved to $path';
  }

  @override
  String get openPdfAction => 'Open';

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
  String get defaultTabTitle => 'Default launch tab';

  @override
  String get userNameLabel => 'Name';

  @override
  String get userNameHint => 'Enter your name (optional)';

  @override
  String get dayCycleTitle => 'Your day cycle';

  @override
  String get dayCycleSubtitle =>
      'Choose when your 24-hour day begins. The tension curve will adjust accordingly.';

  @override
  String get saveDayCycle => 'Save day cycle';

  @override
  String get weekStartTitle => 'Week start day';

  @override
  String get weekStartDialogTitle => 'First day of the week';

  @override
  String get weekStartShiftTitle => 'Shift existing weekly data?';

  @override
  String weekStartShiftBody(String startDay, String endDay) {
    return 'Choose whether to shift existing weekly goals backwards or forwards to the new $startDay – $endDay weeks. Weekly highlights automatically stay with the week containing their logged day.';
  }

  @override
  String weekStartShiftBackward(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return 'Backwards (-$days $_temp0)';
  }

  @override
  String weekStartShiftForward(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return 'Forwards (+$days $_temp0)';
  }

  @override
  String get showTensionDotNumbersLabel => 'Show numbers on tension points';

  @override
  String get showDissociationDiaryLabel => 'Enable dissociation features';

  @override
  String get showDissociationDiarySubtitle =>
      'Enables the dissociation diary, anti-dissociation skill chain, dissociation skills tab, and the relvant pages in the PDF export.';

  @override
  String get curveLockSection => 'Curve lock';

  @override
  String get curveLockSubtitle => 'Protects past days from accidental edits.';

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
  String get curveLockAllOnDesc => 'Locks all past days.';

  @override
  String get curveLockLockedTooltip => 'Tap to unlock';

  @override
  String get curveLockUnlockedTooltip => 'Tap to lock';

  @override
  String get curveLockOpenTooltip => 'Unlocked';

  @override
  String get goalsLockSection => 'Goals lock';

  @override
  String get goalsLockSubtitle => 'Protects past goals from accidental edits.';

  @override
  String get goalsLockStrict => 'Past days & weeks';

  @override
  String get goalsLockStrictDesc => 'Locks all past daily and weekly goals.';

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
  String get logLockSubtitle => 'Protects past logs from accidental edits.';

  @override
  String get logLockPastDays => 'All past days';

  @override
  String get logLockPastDaysDesc => 'Locks all past daily logs.';

  @override
  String get logLockAllOff => 'Lock nothing';

  @override
  String get logLockAllOffDesc => 'Does not lock any daily logs.';

  @override
  String get allowPartialToggleLabel => 'Allow partial (~) option';

  @override
  String get allowPartialThoughtLabel =>
      'Allow partial (~) for “Thought of it”';

  @override
  String get allowPartialActionLabel => 'Allow partial (~) for “Action taken”';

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
  String get editItem => 'Edit item';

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
  String get hintBehavior => 'e.g. Self-harm';

  @override
  String get hintSkill => 'e.g. Thought stopping';

  @override
  String get weeklyHighlightTitleLabel => 'Weekly highlight title (optional)';

  @override
  String get weeklyHighlightTitleHint => 'e.g. Best moment of the week';

  @override
  String get deleteCustomItemTitle => 'Delete category permanently?';

  @override
  String deleteCustomItemConfirm(String title) {
    return 'Permanently delete \"$title\"? This cannot be undone.';
  }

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
  String get substantiveMeaningHint => 'Enter meaning...';

  @override
  String get unitLabel => 'Unit (optional)';

  @override
  String get unitHint => 'e.g. ml, kg, \$';

  @override
  String get unitPrefixLabel => 'Display unit before value (e.g. \$400)';

  @override
  String get unitPreLabel => 'pre';

  @override
  String get unitPostLabel => 'post';

  @override
  String get numberRangeLabel => 'Number range (optional)';

  @override
  String get numberMinLabel => 'Min';

  @override
  String get numberMaxLabel => 'Max';

  @override
  String get invalidNumberRange =>
      'Please enter valid integers with minimum < maximum.';

  @override
  String get placeholderTextLabel => 'Placeholder text (optional)';

  @override
  String get placeholderTextHint => 'e.g. What happened?';

  @override
  String get numberStepsLabel => 'Quick +/- buttons (optional)';

  @override
  String get numberStepsHint => 'e.g. -100, -10, 10, 100';

  @override
  String get invalidNumberSteps =>
      'Quick buttons must be comma-separated non-zero integers (e.g. -10, 10).';

  @override
  String get customizeReviewLayoutTitle => 'Customize review';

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
  String get notificationsSectionTitle => 'Notifications';

  @override
  String get addNotification => 'Add reminder';

  @override
  String get noNotificationsConfigured => 'No reminders set.';

  @override
  String get deleteNotificationTooltip => 'Delete reminder';

  @override
  String remindersActiveSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reminders active',
      one: '1 reminder active',
    );
    return '$_temp0';
  }

  @override
  String get goalNotificationsSubtitle => 'Remind you to set your daily goal.';

  @override
  String get curveNotificationsSubtitle =>
      'Remind you to log your current tension level.';

  @override
  String get logNotificationsSubtitle =>
      'Remind you to complete your daily log and review your daily goal.';

  @override
  String get notificationsUnavailableLinux =>
      'Recurring notifications are not available on this device.';

  @override
  String get notificationsUnavailable =>
      'Notifications are unavailable on this device.';

  @override
  String get crisisSafetySection => 'Crisis safety';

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
  String defaultNumberHint(String number) {
    return 'Default: $number';
  }

  @override
  String get phoneNumberHint => 'Enter phone number';

  @override
  String get invalidPhoneNumber =>
      'Please enter a valid phone number (at least 3 digits).';

  @override
  String numberCopiedSnackbar(String number) {
    return 'Copied $number to clipboard';
  }

  @override
  String get backupSectionTitle => 'Backup & Export';

  @override
  String get backupSectionSubtitle =>
      'Create an encrypted backup of your data or restore an existing one.';

  @override
  String get exportBackup => 'Export backup';

  @override
  String get restoreBackup => 'Restore backup';

  @override
  String get backupPasswordTitle => 'Backup password';

  @override
  String get backupPasswordHint =>
      'Required to encrypt or restore your backup.';

  @override
  String backupSaved(String path) {
    return 'Encrypted backup saved to $path';
  }

  @override
  String backupFailed(String error) {
    return 'Backup failed: $error';
  }

  @override
  String get backupRestored =>
      'Backup restored. Restart logbook to refresh entries.';

  @override
  String get backupRestoreFailed =>
      'Could not restore that backup. Check the password and file.';

  @override
  String get privateByDesignTitle => 'Privacy notice';

  @override
  String get privateByDesignBody =>
      'Your settings and data are stored only in the local database. No connection to external servers is made.';

  @override
  String get privacyPolicyLinkLabel => 'Read full privacy policy';

  @override
  String get medicalDisclaimerTitle => 'Not a medical device';

  @override
  String get medicalDisclaimerBody =>
      'Logbook is a personal self-tracking companion for DBT therapy. It is not a medical device and does not replace professional medical, psychological, or emergency care.';

  @override
  String get pdfWeeklyProtocolTitle => 'Weekly Protocol';

  @override
  String pdfWeekOf(int day, int month, int year) {
    return 'Week of $day.$month.$year';
  }

  @override
  String get pdfMostPleasantWeek => 'Most pleasant event of the week:';

  @override
  String get pdfMostUnpleasantWeek => 'Most unpleasant event of the week:';

  @override
  String get pdfMostSelfEfficaciousWeek =>
      'Self-efficacious moment of the week:';

  @override
  String pdfWeeklyHighlightFor(String title) {
    return '$title (week):';
  }

  @override
  String get pdfTensionCurveTitle => 'Tension Curve';

  @override
  String get pdfTensionScaleLabel => 'Tension 1 - 10';

  @override
  String pdfHourlyPointsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tension points logged.',
      one: '1 tension point logged.',
    );
    return '$_temp0';
  }

  @override
  String get pdfNoPointsLogged => 'No tension points logged.';

  @override
  String get pdfDayCycle => 'Day cycle';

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
  String get pdfDissociationTitle => 'Dissociation Diary';

  @override
  String get pdfColDateTime => 'Date/Time';

  @override
  String get pdfColSymptoms => 'Dissociative symptoms';

  @override
  String get pdfColIntensity => 'Intensity 1 - 10';

  @override
  String get pdfColVulnerability => 'General vulnerability';

  @override
  String get pdfColTriggers => 'Triggers';

  @override
  String get pdfColEarlyWarnings => 'Early warning signs';

  @override
  String get pdfColConsequences => 'Consequences';

  @override
  String get pdfColSkillsHelpful => 'Skills tried?\nHow helpful?';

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
  String get skillsChainTitle => 'Skill Chain';

  @override
  String get skillsChainHighStressTitle => 'High-Stress Chain';

  @override
  String get skillsChainDissociationTitle => 'Anti-Dissociation Chain';

  @override
  String get skillsTabHighTension => 'High Tension';

  @override
  String get skillsTabDissociation => 'Dissociation';

  @override
  String get skillsCustomDeleteBlockedInOtherChain =>
      'Cannot delete: used in the other tab’s skill chain.';

  @override
  String skillsCustomDeleteOtherTabWarning(String name) {
    return '“$name” is still active in the other tab. Deleting it will remove it from both tabs.';
  }

  @override
  String get skillsChainSubtitle => 'Tap a skill to open instructions.';

  @override
  String get skillsChainEmergencySubtitle =>
      'Tap a skill to open instructions:';

  @override
  String get skillsSwipeToSwitchChainHint =>
      'Swipe left or right to switch chain';

  @override
  String get skillsCrisisCategoryTitle => 'High-Stress (> 70%)';

  @override
  String get skillsCrisisCategorySubtitle => 'Skills for acute high tension';

  @override
  String get skillsStressToleranceCategoryTitle => 'Crisis Coping';

  @override
  String get skillsStressToleranceCategorySubtitle =>
      'Skills for meaningful action in difficult situations';

  @override
  String get skillsEmotionCategoryTitle => 'Emotion Regulation';

  @override
  String get skillsEmotionCategorySubtitle =>
      'Skills for understanding and managing emotions';

  @override
  String get skillsMindfulnessCategoryTitle => 'Mindfulness Exercises';

  @override
  String get skillsMindfulnessCategorySubtitle =>
      'Skills for increasing presence and self-awareness.';

  @override
  String get skillsEmptyCategory =>
      'No active skills in this category. Click [+] to add skills.';

  @override
  String get skillsCustomBadge => 'Custom skill';

  @override
  String get skillsAddSkillTooltip => 'Add skill';

  @override
  String get skillsAssignToChainTooltip => 'Assign to skill chain';

  @override
  String get skillsAssignToHighStressTooltip => 'Assign to high-stress chain';

  @override
  String get skillsAssignToDissociationTooltip =>
      'Assign to anti-dissociation chain';

  @override
  String get skillsAssignSheetTitle => 'Assign to Skill Chain';

  @override
  String get skillsAssignHighStressSheetTitle => 'High-Stress Chain';

  @override
  String get skillsAssignDissociationSheetTitle => 'Anti-Dissociation Chain';

  @override
  String get skillsAssignSelectedPrefix => 'Selected:';

  @override
  String get skillsAssignRecommendation =>
      'Recommendation: Use slots 1–3 for high-stress skills (> 70%) and slots 4–5 (optional) for crisis coping or emotion regulation.';

  @override
  String get skillsAssignDissociationRecommendation =>
      'Assign grounding and sensory skills that help you reconnect when dissociating.';

  @override
  String get skillsSlot1Rec =>
      'Slot 1: High stress (e.g. sensory emergency stop)';

  @override
  String get skillsSlot2Rec =>
      'Slot 2: High stress (e.g. calm body / breathing)';

  @override
  String get skillsSlot3Rec =>
      'Slot 3: High stress (e.g. cognitive distraction / movement)';

  @override
  String get skillsSlot4Rec => 'Slot 4: Crisis coping / emotion regulation';

  @override
  String get skillsSlot5Rec =>
      'Slot 5 (optional): Crisis coping / emotion regulation';

  @override
  String get skillsSlotUnassigned => 'Not yet assigned';

  @override
  String get skillsAddSheetTitle => 'Add Skill';

  @override
  String get skillsFromTemplatesTitle => 'Choose from templates:';

  @override
  String get skillsAllTemplatesAdded =>
      'All predefined skills of this category are already active.';

  @override
  String get skillsCreateCustomButton => 'Create custom skill';

  @override
  String get skillsCreateCustomTitle => 'Create Custom Skill';

  @override
  String get skillsCustomNameLabel => 'Skill name';

  @override
  String get skillsCustomChooseIcon => 'Choose icon:';

  @override
  String get skillsCustomDescLabel => 'Description / Instructions';

  @override
  String get skillsCustomCancelAction => 'Cancel';

  @override
  String get skillsCustomCreateAction => 'Create';

  @override
  String get skillsCustomDeleteAction => 'Delete skill';

  @override
  String get skillsCustomInstructionsTitle => 'Your personal instructions:';

  @override
  String get skillsCustomNoDesc => 'No additional description provided.';

  @override
  String get skillsTimerStartLabel => 'Start timer';

  @override
  String get skillsAddCustomSubSkillButton => 'Add custom option';

  @override
  String get skillsCustomSubSkillTitleLabel => 'Title';

  @override
  String get skillsCustomSubSkillDescLabel => 'Short description';

  @override
  String get skillsCustomSubSkillCategoryLabel => 'Sense / Area';

  @override
  String get skillsCustomSubSkillTimerLabel => 'Timer in seconds (optional)';

  @override
  String get skillsPacedBreathingRhythm => 'Breathing rhythm';

  @override
  String get skillsPacedInhale => 'Inhale...\n(3 sec.)';

  @override
  String get skillsPacedHold => 'Hold...\n(1 sec.)';

  @override
  String get skillsPacedExhale => 'Exhale...\n(5 sec.)';

  @override
  String get skillsPacedPause => 'Pause...\n(1 sec.)';

  @override
  String get skillsPacedReady => 'Ready to\nBreathe';

  @override
  String get skillsPacedStart => 'Start breathing rhythm';

  @override
  String get skillsPacedStop => 'Pause breathing cycle';

  @override
  String get skillsPacedVagusNote =>
      'Prolonged exhalation lowers pulse and blood pressure.';

  @override
  String get skillsWallsitsInstructionsTitle => 'Instructions:';

  @override
  String get skillsWallsitsInstructions =>
      '1. Stand with your back flat against an open wall.\n2. Slide down until your thighs are parallel to the floor (knees at 90°).\n3. Let your arms hang loose (do not rest hands on thighs!).\n4. Hold this posture and focus all attention on the burning sensation in your quadriceps.';

  @override
  String get skillsWallsitsGoal => 'Goal: 60 seconds';

  @override
  String get skillsWallsitsStart => 'Start timer (60s)';

  @override
  String get skillsWallsitsStop => 'Stop timer';

  @override
  String get skillsMathNote => 'Continue the math chain as long as possible.';

  @override
  String get skillsDistractionMathModeTitle => 'Math Chain';

  @override
  String get skillsDistractionWordsModeTitle => 'Word Finding';

  @override
  String get skillsDistractionWordsPrefix =>
      'Find as many words as possible in your head starting with';

  @override
  String get skillsDistractionWordsConnector => 'in the category';

  @override
  String get skillsDistractionWordLetters => 'ABCDEFGHIJKLMNOPQRSTUVWZ';

  @override
  String get skillsDistractionGameModeTitle => 'Mini Runner Game';

  @override
  String get skillsDistractionGameHint => 'Tap “Jump” to jump over blocks.';

  @override
  String get skillsDistractionGameStart => 'Start game';

  @override
  String get skillsDistractionGameJump => 'Jump';

  @override
  String get skillsDistractionGameRestart => 'Restart';

  @override
  String get skillsPmrTenseTitle => 'Tense!';

  @override
  String get skillsPmrReleaseTitle => 'Relax...';

  @override
  String get skillsPmrReadyTitle => 'Get ready for PMR';

  @override
  String get skillsPmrReadyDetail =>
      '5 seconds of maximum tension, followed by 15 seconds of relaxation.';

  @override
  String get skillsPmrStartButton => 'Start exercise';

  @override
  String get skillsPmrCompletedTitle => 'All muscle groups completed!';

  @override
  String get skillsGroundingPrompt => 'Complete the steps one by one:';

  @override
  String get skillsOppositePrompt => 'Which emotion are you feeling right now?';

  @override
  String get skillsEmotionWaveNote =>
      'A current emotional intensity often lasts only about 60 to 90 seconds if you let it flow through your body like a wave without fueling it further with new thoughts. Repeat the exercise if necessary.';

  @override
  String get skillsEmotionWave90s => '90 seconds';

  @override
  String get skillsEmotionWaveStart => 'Ride the wave';

  @override
  String get skillsEmotionWaveStop => 'Stop surfing';

  @override
  String get skillsRadicalAcceptanceFormulaTitle => 'Core Concept:';

  @override
  String get skillsRadicalAcceptanceFormula =>
      '“And this is how it is right now.”';

  @override
  String get skillsRadicalAcceptanceDetail =>
      'Radical acceptance describes an attitude of acceptance toward unchangeable facts and the emotions associated with them.\nIt does not mean approving of or giving up on a situation, but rather that you stop fighting futile battles against unchangeable facts in order to regain your ability to act.';

  @override
  String get skillsWillingHandsTitle => 'Willing Hands';

  @override
  String get skillsWillingHandsDetail =>
      'An accepting turn toward life: stay awake and open, do what is necessary and possible right now, and listen to Wise Mind instead of “forcing your head through a wall”.\n\nRest forearms loosely, turn both palms upward, and let your shoulders drop.';

  @override
  String get skillsHalfSmileTitle => 'Tutorial';

  @override
  String get skillsHalfSmileDetail =>
      'Relax your forehead, chin, neck, and shoulders (briefly tense them and then let them go). Lift the corners of your mouth slightly to form a gentle smile that is barely visible from the outside but clearly felt on the inside.';

  @override
  String get skillsWhatMakesDifferenceIntro =>
      'Consciously check what is different today compared to back then. What differences exist in these areas? Is an old emotional network active?';

  @override
  String get skillsWhatMakesDifferenceTodayHeader => 'Area';

  @override
  String get skillsWhatMakesDifferenceThenHeader =>
      'Difference Question (Today vs. Then)';

  @override
  String get skillsProsConsProblemHeader => 'Problem Behavior';

  @override
  String get skillsProsConsSkillsHeader => 'Using Skills';

  @override
  String get skillsProsConsProsLabel => 'Pros';

  @override
  String get skillsProsConsConsLabel => 'Cons';

  @override
  String get skillsProsConsShortTermLabel => 'Short-term';

  @override
  String get skillsProsConsLongTermLabel => 'Long-term';

  @override
  String get skillsProsConsEmptyHint => 'Add your own points …';

  @override
  String get skillsOldWayTitle => 'Old Way';

  @override
  String get skillsOldWayDetail => 'Self-harm, substances, isolation, blame.';

  @override
  String get skillsNewWayTitle => 'New Way';

  @override
  String get skillsNewWayDetail =>
      'Use skills, self-respect, long-term life goals.';

  @override
  String get skillsPositiveEventsTitle => 'Possible ways to counterbalance';

  @override
  String get skillsWiseMindNote =>
      'Wise Mind is the inner center: The integration of Rational Mind (logic, facts) and Emotion Mind (feelings, urges).';

  @override
  String get skillsWiseMindImpulseTitle => 'Centering impulse:';

  @override
  String get skillsWiseMindImpulse =>
      '“Breathe deeply into your abdomen. In the pause after exhaling, ask yourself: What does my Wise Mind advise me?”';

  @override
  String get skillsWiseMindButton => '60s Stillness & Reflection';

  @override
  String get skillsConnectionTetherTitle =>
      'The Invisible Tether (Relationship Anchor):';

  @override
  String get skillsConnectionTetherDetail =>
      '1. Close your eyes for a moment.\n2. Think of someone (or a pet) who cares about you: A friend, pet, partner, or family member.\n3. Imagine a fine, glowing cord leading from your heart directly to this person.\n4. Notice: This connection does not break just because you are physically apart. You are not alone.';

  @override
  String get skillsJustNoticeNote =>
      'Register pure sensory input without attaching judgments. No descriptions, no judgments.';

  @override
  String get skillsJustNotice2Min => '2 minutes of presence';

  @override
  String get skillsJustNoticeStart => 'Start';

  @override
  String get skillsJustNoticeStop => 'Stop';

  @override
  String get skillsOneMindfullyNote =>
      'Do something with undivided attention. If your mind wanders: notice it without judging and return to the task at hand.';

  @override
  String get skillsOneMindfully3Min => '3 Minutes Focus';

  @override
  String get skillsOneMindfullyStart => 'Start 3-minute focus';

  @override
  String get skillsOneMindfullyStop => 'End focus';

  @override
  String get skillsBodyscanBack => 'Back';

  @override
  String get skillsBodyscanNext => 'Next area';

  @override
  String get skillsBreathAwarenessNote =>
      'Observe your breath. Count after each exhalation: 1, 2, ... up to 20. If distracted, start again at 1.';

  @override
  String get skillsLeavesOnStreamNote =>
      'Imagine a gently flowing woodland stream. Whenever a thought appears, place it on a falling leaf and watch it float downstream.';

  @override
  String get skillsLeavesOnStreamHint => 'Enter a distressing thought...';

  @override
  String get skillsOppositeActionTitle => 'Opposite action';

  @override
  String get skillsActionUrgeTitle => 'Action urge';

  @override
  String get skillsBackToEmotions => 'Back to overview';

  @override
  String get skillsBreathTapCircleHint => 'Tap circle to count breaths';

  @override
  String get skillsEditCustomTitle => 'Edit skill';

  @override
  String get skillsCustomSaveAction => 'Save';

  @override
  String get skillsMathStartBoxInstruction =>
      'Keep this starting number in mind.';

  @override
  String get skillsMathStep1BoxTitle => '– 3';

  @override
  String get skillsMathStep1BoxInstruction => 'Subtract 3';

  @override
  String get skillsMathStep2BoxTitle => '× 2';

  @override
  String get skillsMathStep2BoxInstruction => 'Multiply by 2';

  @override
  String get skillsMathCycleRepeatInstruction =>
      'Repeat the cycle mentally: – 3, then × 2, then – 3, then × 2 ...';

  @override
  String get skillsMathNewStartNumberButton => 'New start number';

  @override
  String get skillsLeavesEmptyPrompt =>
      'Type a thought above\nto place it on a leaf in the stream.';

  @override
  String get skillsPmrNextGroup => 'Next group';

  @override
  String get skillsPmrBodyPartsTitle => 'Muscle groups in order:';

  @override
  String get skillsRadicalAcceptanceStatementsTitle =>
      'Example statements for radical acceptance:';

  @override
  String get skillsSensoryShowFavoritesOnly => 'Show favorites only';

  @override
  String get skillsSensoryNoFavorites =>
      'No favorite sensory stimuli in this category yet.';

  @override
  String skillsSlotAssignedSnackbar(String name, int slot) {
    return '“$name” was assigned to slot $slot of the skill chain.';
  }

  @override
  String skillsTemplateAddedSnackbar(String name) {
    return '“$name” added.';
  }

  @override
  String skillsCustomCreatedSnackbar(String name) {
    return 'Custom skill “$name” created.';
  }

  @override
  String skillsCustomDeletedSnackbar(String name) {
    return '“$name” removed.';
  }

  @override
  String skillsWallsitsRemaining(int sec) {
    return '$sec seconds';
  }

  @override
  String skillsDistractionMathRule(int sub) {
    return 'Rule: − $sub, then × 2 (continue endlessly in your head)';
  }

  @override
  String skillsDistractionWordsPrompt(String letter, String category) {
    return 'Find as many words as possible in your head starting with “$letter” in: $category';
  }

  @override
  String skillsDistractionGameScore(int score) {
    return 'Score: $score';
  }

  @override
  String skillsDistractionGameBest(int best) {
    return 'All-time best: $best';
  }

  @override
  String skillsDistractionGameOver(int score) {
    return 'Game over! Score: $score';
  }

  @override
  String skillsPmrTenseDetail(int sec) {
    return 'Hold the tension for $sec more seconds!';
  }

  @override
  String skillsPmrReleaseDetail(int sec) {
    return 'Instantly release all tension. Feel the tingling, warmth, and heaviness in your hands and shoulders. Notice for $sec more seconds.';
  }

  @override
  String skillsPmrNextGroupHint(String group) {
    return 'Next group: $group';
  }

  @override
  String skillsEmotionWaveRemaining(int sec) {
    return '$sec seconds';
  }

  @override
  String skillsWiseMindSeconds(int sec) {
    return '$sec s';
  }

  @override
  String skillsJustNoticeSeconds(int sec) {
    return '$sec seconds';
  }

  @override
  String skillsOneMindfullySeconds(int sec) {
    return '$sec seconds';
  }

  @override
  String skillsCustomEditedSnackbar(String name) {
    return 'Skill \"$name\" saved.';
  }

  @override
  String skillsMathStartBoxTitle(int val) {
    return 'Start number: $val';
  }

  @override
  String skillsSensoryShowAll(int count) {
    return 'Show all ($count)';
  }

  @override
  String get skillsSkillNameSensoryStimuli => 'Intense Sensory Stimuli';

  @override
  String get skillsSkillNamePacedBreathing => 'Paced Breathing';

  @override
  String get skillsSkillNameWallsits => 'Physical Activity';

  @override
  String get skillsSkillNameDistractionMath => 'Mental Math';

  @override
  String get skillsSkillNameStopSkill => 'STOP – Ask Wise Mind';

  @override
  String get skillsSkillNamePmr => 'PMR';

  @override
  String get skillsSkillNameGrounding54321 => '5-4-3-2-1';

  @override
  String get skillsSkillNameImproveMoment => 'IMPROVE the Moment';

  @override
  String get skillsSkillNameWhatMakesDifference => 'Then vs. Now';

  @override
  String get skillsSkillNameProsCons => 'Pros & Cons';

  @override
  String get skillsSkillNameProblemSolutionAnalysis => 'Problem & Solution';

  @override
  String get skillsSkillNameOppositeAction => 'Opposite Action';

  @override
  String get skillsSkillNameCheckFacts => 'Check the Facts';

  @override
  String get skillsSkillNameEmotionWave => 'Emotion Surfing';

  @override
  String get skillsSkillNameRadicalAcceptance => 'Radical Acceptance';

  @override
  String get skillsSkillNameWillingness => 'Willingness';

  @override
  String get skillsSkillNameHalfSmile => 'Half-Smile';

  @override
  String get skillsSkillNameFourStepsNewWay => 'Four Steps to the New Way';

  @override
  String get skillsSkillNamePositiveEvents => 'Counter with Positives';

  @override
  String get skillsSkillNameWiseMind => 'Wise Mind Meditation';

  @override
  String get skillsSkillNameConnectionTether => 'Connection Anchor';

  @override
  String get skillsSkillNameJustNotice => 'Just Notice';

  @override
  String get skillsSkillNameDescribeFacts => 'Describe Facts';

  @override
  String get skillsSkillNameOneMindfully => 'One-Mindfully';

  @override
  String get skillsSkillNameBodyscan => 'Body Scan';

  @override
  String get skillsSkillNameBreathAwareness => 'Breath Awareness';

  @override
  String get skillsSkillNameLeavesOnStream => 'Leaves on a Stream';

  @override
  String get skillsSkillDescriptionSensoryStimuli =>
      'Use cold, sour, spicy, scent, touch, or sound stimuli.';

  @override
  String get skillsSkillDescriptionPacedBreathing =>
      'Inhale 3s, hold 1s, exhale 5s, pause 1s.';

  @override
  String get skillsSkillDescriptionWallsits =>
      'Brief flashes of intense movement.';

  @override
  String get skillsSkillDescriptionDistractionMath =>
      'Count down from a random start number in fixed steps.';

  @override
  String get skillsSkillDescriptionStopSkill =>
      'Pause, check tensioncheck old networks or mixed emotions, then ask Wise Mind what you need.';

  @override
  String get skillsSkillDescriptionPmr =>
      'Tense each muscle group for 5s, then release for 15s.';

  @override
  String get skillsSkillDescriptionGrounding54321 =>
      'Name 5 things you see, 4 hear, 3 feel, 2 smell, 1 taste.';

  @override
  String get skillsSkillDescriptionImproveMoment =>
      'Pick one focus: imagery, meaning, relaxation, break, or encouragement.';

  @override
  String get skillsSkillDescriptionWhatMakesDifference =>
      'Compare what you see, hear, and feel today versus in the past.';

  @override
  String get skillsSkillDescriptionProsCons =>
      'List short- and long-term pros and cons of urge vs. skill.';

  @override
  String get skillsSkillDescriptionProblemSolutionAnalysis =>
      'Define the problem, set a goal, list options, pick one step.';

  @override
  String get skillsSkillDescriptionOppositeAction =>
      'Act opposite to the emotion urge (fear, shame, anger, sadness).';

  @override
  String get skillsSkillDescriptionCheckFacts =>
      'Separate observable facts from thoughts and assumptions.';

  @override
  String get skillsSkillDescriptionEmotionWave =>
      'Notice the emotion in your body and stay with it as it rises and fades.';

  @override
  String get skillsSkillDescriptionRadicalAcceptance =>
      'Acknowledge facts as they are without fighting them.';

  @override
  String get skillsSkillDescriptionWillingness =>
      'Stay awake and open to what is needed.';

  @override
  String get skillsSkillDescriptionHalfSmile =>
      'Relax your jaw and face into a gentle slight smile.';

  @override
  String get skillsSkillDescriptionFourStepsNewWay =>
      'Find new ways using the following four steps.';

  @override
  String get skillsSkillDescriptionPositiveEvents =>
      'Do something deliberately pleasant to counterbalance negative stress.';

  @override
  String get skillsSkillDescriptionWiseMind =>
      'Choose and play your own meditation audio file.';

  @override
  String get skillsSkillDescriptionConnectionTether =>
      'Picture an anchor connecting you to a trusted person.';

  @override
  String get skillsSkillDescriptionJustNotice =>
      'Observe raw sensory input without words or judgments.';

  @override
  String get skillsSkillDescriptionDescribeFacts =>
      'State plain observable facts instead of labels or judgments.';

  @override
  String get skillsSkillDescriptionOneMindfully =>
      'Focus all attention on one single activity at a time.';

  @override
  String get skillsSkillDescriptionBodyscan =>
      'Move attention step by step from feet to head.';

  @override
  String get skillsSkillDescriptionBreathAwareness =>
      'Follow your natural breath in and out without changing it.';

  @override
  String get skillsSkillDescriptionLeavesOnStream =>
      'Place each thought on a leaf and watch it float downstream.';

  @override
  String get skillsSkillDescriptionDefault => '';

  @override
  String get skillsSenseTitleEispack => 'Ice pack';

  @override
  String get skillsSenseTitleIgelball => 'Spiky massage ball';

  @override
  String get skillsSenseTitleKaltesWasser => 'Cold water over forearms';

  @override
  String get skillsSenseTitleGummiband => 'Acupressure ring / rubber band';

  @override
  String get skillsSenseTitleCenterShock => 'Sour candy / gum';

  @override
  String get skillsSenseTitleChillibonbon => 'Chili candy / hot sauce';

  @override
  String get skillsSenseTitleZitrone => 'Bite into a fresh lemon';

  @override
  String get skillsSenseTitleFishermans => 'Strong mint candy';

  @override
  String get skillsSenseTitleAmmoniak => 'Ammonia inhalant';

  @override
  String get skillsSenseTitleJapanischesOel => 'Japanese mint oil';

  @override
  String get skillsSenseTitleLavendel => 'Lavender oil';

  @override
  String get skillsSenseTitleKnackfolie => 'Bubble wrap';

  @override
  String get skillsSenseTitleSignalton => 'Sharp chime / tone';

  @override
  String get skillsSenseTitleMeeresrauschen => 'Nature sounds & white noise';

  @override
  String get skillsSenseTitleAugenbewegung => 'Rhythmic Eye Movements';

  @override
  String get skillsSenseTitleOptischeMuster =>
      'Kaleidoscope & contrast patterns';

  @override
  String get skillsSenseTitleHeisserStuhl => 'Wall Sits';

  @override
  String get skillsSenseTitleTreppenlaufen => 'Stair Climbing';

  @override
  String get skillsSenseTitleSeilspringen => 'Jump rope';

  @override
  String get skillsSenseTitleStelleSprinten => 'Sprinting in place';

  @override
  String get skillsSenseTitleLiegestuetze => 'Push-ups';

  @override
  String get skillsSenseTitleKniebeugen => 'Squats';

  @override
  String get skillsSenseTitleTennisball => 'Tennis ball against the wall';

  @override
  String get skillsSenseTitleTanzen => 'Dance to music';

  @override
  String get skillsSenseDescriptionEispack =>
      'Apply a cold pack or immerse face in cold water.';

  @override
  String get skillsSenseDescriptionIgelball =>
      'Squeeze a spiky ball with both hands as firmly as tolerable, or roll it under the soles of your feet.';

  @override
  String get skillsSenseDescriptionKaltesWasser =>
      'Turn the tap to ice cold and hold both forearms and wrists under running water for 30 to 60 seconds.';

  @override
  String get skillsSenseDescriptionGummiband =>
      'Roll an acupressure ring firmly over your fingers or snap a rubber band on your wrist.';

  @override
  String get skillsSenseDescriptionCenterShock =>
      'Chew sour gum or sour candy.';

  @override
  String get skillsSenseDescriptionChillibonbon =>
      'Place a drop of hot sauce or chili candy on your tongue.';

  @override
  String get skillsSenseDescriptionZitrone =>
      'Bite into a freshly sliced lemon.';

  @override
  String get skillsSenseDescriptionFishermans =>
      'Slowly dissolve a eucalyptus candy and feel the cooling sensation when inhaling.';

  @override
  String get skillsSenseDescriptionAmmoniak =>
      'Snap an inhalant ampoule and sniff cautiously. Do not apply directly to mucous membranes.';

  @override
  String get skillsSenseDescriptionJapanischesOel =>
      'Rub a drop of mint oil onto your palms and breathe in deeply with hands in front of your face.';

  @override
  String get skillsSenseDescriptionLavendel =>
      'Inhale strong, herbaceous lavender oil.';

  @override
  String get skillsSenseDescriptionKnackfolie =>
      'Pop bubble wrap with thumb and index finger.';

  @override
  String get skillsSenseDescriptionSignalton =>
      'Listen to a bell, singing bowl, or clear chime and follow the fading vibration to complete silence.';

  @override
  String get skillsSenseDescriptionMeeresrauschen =>
      'Play ocean waves, thunderstorm, or white noise through headphones to block out external sensory overload.';

  @override
  String get skillsSenseDescriptionAugenbewegung =>
      'Without moving your head, move your eyes rhythmically from left to right or from one corner of the ceiling to the opposite one.';

  @override
  String get skillsSenseDescriptionOptischeMuster =>
      'Look at complex geometric mandalas or kaleidoscope patterns and trace the geometric symmetries.';

  @override
  String get skillsSenseDescriptionHeisserStuhl =>
      'Back flat against the wall, knees bent at 90 degrees and hold. Intense muscle sensation in thighs releases high tension.';

  @override
  String get skillsSenseDescriptionTreppenlaufen =>
      'Briskly walk up and down one or two flights of stairs to release high tension and reconnect with your body.';

  @override
  String get skillsSenseDescriptionSeilspringen =>
      'Jump rope briskly for 1–2 minutes (or bounce on the balls of your feet without a rope) to discharge excess stress energy.';

  @override
  String get skillsSenseDescriptionStelleSprinten =>
      'Sprint in place as fast as you can for 30 seconds, lifting your knees high. Engages large muscle groups.';

  @override
  String get skillsSenseDescriptionLiegestuetze =>
      'Classic push-ups, or on your knees / against a wall. Feel your strength and bodily tension.';

  @override
  String get skillsSenseDescriptionKniebeugen =>
      'Perform brisk or held squats. Strengthens leg muscles and brings your attention back into your body.';

  @override
  String get skillsSenseDescriptionTennisball =>
      'Lean your back against the wall, feet at a right angle, place a tennis ball behind your back, and roll it up and down.';

  @override
  String get skillsSenseDescriptionTanzen =>
      'Dance energetically to rhythmic music (e.g. flamenco or your favorite upbeat song).';

  @override
  String get skillsSenseDescriptionDefault => '';

  @override
  String get skillsSenseSafetyWarningEispack =>
      'Important: Never apply a cold pack directly to bare skin without a cloth (or only with great care) to prevent frostbite!';

  @override
  String get skillsSenseSafetyWarningAmmoniak =>
      'Use only while seated or standing with a secure footing. Do not apply directly to mucous membranes.';

  @override
  String get skillsSenseFilterLabelSpueren => 'Touch';

  @override
  String get skillsSenseFilterLabelSchmecken => 'Taste';

  @override
  String get skillsSenseFilterLabelRiechen => 'Smell';

  @override
  String get skillsSenseFilterLabelHoeren => 'Hearing';

  @override
  String get skillsSenseFilterLabelSehen => 'Vision';

  @override
  String get skillsSenseFilterLabelAktivitaet => 'Movement';

  @override
  String get skillsSenseFilterLabelDefault => 'All Senses';

  @override
  String get skillsCategoryBadgeCrisis => 'High Stress (> 70%)';

  @override
  String get skillsCategoryBadgeStressTolerance => 'Crisis Coping';

  @override
  String get skillsCategoryBadgeEmotion => 'Emotion Regulation';

  @override
  String get skillsCategoryBadgeMindfulness => 'Mindfulness Exercise';

  @override
  String get skillsDistractionWordCategoriesItem0 => 'Female first names';

  @override
  String get skillsDistractionWordCategoriesItem1 => 'Animals';

  @override
  String get skillsDistractionWordCategoriesItem2 => 'Cities & Countries';

  @override
  String get skillsDistractionWordCategoriesItem3 => 'Foods & Fruits';

  @override
  String get skillsDistractionWordCategoriesItem4 => 'Professions';

  @override
  String get skillsDistractionWordCategoriesItem5 => 'Plants & Trees';

  @override
  String get skillsDistractionWordCategoriesItem6 => 'Household items';

  @override
  String get skillsCheckFactsStepsItem0 =>
      '1. What is the triggering event? (Only what a camera could record, without interpretations)';

  @override
  String get skillsCheckFactsStepsItem1 =>
      '2. What automatic thoughts and judgments do I add? (“They hate me”, “I always fail”)';

  @override
  String get skillsCheckFactsStepsItem2 =>
      '3. Does the intensity of my emotion fit the objective facts?';

  @override
  String get skillsCheckFactsStepsItem3 =>
      '4. What is the worst realistic outcome, and how can I handle it?';

  @override
  String get skillsPositiveEventsSuggestionsItem0 =>
      'Make a hot cup of tea or cocoa and drink it slowly.';

  @override
  String get skillsPositiveEventsSuggestionsItem1 =>
      'Feel fresh air on your face during a walk.';

  @override
  String get skillsPositiveEventsSuggestionsItem2 =>
      'Listen to three favorite songs on headphones.';

  @override
  String get skillsPositiveEventsSuggestionsItem3 =>
      'Apply nice-smelling hand cream and massage your hands.';

  @override
  String get skillsPositiveEventsSuggestionsItem4 =>
      'Enjoy a warm bath or a hot shower.';

  @override
  String get skillsPositiveEventsSuggestionsItem5 => 'Watch a comfort show.';

  @override
  String get skillsPmrBodyPartsItem0 => '1. Calves & feet';

  @override
  String get skillsPmrBodyPartsItem1 => '2. Thighs & buttocks';

  @override
  String get skillsPmrBodyPartsItem2 => '3. Abdomen';

  @override
  String get skillsPmrBodyPartsItem3 => '4. Neck & shoulders';

  @override
  String get skillsPmrBodyPartsItem4 => '5. Upper arms & biceps';

  @override
  String get skillsPmrBodyPartsItem5 => '6. Hands & forearms';

  @override
  String get skillsRadicalAcceptanceStatementsItem0 =>
      '\"... and it may be that this cannot be changed.\"';

  @override
  String get skillsRadicalAcceptanceStatementsItem1 => '\"It is what it is.\"';

  @override
  String get skillsRadicalAcceptanceStatementsItem2 =>
      '\"I cannot undo what has happened.\"';

  @override
  String get skillsRadicalAcceptanceStatementsItem3 =>
      '\"Reality is exactly like this in this moment.\"';

  @override
  String get skillsRadicalAcceptanceStatementsItem4 =>
      '\"I am not fighting against reality right now.\"';

  @override
  String get skillsRadicalAcceptanceStatementsItem5 =>
      '\"Pain is a part of life, suffering comes from resistance.\"';

  @override
  String get skillsStopStepsItem0A => 'STOP';

  @override
  String get skillsStopStepsItem0B =>
      'Pause. Step back internally. Do not act yet.';

  @override
  String get skillsStopStepsItem1A => 'Check tension';

  @override
  String get skillsStopStepsItem1B =>
      '> 70%: use high-stress skills first. < 70%: continue.';

  @override
  String get skillsStopStepsItem2A => 'Open to Wise Mind';

  @override
  String get skillsStopStepsItem2B =>
      'Hand on chest/belly, relax jaw & hands, 10 slow breaths: inhale \"Wise\", exhale \"Mind\".';

  @override
  String get skillsStopStepsItem3A => 'Describe & check';

  @override
  String get skillsStopStepsItem3B =>
      'Old network? -> Then vs. Now.\nMixed emotions? Name feelings and needs.';

  @override
  String get skillsStopStepsItem4A => 'Ask Wise Mind';

  @override
  String get skillsStopStepsItem4B =>
      '1. What do I need right now?\n2. What is the wise action?\n3. Do it.';

  @override
  String get skillsGroundingItemsItem0A => '5 things you see';

  @override
  String get skillsGroundingItemsItem0B => '';

  @override
  String get skillsGroundingItemsItem1A => '4 things you hear';

  @override
  String get skillsGroundingItemsItem1B => '';

  @override
  String get skillsGroundingItemsItem2A => '3 things you feel';

  @override
  String get skillsGroundingItemsItem2B => '';

  @override
  String get skillsGroundingItemsItem3A => '2 things you smell';

  @override
  String get skillsGroundingItemsItem3B => '';

  @override
  String get skillsGroundingItemsItem4A => '1 thing you taste';

  @override
  String get skillsGroundingItemsItem4B => '';

  @override
  String get skillsImproveFacetsItem0A => 'Imagery';

  @override
  String get skillsImproveFacetsItem0B =>
      'Imagine pleasant experiences, take an inner journey to a safe place, or look at travel guides or souvenir photos.';

  @override
  String get skillsImproveFacetsItem1A => 'Meaning';

  @override
  String get skillsImproveFacetsItem1B =>
      'Look for deeper meaning even in unpleasant situations. Every frightening moment you master makes you stronger; focus on positive aspects.';

  @override
  String get skillsImproveFacetsItem2A => 'Relaxation';

  @override
  String get skillsImproveFacetsItem2B =>
      'Adopt a relaxed, upright posture, turn your palms upward, relax your facial muscles, smile slightly, and notice your breathing (even while walking).';

  @override
  String get skillsImproveFacetsItem3A => 'Time-out';

  @override
  String get skillsImproveFacetsItem3B =>
      'Interrupt a demanding day for a limited time: set a 10-minute timer, make a cup of tea, and put on gentle music.';

  @override
  String get skillsImproveFacetsItem4A => 'Encouragement';

  @override
  String get skillsImproveFacetsItem4B =>
      'Speak encouragingly to yourself: “I can do this! I have overcome similar or worse situations, it will not last forever, I will do my best.”';

  @override
  String get skillsHalfSmileSituationsItem0A => 'Waking up in the morning';

  @override
  String get skillsHalfSmileSituationsItem0B =>
      'Place a reminder symbol (e.g. the word “Smile”) on the wall or ceiling. Before getting up, breathe in and out gently 3× while holding a slight smile.';

  @override
  String get skillsHalfSmileSituationsItem1A => 'In free moments';

  @override
  String get skillsHalfSmileSituationsItem1B =>
      'Wherever you are sitting or standing: look at something calming (a leaf, a painting), breathe quietly 3×, and smile gently.';

  @override
  String get skillsHalfSmileSituationsItem2A => 'When irritable';

  @override
  String get skillsHalfSmileSituationsItem2B =>
      'When you notice irritability: breathe calmly in and out and hold the gentle smile for 3 breaths.';

  @override
  String get skillsHalfSmileSituationsItem3A => 'During mindfulness exercises';

  @override
  String get skillsHalfSmileSituationsItem3B =>
      'Try to maintain a slight smile during all mindfulness exercises.';

  @override
  String get skillsWhatMakesDifferencePairsItem0A => 'Agency & Reactions';

  @override
  String get skillsWhatMakesDifferencePairsItem0B =>
      'Are there differences in your agency and possibilities for reacting today (e.g. setting boundaries, leaving, saying no)?';

  @override
  String get skillsWhatMakesDifferencePairsItem1A => 'Environment';

  @override
  String get skillsWhatMakesDifferencePairsItem1B =>
      'Are there differences in your current physical environment compared to then (place, safety, ways to retreat)?';

  @override
  String get skillsWhatMakesDifferencePairsItem2A => 'Social Conditions';

  @override
  String get skillsWhatMakesDifferencePairsItem2B =>
      'Are there differences in the social conditions and the people around you today?';

  @override
  String get skillsWhatMakesDifferencePairsItem3A => 'Mental Resources';

  @override
  String get skillsWhatMakesDifferencePairsItem3B =>
      'Are there differences in your mental resources, knowledge, experience, and skills today?';

  @override
  String get skillsWhatMakesDifferencePairsItem4A => 'Available Help';

  @override
  String get skillsWhatMakesDifferencePairsItem4B =>
      'Are there differences in the help and support available to you today (e.g. trusted people, therapy, crisis contacts)?';

  @override
  String get skillsProblemSolutionStepsItem0A =>
      'Step 1: Describe the problem concretely';

  @override
  String get skillsProblemSolutionStepsItem0B =>
      'Describe the problem as accurately and objectively as possible instead of global judgments.';

  @override
  String get skillsProblemSolutionStepsItem1A =>
      'Step 2: Formulate a concrete goal';

  @override
  String get skillsProblemSolutionStepsItem1B =>
      'What would things look like if the problem were solved? Define a concrete, observable goal.';

  @override
  String get skillsProblemSolutionStepsItem2A => 'Step 3: Prioritize';

  @override
  String get skillsProblemSolutionStepsItem2B =>
      'Decide which problem to tackle first: existential priorities first, or an easier problem for quick relief and confidence.';

  @override
  String get skillsProblemSolutionStepsItem3A => 'Step 4: Brainstorm solutions';

  @override
  String get skillsProblemSolutionStepsItem3B =>
      'Gather many possible solutions and add realistic options.';

  @override
  String get skillsProblemSolutionStepsItem4A =>
      'Step 5: Choose the best solution';

  @override
  String get skillsProblemSolutionStepsItem4B =>
      'Pick the most realistic solution that is within your control, feasible soon, and likely to move you toward your goal.';

  @override
  String get skillsProblemSolutionStepsItem5A => 'Step 6: Plan the next steps';

  @override
  String get skillsProblemSolutionStepsItem5B =>
      'Use “Old Way & New Way”: anticipate inner/outer obstacles and note who or what can support you.';

  @override
  String get skillsFourStepsNewWayItem0A => 'Step 1: Wise Mind';

  @override
  String get skillsFourStepsNewWayItem0B =>
      'Place your hand where you feel Wise Mind best. Relax open hands and jaw muscles, smile gently. Slowly breathe in and out.';

  @override
  String get skillsFourStepsNewWayItem1A => 'Step 2: Brief stocktaking';

  @override
  String get skillsFourStepsNewWayItem1B =>
      'Observe and describe without judging: How am I doing right now? What feelings and thoughts are present?';

  @override
  String get skillsFourStepsNewWayItem2A => 'Step 3: Think of the new way';

  @override
  String get skillsFourStepsNewWayItem2B =>
      'Where do I want to go long-term? What are my goals? What does a meaningful life look like? Open yourself to advice from Wise Mind.';

  @override
  String get skillsFourStepsNewWayItem3A => 'Step 4: Ask Wise Mind for advice';

  @override
  String get skillsFourStepsNewWayItem3B =>
      '“What do I need right now? How can I act wisely to take a step on the new path?”';

  @override
  String get skillsBodyscanStationsItem0A => '1. Soles & toes';

  @override
  String get skillsBodyscanStationsItem0B =>
      'Feel the contact of your soles with the floor. Notice pressure, warmth, or coolness.';

  @override
  String get skillsBodyscanStationsItem1A => '2. Lower legs & calves';

  @override
  String get skillsBodyscanStationsItem1B =>
      'Feel the weight of your legs, the contact with the surface, and the muscles of your calves.';

  @override
  String get skillsBodyscanStationsItem2A => '3. Thighs & pelvis';

  @override
  String get skillsBodyscanStationsItem2B =>
      'Let your thighs become heavy. Release any tension in the pelvic area.';

  @override
  String get skillsBodyscanStationsItem3A => '4. Abdomen & back';

  @override
  String get skillsBodyscanStationsItem3B =>
      'Notice the gentle rising and falling of your belly and the contact points along your back.';

  @override
  String get skillsBodyscanStationsItem4A => '5. Chest & heart space';

  @override
  String get skillsBodyscanStationsItem4B =>
      'Expand your chest, making room for each breath.';

  @override
  String get skillsBodyscanStationsItem5A => '6. Hands & fingers';

  @override
  String get skillsBodyscanStationsItem5B =>
      'Feel your palms and fingertips. Notice warmth, tingling, or stillness.';

  @override
  String get skillsBodyscanStationsItem6A => '7. Arms & shoulders';

  @override
  String get skillsBodyscanStationsItem6B =>
      'Let forearms and upper arms rest heavily, consciously dropping your shoulders.';

  @override
  String get skillsBodyscanStationsItem7A => '8. Neck, jaw & face';

  @override
  String get skillsBodyscanStationsItem7B =>
      'Unclench your jaw. Rest your tongue gently against your palate. Smooth your forehead.';

  @override
  String get skillsDescribeFactsComparisonsItem0A => 'Judgment (harmful)';

  @override
  String get skillsDescribeFactsComparisonsItem0B =>
      '“The food is disgusting.”';

  @override
  String get skillsDescribeFactsComparisonsItem0C => 'Fact (descriptive)';

  @override
  String get skillsDescribeFactsComparisonsItem0D =>
      '“The food tastes too salty to me.”';

  @override
  String get skillsDescribeFactsComparisonsItem1A => 'Judgment (harmful)';

  @override
  String get skillsDescribeFactsComparisonsItem1B => '“I failed.”';

  @override
  String get skillsDescribeFactsComparisonsItem1C => 'Fact (descriptive)';

  @override
  String get skillsDescribeFactsComparisonsItem1D =>
      '“I did not finish this task today.”';

  @override
  String get skillsDescribeFactsComparisonsItem2A => 'Judgment (harmful)';

  @override
  String get skillsDescribeFactsComparisonsItem2B => '“He hates me.”';

  @override
  String get skillsDescribeFactsComparisonsItem2C => 'Fact (descriptive)';

  @override
  String get skillsDescribeFactsComparisonsItem2D => '“He frowned today.”';

  @override
  String get skillsOppositeEmotionsAngstA => 'Fear / Panic';

  @override
  String get skillsOppositeEmotionsAngstB =>
      'Action impulse: Avoidance, flight, withdrawal.';

  @override
  String get skillsOppositeEmotionsAngstC =>
      'Opposite action:\n• Stay in the situation until fear decreases.\n• Head up, shoulders back, open body posture.';

  @override
  String get skillsOppositeEmotionsWutA => 'Anger / Rage';

  @override
  String get skillsOppositeEmotionsWutB =>
      'Action impulse: Attack, yell, blame, slam doors.';

  @override
  String get skillsOppositeEmotionsWutC =>
      'Opposite action:\n• Calmly step away to take space.\n• Consciously lower your voice and speak quietly.\n• Open your hands, relax your body.';

  @override
  String get skillsOppositeEmotionsSchamA => 'Shame / Guilt';

  @override
  String get skillsOppositeEmotionsSchamB =>
      'Action impulse: Hide, avoid eye contact, make yourself invisible.';

  @override
  String get skillsOppositeEmotionsSchamC =>
      'Opposite action:\n• Look up and hold eye contact.\n• If unjustified shame: Do what you feel ashamed of.';

  @override
  String get skillsOppositeEmotionsTrauerA => 'Sadness / Depression';

  @override
  String get skillsOppositeEmotionsTrauerB =>
      'Action impulse: Stay in bed, darkness, isolation.';

  @override
  String get skillsOppositeEmotionsTrauerC =>
      'Opposite action:\n• Open the curtains, turn on lights.\n• Meet with someone or go for a walk outside.';

  @override
  String get skillsSkillNameDistractionWords => 'Word Finding';

  @override
  String get skillsSkillNameDistractionGame => 'Games';

  @override
  String get skillsSkillDescriptionDistractionWords =>
      'Name words for a random letter and category.';

  @override
  String get skillsSkillDescriptionDistractionGame =>
      'Play a short jump-and-dodge reaction game.';

  @override
  String get skillsWiseMindAudioReadError =>
      'Could not read the selected audio file.';

  @override
  String get skillsWiseMindAudioLoadError => 'Failed to load audio file.';

  @override
  String get skillsWiseMindAudioNotFound =>
      'Audio file not found. Please pick it again.';

  @override
  String get skillsWiseMindAudioPlayError => 'Could not play audio file.';

  @override
  String get skillsWiseMindNoAudioSelected => 'No audio file selected';

  @override
  String get skillsWiseMindChooseAudio => 'Choose audio file';

  @override
  String get skillsWiseMindPlay => 'Play';

  @override
  String get skillsWiseMindPause => 'Pause';

  @override
  String get skillsWiseMindChangeAudio => 'Change';

  @override
  String get skillsWiseMindRemoveAudio => 'Remove';

  @override
  String get skillsDistractionWordsRefreshTooltip => 'New prompt';

  @override
  String get skillsDistractionMathRefreshTooltip => 'New numbers';

  @override
  String skillsCustomDeleteConfirm(String name) {
    return 'Permanently delete \"$name\"?';
  }

  @override
  String get logSectionOrderTitle => 'Section Order';

  @override
  String get logSectionOrderSubtitle =>
      'Move sections up or down to change their order in the Protocol tab.';

  @override
  String get setupWizardTitle => 'Welcome to Logbook';

  @override
  String setupWizardStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get setupWizardSkip => 'Skip';

  @override
  String get setupWizardFinish => 'Finish';

  @override
  String get setupWizardNameQuestion => 'Would you like to enter a name?';

  @override
  String get setupWizardNameSubtitle =>
      'Optional — used in the greeting and PDF exports. You can change it anytime in Settings.';

  @override
  String get setupWizardDissociationQuestion => 'Enable dissociation features?';

  @override
  String get setupWizardBehaviorsQuestion =>
      'Your Problem Behaviors & New Ways';

  @override
  String get setupWizardBehaviorsSubtitle =>
      'Add, rename, or remove items below. You can change these anytime in Log Settings.';

  @override
  String get setupWizardNewItemHint => 'Add item...';

  @override
  String get setupWizardCrisisQuestion => 'Show crisis safety contact buttons?';

  @override
  String get setupWizardCrisisSubtitle =>
      'Optionally configure numbers for quick calling during high distress.';

  @override
  String get curveIntervalLabel => 'Time interval';

  @override
  String get curveInterval30m => '30 min';

  @override
  String get curveInterval1h => '1 hour';

  @override
  String get curveInterval2h => '2 hours';

  @override
  String get curveMiscSectionTitle => 'Miscellaneous';

  @override
  String get setupWelcomeBody =>
      'Take a moment to explore the settings and customize the app to your needs.\n\nEach tab also has its own tab-specific settings that only appear while you are in that tab — so it is worth opening the settings icon on every tab before getting started.';

  @override
  String get setupWelcomeButton => 'Got it';

  @override
  String get changelogTitle => 'Changelog';

  @override
  String get backupReminderNever =>
      'You haven\'t created a backup yet. Export one regularly to keep your data safe.';

  @override
  String backupReminderDays(int days) {
    return 'Last backup was $days days ago. Consider exporting a fresh backup.';
  }
}
