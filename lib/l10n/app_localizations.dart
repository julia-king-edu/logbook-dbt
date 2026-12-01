import 'package:flutter/widgets.dart';

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'skills/skills_localizations.dart';

abstract class AppLocalizations {
  const AppLocalizations();

  static const supportedLocales = [
    Locale('en'),
    Locale('de'),
  ];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final instance =
        Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(instance != null, 'No AppLocalizations found in context');
    return instance!;
  }

  static AppLocalizations lookupAppLocalizations(Locale locale) {
    switch (locale.languageCode) {
      case 'de':
        return AppLocalizationsDe();
      case 'en':
      default:
        return AppLocalizationsEn();
    }
  }

  // App & Navigation
  String get navLog;
  String get navCurve;
  String get navSkills;
  String get navReview;
  String get navSetup;
  String get openEmergencyKit;
  String get add;
  String get edit;
  String get cancel;
  String get continueAction;
  String get finish;
  String get back;
  String get export;
  String get save;
  String get yes;
  String get no;
  String get noItems;

  SkillsLocalizations get skills;

  // Formatting & Units
  String pointsCount(int count);
  String formatWeekday(int weekday);
  String formatShortDate(DateTime date);

  // Daily Protocol Headers & Subtitles

  // 1. What happened?
  String get whatHappenedHeader;
  String get pleasantEventsLabel;
  String get pleasantEventsHint;
  String get difficultEventsLabel;
  String get difficultEventsHint;
  String get selfEfficacyLabel;
  String get selfEfficacyHint;

  // 2. Symptome
  String get symptomsHeader;
  String get distressLabel;
  String get distressScale;
  String get selfCompassionLabel;
  String get suicidalIdeationLabel;
  String suicidalIdeationLevel(int level);
  String suicidalIdeationWarning(int score);
  String get dissociationLabel;
  String get dissociationScale;
  String get sleepQualityLabel;
  String get sleepQualityScale;

  // 3. Neue Wege
  String get newWaysHeader;
  String get thoughtOfIt;
  String get triedIt;
  String get triedItScale;
  String get skillsAppliedLabel;
  String get therapyTrustLabel;
  String get therapyTrustScale;

  // 4. Problemverhalten
  String get problemBehaviorHeader;
  String get urgeLabel;
  String get actionTakenLabel;

  // 5. Tagesprotokoll
  String get dailyProtocolSectionHeader;
  String get pleasantActivitiesLabel;
  String get pleasantActivitiesScale;
  String get exerciseLabel;
  String get exerciseScale;
  String get therapyTasksLabel;
  String get fluidIntakeLabel;
  String get fluidIntakeUnit;
  String get menstruationLabel;

  // Weekly Events / Highlights
  String get weeklyEventsSection;
  String get mostPleasantWeekLabel;
  String get mostUnpleasantWeekLabel;
  String get selectFromWeek;
  String get customEntryOption;

  // Tension Curve
  String get tensionLabel;
  String get highTensionBanner;
  String get groundButton;
  String tensionCrisisRecorded(int tension, String time);
  String analyzeCrisisPoint(String time);
  String deferredAnalysisTrigger(String time, int tension);
  String get loggedTension;
  String get groundingThreshold;

  // Review
  String get exportVectorPdfTooltip;
  String get weeklyMatrixSection;
  String get tensionPatternsSection;
  String get currentWeekLabel;
  String get previousWeekLabel;
  String reviewPdfSaved(String path);
  String get matrixMetric;
  List<String> get matrixWeekdays;

  // Crisis Safety & Emergency Kit
  String get emergencyKitTitle;
  String get skillTemperatureTitle;
  String get skillTemperatureDetail;
  String get skillBreathingTitle;
  String get skillBreathingVisualDetail;
  String get skillReleaseTensionTitle;
  String get skillReleaseTensionDetail;
  String get callTrustedIndividual;
  String get crisisLine;
  // Deferred Chain Analysis
  String get deferredAnalysisTitle;
  String get stepSituationTitle;
  String get stepSituationQuestion;
  String get stepThoughtsTitle;
  String get stepThoughtsQuestion;
  String get stepFeelingsTitle;
  String get stepFeelingsQuestion;
  String get stepBehaviorTitle;
  String get stepBehaviorQuestion;
  String get stepConsequencesTitle;
  String get stepConsequencesQuestion;
  String get analysisInputHint;

  // Day Selector
  String get previousDayTooltip;
  String get nextDayTooltip;

  // Setup / Settings
  String get languageSection;
  String get languageSystem;
  String get languageEn;
  String get languageDe;
  String get themeSystemRegular;
  String get themeDark;
  String get themeLight;
  String get dayCycleTitle;
  String get dayCycleSubtitle;
  String get saveDayCycle;
  String get hintBehavior;
  String get hintSkill;
  String get crisisSafetySection;
  String get curveLockSection;
  String get curveLockSubtitle;
  String get curveLockAllOff;
  String get curveLockAllOffDesc;
  String get curveLockOnIfEntry;
  String get curveLockOnIfEntryDesc;
  String get curveLockAllOn;
  String get curveLockAllOnDesc;
  String get curveLockLockedTooltip;
  String get curveLockUnlockedTooltip;
  String get curveLockOpenTooltip;
  String get goalsLockSection;
  String get goalsLockSubtitle;
  String get goalsLockStrict;
  String get goalsLockStrictDesc;
  String get goalsLockEmptyUnlocked;
  String get goalsLockEmptyUnlockedDesc;
  String get goalsLockPastWeeksOnly;
  String get goalsLockPastWeeksOnlyDesc;
  String get goalsLockPastWeeksEmptyUnlocked;
  String get goalsLockPastWeeksEmptyUnlockedDesc;
  String get goalsLockAllOff;
  String get goalsLockAllOffDesc;
  String get logLockSection;
  String get logLockSubtitle;
  String get logLockPastDays;
  String get logLockPastDaysDesc;
  String get logLockAllOff;
  String get logLockAllOffDesc;
  String get lockPageLockedTooltip;
  String get lockPageUnlockedTooltip;
  String get lockPageOpenTooltip;
  String get popupRecencyWindow;
  String get minutesUnit;
  String get showContactsSwitch;
  String get trustedContactNumberLabel;
  String get crisisHotlineNumberLabel;
  String get notSetLabel;
  String defaultNumberHint(String number);
  String get phoneNumberHint;
  String get clearAction;
  String numberCopiedSnackbar(String number);
  String get exportBackup;
  String get restoreBackup;
  String get privateByDesignTitle;
  String get privateByDesignBody;
  String get backupPasswordTitle;
  String get backupPasswordHint;
  String backupSaved(String path);
  String backupFailed(String error);
  String get backupRestored;
  String get backupRestoreFailed;
  String get notificationsUnavailableLinux;
  String get notificationsUnavailable;

  // Layout customization in setup
  String get layoutCustomizationTitle;
  String get customizeLayoutButton;
  String get resetLayoutConfirm;
  String get addField;
  String get fieldTitle;
  String get fieldType;
  String get typeText;
  String get typeScale;
  String get typeToggle;
  String get typeNumber;
  String get delete;
  String get archive;
  String get unarchive;
  String get archivedHeader;
  String get nameCannotBeBlankOrDuplicate;
  String get interpretationLabel;
  String get interpretationPositive;
  String get interpretationNegative;
  String get interpretationNeutral;
  String get interpretationCustom;
  String get scaleMinLabel;
  String get scaleMaxLabel;
  String get scaleStepValuesTitle;
  String get scaleStepValuesSubtitle;
  String get colorPositiveGreen;
  String get colorDefault;
  String get colorAmber;
  String get colorCoral;
  String get nextStep;
  String get substantiveMeaningHint;

  // PDF Export
  String get pdfWeeklyProtocolTitle;
  String pdfWeekOf(int day, int month, int year);
  String get pdfMostPleasantWeek;
  String get pdfMostUnpleasantWeek;
  String get pdfTensionCurveTitle;
  String get pdfTensionScaleLabel;
  String pdfHourlyPointsLogged(int count);
  String get pdfNoPointsLogged;
  String get pdfDayCycle;

  // Setup & Customizer additions
  String get editItem;
  String get globalSettingsTitle;
  String get goalsSettingsTitle;
  String get curveSettingsTitle;
  String get logSettingsTitle;
  String get reviewSettingsTitle;

  // Notifications & Backup sections
  String get notificationsSectionTitle;
  String get addNotification;
  String get noNotificationsConfigured;
  String get deleteNotificationTooltip;
  String get backupSectionTitle;
  String get backupSectionSubtitle;
  String get archiveSkillTooltip;
  String get favoritedCannotBeArchivedTooltip;
  String skillArchivedSnackbar(String name);
  String get undo;
  String get reset;
  String get notRecorded;
  String get jumpToToday;
  String get nowButton;
  String editCrisisAnalysis(String hourLabel);
  String get searchSkillsHint;
  String get noMatchingSkills;
  String get startSkillChain;
  String skillChainStepOf(int step, int total);
  String get openSkillGuide;
  String get previousStep;
  String get done;
  String get openPdfAction;
  String get dailyGoalTab;
  String get dailyGoalHeader;
  String dailyGoalHint(String weekday);
  String get dailyGoalAchievedLabel;
  String get dailyGoalNotSet;
  String get defaultTabTitle;
  String remindersActiveSummary(int count);
  String get goalNotificationsSubtitle;
  String get curveNotificationsSubtitle;
  String get logNotificationsSubtitle;
  String get notificationLogTitle;
  String get notificationLogBody;
  String get notificationLogChannelName;
  String get notificationLogChannelDescription;
  String get notificationCurveTitle;
  String get notificationCurveBody;
  String get notificationCurveChannelName;
  String get notificationCurveChannelDescription;
  String get notificationGoalTitle;
  String get notificationGoalBody;
  String get notificationGoalChannelName;
  String get notificationGoalChannelDescription;
  String get unitLabel;
  String get unitHint;
  String get unitPrefixLabel;
  String get numberRangeLabel;
  String get placeholderTextLabel;
  String get placeholderTextHint;
  String get numberMinLabel;
  String get numberMaxLabel;
  String get unitPreLabel;
  String get unitPostLabel;
  String get numberStepsLabel;
  String get numberStepsHint;
  String get invalidNumberRange;
  String get invalidNumberSteps;
  String get invalidPhoneNumber;
  String get userNameLabel;
  String get userNameHint;
  String get weeklyGoalHeader;
  String weeklyGoalHint(int index);
  String get weeklyGoalsNotSet;
  String get pdfGoalsAndNotesTitle;
  String get pdfTherapistNotesLabel;
  String get pdfBezugspflegeNotesLabel;
  String get pdfGoalColumnLabel;
  String get pdfStatusColumnLabel;
  String get allowPartialToggleLabel;
  String get allowPartialThoughtLabel;
  String get allowPartialActionLabel;
  String get lastWeekGoalsTitle;
  String get mostSelfEfficaciousWeekLabel;
  String get pdfMostSelfEfficaciousWeek;
  String weeklyHighlightFor(String title);
  String pdfWeeklyHighlightFor(String title);
  String get weeklyHighlightTitleLabel;
  String get weeklyHighlightTitleHint;
  String get deleteCustomItemTitle;
  String deleteCustomItemConfirm(String title);
  String get deleteAction;
  String get dailyEntriesLabel;
  String get reviewBehaviorSection;
  String get reviewCollapseIncompleteGoals;
  String get reviewCollapseIncompleteEvents;
  String get reviewShowDailyGoals;
  String get reviewShowDailyEntries;
  String get customizeReviewLayoutTitle;
  String get reviewCrisisSummaryTitle;
  String get reviewSkillsBehaviorTitle;
  String get reviewCompletenessTitle;
  String get reviewDaysSinceTitle;
  String reviewDaysSinceLabel(String behavior);
  String get reviewSelectBehaviorLabel;
  String get reviewNoBehaviorActionYet;
  String get review28DaysSubtitle;
  String get reviewCurveLabel;
  String get reviewLogLabel;
  String get reviewThoughtDays;
  String get reviewTriedDays;
  String get reviewAvgHelpfulness;
  String get reviewAvgUrge;
  String get reviewActionDays;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'de'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return Future.value(AppLocalizations.lookupAppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
