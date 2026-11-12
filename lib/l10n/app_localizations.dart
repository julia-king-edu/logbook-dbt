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
  String get appTitle;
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
  String skillsCount(int count);
  String formatWeekday(int weekday);
  String formatMonth(int month);
  String formatShortDate(DateTime date);
  String formatFullDate(DateTime date);

  // Daily Protocol Headers & Subtitles
  String get dailyLogHeader;
  String get dailyLogTitle;
  String get dailyLogSubtitle;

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
  String get selfCompassionScale;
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
  String get skillsAppliedScale;
  String get therapyTrustLabel;
  String get therapyTrustScale;

  // 4. Problemverhalten
  String get problemBehaviorHeader;
  String get urgeLabel;
  String get urgeScale;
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
  String get sundayWeeklyHighlights;
  String get sundayWeeklyHighlightsSubtitle;
  String get mostPleasantWeekLabel;
  String get mostUnpleasantWeekLabel;
  String get selectFromWeek;
  String get customEntryOption;
  String get noEntriesThisWeek;

  // Tension Curve
  String get tensionCurveHeader;
  String get tensionCurveTitle;
  String tensionCurveSubtitle(String start, String end);
  String get tensionLabel;
  String get highTensionBanner;
  String get groundButton;
  String get groundReason;
  String tensionCrisisRecorded(int tension, String time);
  String analyzeCrisisPoint(String time);
  String deferredAnalysisTrigger(String time, int tension);
  String get exportLocalPdfReport;
  String reportSaved(String path);
  String get loggedTension;
  String get groundingThreshold;

  // Review
  String get reviewHeader;
  String get reviewTitle;
  String get exportVectorPdfTooltip;
  String get reviewSubtitle;
  String get weeklyMatrixSection;
  String get tensionPatternsSection;
  String get currentWeekLabel;
  String get previousWeekLabel;
  String get offlineExportSection;
  String get offlineExportSubtitle;
  String reviewPdfSaved(String path);
  String get matrixMetric;
  List<String> get matrixWeekdays;

  // Crisis Safety & Emergency Kit
  String get crisisSafetyTitle;
  String get emergencyKitTitle;
  String get emergencyKitSubtitle;
  String get skillTemperatureTitle;
  String get skillTemperatureDetail;
  String get skillBreathingTitle;
  String get skillBreathingDetail;
  String get skillBreathingVisualDetail;
  String get skillReleaseTensionTitle;
  String get skillReleaseTensionDetail;
  String get callTherapist;
  String get crisisLine;
  String get safeEnoughButton;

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
  String get setupHeader;
  String get setupTitle;
  String get setupSubtitle;
  String get languageSection;
  String get languageSubtitle;
  String get languageSystem;
  String get languageEn;
  String get languageDe;
  String get themeSection;
  String get themeSystemRegular;
  String get themeSystemMaterialYou;
  String get themeDark;
  String get themeLight;
  String get themeMaterialYouLight;
  String get themeMaterialYouDark;
  String get dayCycleTitle;
  String get dayCycleSubtitle;
  String get saveDayCycle;
  String get targetBehaviorsTitle;
  String get skillsTitle;
  String get hintBehavior;
  String get hintSkill;
  String get crisisSafetySection;
  String get crisisSafetySubtitle;
  String get popupRecencyWindow;
  String get minutesUnit;
  String get showContactsSwitch;
  String get privacyRhythmTitle;
  String get privacyRhythmSubtitle;
  String get exportBackup;
  String get restoreBackup;
  String get scheduleCheckIn;
  String get privateByDesignTitle;
  String get privateByDesignBody;
  String get backupPasswordTitle;
  String get backupPasswordHint;
  String backupSaved(String path);
  String backupFailed(String error);
  String get backupRestored;
  String get backupRestoreFailed;
  String get checkInScheduled;
  String get notificationsUnavailableLinux;
  String get notificationsUnavailable;

  // Layout customization in setup
  String get layoutCustomizationTitle;
  String get layoutCustomizationSubtitle;
  String get customizeLayoutButton;
  String get resetLayoutButton;
  String get resetLayoutConfirm;
  String get addField;
  String get fieldTitle;
  String get fieldType;
  String get fieldSection;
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
  String get backStep;
  String get substantiveMeaningHint;

  // PDF Export
  String get pdfWeeklyProtocolTitle;
  String pdfWeekOf(int day, int month, int year);
  String get pdfPleasantEvents;
  String get pdfUnpleasantEvents;
  String get pdfSelfEfficacyMoment;
  String get pdfDistress;
  String get pdfSelfCompassion;
  String get pdfSuicidalIdeation;
  String get pdfDissociation;
  String get pdfSleepQuality;
  String get pdfNewWaysThought;
  String get pdfNewWaysTried;
  String get pdfSkillsApplied;
  String get pdfTherapyTrust;
  String get pdfPleasantActivities;
  String get pdfExercise;
  String get pdfTherapyTasks;
  String get pdfProblemBehaviorUrge;
  String get pdfProblemBehaviorAction;
  String get pdfHydration;
  String get pdfMenstruation;
  String get pdfMostPleasantWeek;
  String get pdfMostUnpleasantWeek;
  String get pdfGeneratedLocally;
  String get pdfTensionCurveTitle;
  String get pdfTensionScaleLabel;
  String pdfHourlyPointsLogged(int count);
  String get pdfNoPointsLogged;
  String get pdfDeferredEvaluations;
  String get pdfDayCycle;

  // Setup & Customizer additions
  String get editItem;
  String get hideArchived;
  String get showArchived;
  String get checkInTimeTitle;
  String get selectTime;
  String checkInScheduledAt(String time);

  // Notifications & Backup sections
  String get notificationsSectionTitle;
  String get notificationsSectionSubtitle;
  String get addNotification;
  String get noNotificationsConfigured;
  String get deleteNotificationTooltip;
  String notificationsScheduledSummary(int count);
  String get backupSectionTitle;
  String get backupSectionSubtitle;
  String get archiveSkillTooltip;
  String get favoritedCannotBeArchivedTooltip;
  String skillArchivedSnackbar(String name);
  String get undo;
  String get reset;
  String get notRecorded;
  String get jumpToToday;
  String get jumpToCurrentWeek;
  String get nowButton;
  String editCrisisAnalysis(String hourLabel);
  String get searchSkillsHint;
  String get favoritesFilterLabel;
  String get noMatchingSkills;
  String get startSkillChain;
  String skillChainStepOf(int step, int total);
  String get openSkillGuide;
  String get previousStep;
  String get done;
  String get openPdfAction;
  String get copyPathAction;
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
