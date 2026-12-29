import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @navLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get navLog;

  /// No description provided for @navCurve.
  ///
  /// In en, this message translates to:
  /// **'Curve'**
  String get navCurve;

  /// No description provided for @navSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get navSkills;

  /// No description provided for @navReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get navReview;

  /// No description provided for @navSetup.
  ///
  /// In en, this message translates to:
  /// **'Setup'**
  String get navSetup;

  /// No description provided for @dailyGoalTab.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get dailyGoalTab;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @previousStep.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousStep;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextStep;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @clearAction.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearAction;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @unarchive.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get unarchive;

  /// No description provided for @archivedHeader.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedHeader;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @noItems.
  ///
  /// In en, this message translates to:
  /// **'No items'**
  String get noItems;

  /// No description provided for @notRecorded.
  ///
  /// In en, this message translates to:
  /// **''**
  String get notRecorded;

  /// No description provided for @previousDayTooltip.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get previousDayTooltip;

  /// No description provided for @nextDayTooltip.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get nextDayTooltip;

  /// No description provided for @jumpToToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get jumpToToday;

  /// No description provided for @nowButton.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get nowButton;

  /// No description provided for @lockPageLockedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tap to unlock'**
  String get lockPageLockedTooltip;

  /// No description provided for @lockPageUnlockedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tap to lock'**
  String get lockPageUnlockedTooltip;

  /// No description provided for @lockPageOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get lockPageOpenTooltip;

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to close the app'**
  String get pressBackAgainToExit;

  /// No description provided for @tensionLabel.
  ///
  /// In en, this message translates to:
  /// **'Tension'**
  String get tensionLabel;

  /// No description provided for @pointsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 point} other{{count} points}}'**
  String pointsCount(int count);

  /// No description provided for @curveLegendTension.
  ///
  /// In en, this message translates to:
  /// **'Tension'**
  String get curveLegendTension;

  /// No description provided for @curveLegendNotAnalyzed.
  ///
  /// In en, this message translates to:
  /// **'Undefined'**
  String get curveLegendNotAnalyzed;

  /// No description provided for @curveLegendHighTension.
  ///
  /// In en, this message translates to:
  /// **'Tension'**
  String get curveLegendHighTension;

  /// No description provided for @curveLegendDissociation.
  ///
  /// In en, this message translates to:
  /// **'Dissociation'**
  String get curveLegendDissociation;

  /// No description provided for @highTensionBanner.
  ///
  /// In en, this message translates to:
  /// **'You are or were recently in high tension. Use skills before completing the analysis.'**
  String get highTensionBanner;

  /// No description provided for @groundButton.
  ///
  /// In en, this message translates to:
  /// **'Open skill kit'**
  String get groundButton;

  /// No description provided for @tensionCrisisRecorded.
  ///
  /// In en, this message translates to:
  /// **'A tension level of {tension}/10 was logged at {time}. The analysis can be completed now or later.'**
  String tensionCrisisRecorded(int tension, String time);

  /// No description provided for @analyzeCrisisPoint.
  ///
  /// In en, this message translates to:
  /// **'Analyze event at {time}'**
  String analyzeCrisisPoint(String time);

  /// No description provided for @editCrisisAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Edit analysis ({hourLabel})'**
  String editCrisisAnalysis(String hourLabel);

  /// No description provided for @analyzeDissociationAt.
  ///
  /// In en, this message translates to:
  /// **'Analyze dissociation at {time}'**
  String analyzeDissociationAt(String time);

  /// No description provided for @editDissociationAt.
  ///
  /// In en, this message translates to:
  /// **'Edit dissociation at {time}'**
  String editDissociationAt(String time);

  /// No description provided for @analysisTypeChooserTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose analysis type'**
  String get analysisTypeChooserTitle;

  /// No description provided for @analysisTypeGeneralTitle.
  ///
  /// In en, this message translates to:
  /// **'General questionnaire'**
  String get analysisTypeGeneralTitle;

  /// No description provided for @analysisTypeGeneralSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Situation, thoughts, feelings, behavior, consequences'**
  String get analysisTypeGeneralSubtitle;

  /// No description provided for @analysisTypeDissociationTitle.
  ///
  /// In en, this message translates to:
  /// **'Dissociation diary'**
  String get analysisTypeDissociationTitle;

  /// No description provided for @analysisTypeDissociationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Symptoms, triggers, vulnerability, early warning signs, skills, consequences'**
  String get analysisTypeDissociationSubtitle;

  /// No description provided for @deferredAnalysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Crisis analysis'**
  String get deferredAnalysisTitle;

  /// No description provided for @deferredAnalysisTrigger.
  ///
  /// In en, this message translates to:
  /// **'High tension at {time} ({tension}/10).'**
  String deferredAnalysisTrigger(String time, int tension);

  /// No description provided for @stepSituationTitle.
  ///
  /// In en, this message translates to:
  /// **'Situation'**
  String get stepSituationTitle;

  /// No description provided for @stepSituationQuestion.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get stepSituationQuestion;

  /// No description provided for @stepThoughtsTitle.
  ///
  /// In en, this message translates to:
  /// **'Thoughts'**
  String get stepThoughtsTitle;

  /// No description provided for @stepThoughtsQuestion.
  ///
  /// In en, this message translates to:
  /// **'What did you think?'**
  String get stepThoughtsQuestion;

  /// No description provided for @stepFeelingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Feelings'**
  String get stepFeelingsTitle;

  /// No description provided for @stepFeelingsQuestion.
  ///
  /// In en, this message translates to:
  /// **'How did you feel?'**
  String get stepFeelingsQuestion;

  /// No description provided for @stepBehaviorTitle.
  ///
  /// In en, this message translates to:
  /// **'Behavior'**
  String get stepBehaviorTitle;

  /// No description provided for @stepBehaviorQuestion.
  ///
  /// In en, this message translates to:
  /// **'What actions did you take?'**
  String get stepBehaviorQuestion;

  /// No description provided for @stepConsequencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Consequences'**
  String get stepConsequencesTitle;

  /// No description provided for @stepConsequencesQuestion.
  ///
  /// In en, this message translates to:
  /// **'Short-term? Long-term?'**
  String get stepConsequencesQuestion;

  /// No description provided for @analysisInputHint.
  ///
  /// In en, this message translates to:
  /// **'Enter here...'**
  String get analysisInputHint;

  /// No description provided for @dissociationHeader.
  ///
  /// In en, this message translates to:
  /// **'Dissociation Analysis'**
  String get dissociationHeader;

  /// No description provided for @dissociationTrigger.
  ///
  /// In en, this message translates to:
  /// **'Dissociation at {time}'**
  String dissociationTrigger(String time);

  /// No description provided for @dissociationIntensityLabel.
  ///
  /// In en, this message translates to:
  /// **'Intensity {level}/10'**
  String dissociationIntensityLabel(int level);

  /// No description provided for @dissociationSymptomsTitle.
  ///
  /// In en, this message translates to:
  /// **'Dissociative symptoms'**
  String get dissociationSymptomsTitle;

  /// No description provided for @dissociationSymptomsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. derealization, depersonalization, tunnel vision, numbness…'**
  String get dissociationSymptomsHint;

  /// No description provided for @dissociationTriggersTitle.
  ///
  /// In en, this message translates to:
  /// **'Triggers'**
  String get dissociationTriggersTitle;

  /// No description provided for @dissociationTriggersHint.
  ///
  /// In en, this message translates to:
  /// **'What triggered the dissociation?'**
  String get dissociationTriggersHint;

  /// No description provided for @dissociationVulnerabilityEarlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Vulnerability & early signs'**
  String get dissociationVulnerabilityEarlyTitle;

  /// No description provided for @dissociationVulnerabilityLabel.
  ///
  /// In en, this message translates to:
  /// **'General vulnerability factors'**
  String get dissociationVulnerabilityLabel;

  /// No description provided for @dissociationVulnerabilityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. little sleep, low energy, unprocessed feelings…'**
  String get dissociationVulnerabilityHint;

  /// No description provided for @dissociationEarlyWarningsLabel.
  ///
  /// In en, this message translates to:
  /// **'Early warning signs'**
  String get dissociationEarlyWarningsLabel;

  /// No description provided for @dissociationEarlyWarningsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. narrowing vision, trouble understanding speech, numbing…'**
  String get dissociationEarlyWarningsHint;

  /// No description provided for @dissociationSkillsTriedTitle.
  ///
  /// In en, this message translates to:
  /// **'Skills tried?'**
  String get dissociationSkillsTriedTitle;

  /// No description provided for @dissociationSkillsTriedHint.
  ///
  /// In en, this message translates to:
  /// **'Which skills did you try?'**
  String get dissociationSkillsTriedHint;

  /// No description provided for @dissociationSkillsHelpfulLabel.
  ///
  /// In en, this message translates to:
  /// **'Were the skills helpful?'**
  String get dissociationSkillsHelpfulLabel;

  /// No description provided for @weeklyGoalHeader.
  ///
  /// In en, this message translates to:
  /// **'Weekly goals'**
  String get weeklyGoalHeader;

  /// No description provided for @weeklyGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal {index}'**
  String weeklyGoalHint(int index);

  /// No description provided for @weeklyGoalsNotSet.
  ///
  /// In en, this message translates to:
  /// **'No weekly goals set.'**
  String get weeklyGoalsNotSet;

  /// No description provided for @lastWeekGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Last Week'**
  String get lastWeekGoalsTitle;

  /// No description provided for @dailyGoalHeader.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get dailyGoalHeader;

  /// No description provided for @dailyGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Daily goal for {weekday}'**
  String dailyGoalHint(String weekday);

  /// No description provided for @dailyGoalAchievedLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily goal achieved?'**
  String get dailyGoalAchievedLabel;

  /// No description provided for @dailyGoalNotSet.
  ///
  /// In en, this message translates to:
  /// **'No daily goal set.'**
  String get dailyGoalNotSet;

  /// No description provided for @whatHappenedHeader.
  ///
  /// In en, this message translates to:
  /// **'Daily reflection'**
  String get whatHappenedHeader;

  /// No description provided for @pleasantEventsLabel.
  ///
  /// In en, this message translates to:
  /// **'Pleasant events'**
  String get pleasantEventsLabel;

  /// No description provided for @pleasantEventsHint.
  ///
  /// In en, this message translates to:
  /// **'What pleasant things happened today?'**
  String get pleasantEventsHint;

  /// No description provided for @difficultEventsLabel.
  ///
  /// In en, this message translates to:
  /// **'Unpleasant events'**
  String get difficultEventsLabel;

  /// No description provided for @difficultEventsHint.
  ///
  /// In en, this message translates to:
  /// **'What difficult things happened today?'**
  String get difficultEventsHint;

  /// No description provided for @selfEfficacyLabel.
  ///
  /// In en, this message translates to:
  /// **'Self-efficacy moment'**
  String get selfEfficacyLabel;

  /// No description provided for @selfEfficacyHint.
  ///
  /// In en, this message translates to:
  /// **'What did I do well today?'**
  String get selfEfficacyHint;

  /// No description provided for @symptomsHeader.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get symptomsHeader;

  /// No description provided for @distressLabel.
  ///
  /// In en, this message translates to:
  /// **'Distress'**
  String get distressLabel;

  /// No description provided for @distressScale.
  ///
  /// In en, this message translates to:
  /// **'0 = none – 5 = very high'**
  String get distressScale;

  /// No description provided for @selfCompassionLabel.
  ///
  /// In en, this message translates to:
  /// **'Self-compassion'**
  String get selfCompassionLabel;

  /// No description provided for @suicidalIdeationLabel.
  ///
  /// In en, this message translates to:
  /// **'Suicidal ideation'**
  String get suicidalIdeationLabel;

  /// No description provided for @suicidalIdeationWarning.
  ///
  /// In en, this message translates to:
  /// **'Your suicidal ideation score is {score}/6. Please consider seeking support. You do not have to fill out the rest of the log right now.'**
  String suicidalIdeationWarning(int score);

  /// No description provided for @dissociationLabel.
  ///
  /// In en, this message translates to:
  /// **'Dissociative symptoms'**
  String get dissociationLabel;

  /// No description provided for @dissociationScale.
  ///
  /// In en, this message translates to:
  /// **'0 = none – 5 = very severe'**
  String get dissociationScale;

  /// No description provided for @sleepQualityLabel.
  ///
  /// In en, this message translates to:
  /// **'Sleep quality'**
  String get sleepQualityLabel;

  /// No description provided for @sleepQualityScale.
  ///
  /// In en, this message translates to:
  /// **'0 = not restful – 5 = excellent'**
  String get sleepQualityScale;

  /// No description provided for @newWaysHeader.
  ///
  /// In en, this message translates to:
  /// **'New ways'**
  String get newWaysHeader;

  /// No description provided for @thoughtOfIt.
  ///
  /// In en, this message translates to:
  /// **'Thought of it'**
  String get thoughtOfIt;

  /// No description provided for @triedIt.
  ///
  /// In en, this message translates to:
  /// **'Tried it'**
  String get triedIt;

  /// No description provided for @triedItScale.
  ///
  /// In en, this message translates to:
  /// **'0 = not at all – 5 = frequently'**
  String get triedItScale;

  /// No description provided for @skillsAppliedLabel.
  ///
  /// In en, this message translates to:
  /// **'Skills applied?'**
  String get skillsAppliedLabel;

  /// No description provided for @therapyTrustLabel.
  ///
  /// In en, this message translates to:
  /// **'Trust in therapy'**
  String get therapyTrustLabel;

  /// No description provided for @therapyTrustScale.
  ///
  /// In en, this message translates to:
  /// **'0 = none – 5 = very strong'**
  String get therapyTrustScale;

  /// No description provided for @problemBehaviorHeader.
  ///
  /// In en, this message translates to:
  /// **'Problem behavior'**
  String get problemBehaviorHeader;

  /// No description provided for @urgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Urge'**
  String get urgeLabel;

  /// No description provided for @actionTakenLabel.
  ///
  /// In en, this message translates to:
  /// **'Action taken'**
  String get actionTakenLabel;

  /// No description provided for @dailyProtocolSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Influences'**
  String get dailyProtocolSectionHeader;

  /// No description provided for @pleasantActivitiesLabel.
  ///
  /// In en, this message translates to:
  /// **'Pleasant activities pursued?'**
  String get pleasantActivitiesLabel;

  /// No description provided for @pleasantActivitiesScale.
  ///
  /// In en, this message translates to:
  /// **'0 = none – 5 = many'**
  String get pleasantActivitiesScale;

  /// No description provided for @exerciseLabel.
  ///
  /// In en, this message translates to:
  /// **'Exercised?'**
  String get exerciseLabel;

  /// No description provided for @exerciseScale.
  ///
  /// In en, this message translates to:
  /// **'0 = none – 5 = intensive – 6 = too much'**
  String get exerciseScale;

  /// No description provided for @therapyTasksLabel.
  ///
  /// In en, this message translates to:
  /// **'Therapy homework completed?'**
  String get therapyTasksLabel;

  /// No description provided for @fluidIntakeLabel.
  ///
  /// In en, this message translates to:
  /// **'Fluid intake'**
  String get fluidIntakeLabel;

  /// No description provided for @fluidIntakeUnit.
  ///
  /// In en, this message translates to:
  /// **'ml'**
  String get fluidIntakeUnit;

  /// No description provided for @menstruationLabel.
  ///
  /// In en, this message translates to:
  /// **'Menstruation'**
  String get menstruationLabel;

  /// No description provided for @weeklyEventsSection.
  ///
  /// In en, this message translates to:
  /// **'Events of the week'**
  String get weeklyEventsSection;

  /// No description provided for @mostPleasantWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'Most pleasant event of the week'**
  String get mostPleasantWeekLabel;

  /// No description provided for @mostUnpleasantWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'Most unpleasant event of the week'**
  String get mostUnpleasantWeekLabel;

  /// No description provided for @mostSelfEfficaciousWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'Self-efficacious moment of the week'**
  String get mostSelfEfficaciousWeekLabel;

  /// No description provided for @weeklyHighlightFor.
  ///
  /// In en, this message translates to:
  /// **'{title} (week)'**
  String weeklyHighlightFor(String title);

  /// No description provided for @selectFromWeek.
  ///
  /// In en, this message translates to:
  /// **'Choose from this week\'s entries...'**
  String get selectFromWeek;

  /// No description provided for @customEntryOption.
  ///
  /// In en, this message translates to:
  /// **'Custom / free text...'**
  String get customEntryOption;

  /// No description provided for @openEmergencyKit.
  ///
  /// In en, this message translates to:
  /// **'Open emergency skill kit'**
  String get openEmergencyKit;

  /// No description provided for @emergencyKitTitle.
  ///
  /// In en, this message translates to:
  /// **'Skill chain'**
  String get emergencyKitTitle;

  /// No description provided for @skillTemperatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get skillTemperatureTitle;

  /// No description provided for @skillTemperatureDetail.
  ///
  /// In en, this message translates to:
  /// **'Hold something cold against your cheeks for 30 seconds.'**
  String get skillTemperatureDetail;

  /// No description provided for @skillBreathingTitle.
  ///
  /// In en, this message translates to:
  /// **'Paced breathing'**
  String get skillBreathingTitle;

  /// No description provided for @skillBreathingVisualDetail.
  ///
  /// In en, this message translates to:
  /// **'Inhale for 4 seconds. Exhale for 6. The circle visualizes the breathing pattern.'**
  String get skillBreathingVisualDetail;

  /// No description provided for @skillReleaseTensionTitle.
  ///
  /// In en, this message translates to:
  /// **'Release tension'**
  String get skillReleaseTensionTitle;

  /// No description provided for @skillReleaseTensionDetail.
  ///
  /// In en, this message translates to:
  /// **'Press your feet into the floor, then let your shoulders drop.'**
  String get skillReleaseTensionDetail;

  /// No description provided for @callTrustedIndividual.
  ///
  /// In en, this message translates to:
  /// **'Trusted individual'**
  String get callTrustedIndividual;

  /// No description provided for @crisisLine.
  ///
  /// In en, this message translates to:
  /// **'Crisis line'**
  String get crisisLine;

  /// No description provided for @searchSkillsHint.
  ///
  /// In en, this message translates to:
  /// **'Search skills...'**
  String get searchSkillsHint;

  /// No description provided for @noMatchingSkills.
  ///
  /// In en, this message translates to:
  /// **'No matching skills found.'**
  String get noMatchingSkills;

  /// No description provided for @startSkillChain.
  ///
  /// In en, this message translates to:
  /// **'Start chain'**
  String get startSkillChain;

  /// No description provided for @skillChainStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String skillChainStepOf(int step, int total);

  /// No description provided for @openSkillGuide.
  ///
  /// In en, this message translates to:
  /// **'Open guide'**
  String get openSkillGuide;

  /// No description provided for @archiveSkillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Archive skill'**
  String get archiveSkillTooltip;

  /// No description provided for @favoritedCannotBeArchivedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Skills in your chain cannot be archived.'**
  String get favoritedCannotBeArchivedTooltip;

  /// No description provided for @skillArchivedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Skill \"{name}\" archived.'**
  String skillArchivedSnackbar(String name);

  /// No description provided for @weeklyMatrixSection.
  ///
  /// In en, this message translates to:
  /// **'Weekly table'**
  String get weeklyMatrixSection;

  /// No description provided for @matrixMetric.
  ///
  /// In en, this message translates to:
  /// **''**
  String get matrixMetric;

  /// No description provided for @tensionPatternsSection.
  ///
  /// In en, this message translates to:
  /// **'Tension pattern'**
  String get tensionPatternsSection;

  /// No description provided for @currentWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'Current week'**
  String get currentWeekLabel;

  /// No description provided for @previousWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get previousWeekLabel;

  /// No description provided for @reviewHighTensionThreshold.
  ///
  /// In en, this message translates to:
  /// **'High tension (≥ 7)'**
  String get reviewHighTensionThreshold;

  /// No description provided for @dailyEntriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily entries'**
  String get dailyEntriesLabel;

  /// No description provided for @reviewCrisisSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly crisis analyses'**
  String get reviewCrisisSummaryTitle;

  /// No description provided for @reviewDissociationSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Dissociation diary'**
  String get reviewDissociationSummaryTitle;

  /// No description provided for @seeDissociationDiary.
  ///
  /// In en, this message translates to:
  /// **'see dissociation diary'**
  String get seeDissociationDiary;

  /// No description provided for @reviewSkillsBehaviorTitle.
  ///
  /// In en, this message translates to:
  /// **'Skills & behavior'**
  String get reviewSkillsBehaviorTitle;

  /// No description provided for @reviewCompletenessTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly completeness'**
  String get reviewCompletenessTitle;

  /// No description provided for @reviewDaysSinceTitle.
  ///
  /// In en, this message translates to:
  /// **'Days since problem behavior'**
  String get reviewDaysSinceTitle;

  /// No description provided for @reviewDaysSinceLabel.
  ///
  /// In en, this message translates to:
  /// **'Days without {behavior}'**
  String reviewDaysSinceLabel(String behavior);

  /// No description provided for @reviewSelectBehaviorLabel.
  ///
  /// In en, this message translates to:
  /// **'Select problem behavior'**
  String get reviewSelectBehaviorLabel;

  /// No description provided for @reviewNoBehaviorActionYet.
  ///
  /// In en, this message translates to:
  /// **'No action recorded yet'**
  String get reviewNoBehaviorActionYet;

  /// No description provided for @review28DaysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Last 4 weeks (28 days)'**
  String get review28DaysSubtitle;

  /// No description provided for @reviewCurveLabel.
  ///
  /// In en, this message translates to:
  /// **'Curve'**
  String get reviewCurveLabel;

  /// No description provided for @reviewLogLabel.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get reviewLogLabel;

  /// No description provided for @reviewThoughtDays.
  ///
  /// In en, this message translates to:
  /// **'Thought of'**
  String get reviewThoughtDays;

  /// No description provided for @reviewTriedDays.
  ///
  /// In en, this message translates to:
  /// **'Tried'**
  String get reviewTriedDays;

  /// No description provided for @reviewAvgHelpfulness.
  ///
  /// In en, this message translates to:
  /// **'Avg tried'**
  String get reviewAvgHelpfulness;

  /// No description provided for @reviewAvgUrge.
  ///
  /// In en, this message translates to:
  /// **'Avg urge'**
  String get reviewAvgUrge;

  /// No description provided for @reviewActionDays.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get reviewActionDays;

  /// No description provided for @exportVectorPdfTooltip.
  ///
  /// In en, this message translates to:
  /// **'Export weekly protocol and tension curves as PDF'**
  String get exportVectorPdfTooltip;

  /// No description provided for @reviewPdfSaved.
  ///
  /// In en, this message translates to:
  /// **'Review PDF saved to {path}'**
  String reviewPdfSaved(String path);

  /// No description provided for @openPdfAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openPdfAction;

  /// No description provided for @globalSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Global Settings'**
  String get globalSettingsTitle;

  /// No description provided for @goalsSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal Settings'**
  String get goalsSettingsTitle;

  /// No description provided for @curveSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Curve Settings'**
  String get curveSettingsTitle;

  /// No description provided for @logSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Settings'**
  String get logSettingsTitle;

  /// No description provided for @reviewSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Review Settings'**
  String get reviewSettingsTitle;

  /// No description provided for @languageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @languageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @languageDe.
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get languageDe;

  /// No description provided for @themeSystemRegular.
  ///
  /// In en, this message translates to:
  /// **'Follow system (regular)'**
  String get themeSystemRegular;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @defaultTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Default launch tab'**
  String get defaultTabTitle;

  /// No description provided for @userNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get userNameLabel;

  /// No description provided for @userNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name (optional)'**
  String get userNameHint;

  /// No description provided for @dayCycleTitle.
  ///
  /// In en, this message translates to:
  /// **'Your day cycle'**
  String get dayCycleTitle;

  /// No description provided for @dayCycleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose when your 24-hour day begins. The tension curve will adjust accordingly.'**
  String get dayCycleSubtitle;

  /// No description provided for @saveDayCycle.
  ///
  /// In en, this message translates to:
  /// **'Save day cycle'**
  String get saveDayCycle;

  /// No description provided for @weekStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Week start day'**
  String get weekStartTitle;

  /// No description provided for @weekStartDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'First day of the week'**
  String get weekStartDialogTitle;

  /// No description provided for @weekStartShiftTitle.
  ///
  /// In en, this message translates to:
  /// **'Shift existing weekly data?'**
  String get weekStartShiftTitle;

  /// No description provided for @weekStartShiftBody.
  ///
  /// In en, this message translates to:
  /// **'Choose whether to shift existing weekly goals backwards or forwards to the new {startDay} – {endDay} weeks. Weekly highlights automatically stay with the week containing their logged day.'**
  String weekStartShiftBody(String startDay, String endDay);

  /// No description provided for @weekStartShiftBackward.
  ///
  /// In en, this message translates to:
  /// **'Backwards (-{days} {days, plural, =1{day} other{days}})'**
  String weekStartShiftBackward(int days);

  /// No description provided for @weekStartShiftForward.
  ///
  /// In en, this message translates to:
  /// **'Forwards (+{days} {days, plural, =1{day} other{days}})'**
  String weekStartShiftForward(int days);

  /// No description provided for @showTensionDotNumbersLabel.
  ///
  /// In en, this message translates to:
  /// **'Show numbers on tension points'**
  String get showTensionDotNumbersLabel;

  /// No description provided for @showDissociationDiaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Enable dissociation features'**
  String get showDissociationDiaryLabel;

  /// No description provided for @showDissociationDiarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enables the dissociation diary, anti-dissociation skill chain, dissociation skills tab, and the relvant pages in the PDF export.'**
  String get showDissociationDiarySubtitle;

  /// No description provided for @curveLockSection.
  ///
  /// In en, this message translates to:
  /// **'Curve lock'**
  String get curveLockSection;

  /// No description provided for @curveLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Protects past days from accidental edits.'**
  String get curveLockSubtitle;

  /// No description provided for @curveLockAllOff.
  ///
  /// In en, this message translates to:
  /// **'Lock nothing'**
  String get curveLockAllOff;

  /// No description provided for @curveLockAllOffDesc.
  ///
  /// In en, this message translates to:
  /// **'Does not lock any days.'**
  String get curveLockAllOffDesc;

  /// No description provided for @curveLockOnIfEntry.
  ///
  /// In en, this message translates to:
  /// **'Past days with entries'**
  String get curveLockOnIfEntry;

  /// No description provided for @curveLockOnIfEntryDesc.
  ///
  /// In en, this message translates to:
  /// **'Locks past days that have at least one entry.'**
  String get curveLockOnIfEntryDesc;

  /// No description provided for @curveLockAllOn.
  ///
  /// In en, this message translates to:
  /// **'Past days'**
  String get curveLockAllOn;

  /// No description provided for @curveLockAllOnDesc.
  ///
  /// In en, this message translates to:
  /// **'Locks all past days.'**
  String get curveLockAllOnDesc;

  /// No description provided for @curveLockLockedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tap to unlock'**
  String get curveLockLockedTooltip;

  /// No description provided for @curveLockUnlockedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tap to lock'**
  String get curveLockUnlockedTooltip;

  /// No description provided for @curveLockOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get curveLockOpenTooltip;

  /// No description provided for @goalsLockSection.
  ///
  /// In en, this message translates to:
  /// **'Goals lock'**
  String get goalsLockSection;

  /// No description provided for @goalsLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Protects past goals from accidental edits.'**
  String get goalsLockSubtitle;

  /// No description provided for @goalsLockStrict.
  ///
  /// In en, this message translates to:
  /// **'Past days & weeks'**
  String get goalsLockStrict;

  /// No description provided for @goalsLockStrictDesc.
  ///
  /// In en, this message translates to:
  /// **'Locks all past daily and weekly goals.'**
  String get goalsLockStrictDesc;

  /// No description provided for @goalsLockEmptyUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Filled past days & weeks'**
  String get goalsLockEmptyUnlocked;

  /// No description provided for @goalsLockEmptyUnlockedDesc.
  ///
  /// In en, this message translates to:
  /// **'Locks all past daily and weekly goals with entries.'**
  String get goalsLockEmptyUnlockedDesc;

  /// No description provided for @goalsLockPastWeeksOnly.
  ///
  /// In en, this message translates to:
  /// **'Other weeks'**
  String get goalsLockPastWeeksOnly;

  /// No description provided for @goalsLockPastWeeksOnlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Locks all goals outside the current week.'**
  String get goalsLockPastWeeksOnlyDesc;

  /// No description provided for @goalsLockPastWeeksEmptyUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Filled other weeks'**
  String get goalsLockPastWeeksEmptyUnlocked;

  /// No description provided for @goalsLockPastWeeksEmptyUnlockedDesc.
  ///
  /// In en, this message translates to:
  /// **'Locks all filled goals outside the current week.'**
  String get goalsLockPastWeeksEmptyUnlockedDesc;

  /// No description provided for @goalsLockAllOff.
  ///
  /// In en, this message translates to:
  /// **'Lock nothing'**
  String get goalsLockAllOff;

  /// No description provided for @goalsLockAllOffDesc.
  ///
  /// In en, this message translates to:
  /// **'Does not lock any goals.'**
  String get goalsLockAllOffDesc;

  /// No description provided for @logLockSection.
  ///
  /// In en, this message translates to:
  /// **'Log lock'**
  String get logLockSection;

  /// No description provided for @logLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Protects past logs from accidental edits.'**
  String get logLockSubtitle;

  /// No description provided for @logLockPastDays.
  ///
  /// In en, this message translates to:
  /// **'All past days'**
  String get logLockPastDays;

  /// No description provided for @logLockPastDaysDesc.
  ///
  /// In en, this message translates to:
  /// **'Locks all past daily logs.'**
  String get logLockPastDaysDesc;

  /// No description provided for @logLockAllOff.
  ///
  /// In en, this message translates to:
  /// **'Lock nothing'**
  String get logLockAllOff;

  /// No description provided for @logLockAllOffDesc.
  ///
  /// In en, this message translates to:
  /// **'Does not lock any daily logs.'**
  String get logLockAllOffDesc;

  /// No description provided for @allowPartialToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow partial (~) option'**
  String get allowPartialToggleLabel;

  /// No description provided for @allowPartialThoughtLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow partial (~) for “Thought of it”'**
  String get allowPartialThoughtLabel;

  /// No description provided for @allowPartialActionLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow partial (~) for “Action taken”'**
  String get allowPartialActionLabel;

  /// No description provided for @layoutCustomizationTitle.
  ///
  /// In en, this message translates to:
  /// **'Protocol layout & items'**
  String get layoutCustomizationTitle;

  /// No description provided for @customizeLayoutButton.
  ///
  /// In en, this message translates to:
  /// **'Customize layout'**
  String get customizeLayoutButton;

  /// No description provided for @resetLayoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset all fields and sections to standard DBT protocol?'**
  String get resetLayoutConfirm;

  /// No description provided for @addField.
  ///
  /// In en, this message translates to:
  /// **'Add custom field'**
  String get addField;

  /// No description provided for @editItem.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get editItem;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Field name'**
  String get fieldTitle;

  /// No description provided for @fieldType.
  ///
  /// In en, this message translates to:
  /// **'Field type'**
  String get fieldType;

  /// No description provided for @typeText.
  ///
  /// In en, this message translates to:
  /// **'Free text'**
  String get typeText;

  /// No description provided for @typeScale.
  ///
  /// In en, this message translates to:
  /// **'Scale slider'**
  String get typeScale;

  /// No description provided for @typeToggle.
  ///
  /// In en, this message translates to:
  /// **'Yes/No selection'**
  String get typeToggle;

  /// No description provided for @typeNumber.
  ///
  /// In en, this message translates to:
  /// **'Number input'**
  String get typeNumber;

  /// No description provided for @hintBehavior.
  ///
  /// In en, this message translates to:
  /// **'e.g. Self-harm'**
  String get hintBehavior;

  /// No description provided for @hintSkill.
  ///
  /// In en, this message translates to:
  /// **'e.g. Thought stopping'**
  String get hintSkill;

  /// No description provided for @weeklyHighlightTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Weekly highlight title (optional)'**
  String get weeklyHighlightTitleLabel;

  /// No description provided for @weeklyHighlightTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Best moment of the week'**
  String get weeklyHighlightTitleHint;

  /// No description provided for @deleteCustomItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete category permanently?'**
  String get deleteCustomItemTitle;

  /// No description provided for @deleteCustomItemConfirm.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{title}\"? This cannot be undone.'**
  String deleteCustomItemConfirm(String title);

  /// No description provided for @nameCannotBeBlankOrDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be blank or duplicate an existing item.'**
  String get nameCannotBeBlankOrDuplicate;

  /// No description provided for @interpretationLabel.
  ///
  /// In en, this message translates to:
  /// **'Interpretation'**
  String get interpretationLabel;

  /// No description provided for @interpretationPositive.
  ///
  /// In en, this message translates to:
  /// **'Positive (higher = better)'**
  String get interpretationPositive;

  /// No description provided for @interpretationNegative.
  ///
  /// In en, this message translates to:
  /// **'Negative (higher = worse)'**
  String get interpretationNegative;

  /// No description provided for @interpretationNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get interpretationNeutral;

  /// No description provided for @interpretationCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom (own colors)'**
  String get interpretationCustom;

  /// No description provided for @scaleMinLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get scaleMinLabel;

  /// No description provided for @scaleMaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Maximum (max. 6)'**
  String get scaleMaxLabel;

  /// No description provided for @scaleStepValuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Meaning of scale values'**
  String get scaleStepValuesTitle;

  /// No description provided for @scaleStepValuesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Describe what each number means (Optional):'**
  String get scaleStepValuesSubtitle;

  /// No description provided for @colorPositiveGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorPositiveGreen;

  /// No description provided for @colorDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get colorDefault;

  /// No description provided for @colorAmber.
  ///
  /// In en, this message translates to:
  /// **'Yellow / Warning'**
  String get colorAmber;

  /// No description provided for @colorCoral.
  ///
  /// In en, this message translates to:
  /// **'Coral / Critical'**
  String get colorCoral;

  /// No description provided for @substantiveMeaningHint.
  ///
  /// In en, this message translates to:
  /// **'Enter meaning...'**
  String get substantiveMeaningHint;

  /// No description provided for @unitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit (optional)'**
  String get unitLabel;

  /// No description provided for @unitHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. ml, kg, \$'**
  String get unitHint;

  /// No description provided for @unitPrefixLabel.
  ///
  /// In en, this message translates to:
  /// **'Display unit before value (e.g. \$400)'**
  String get unitPrefixLabel;

  /// No description provided for @unitPreLabel.
  ///
  /// In en, this message translates to:
  /// **'pre'**
  String get unitPreLabel;

  /// No description provided for @unitPostLabel.
  ///
  /// In en, this message translates to:
  /// **'post'**
  String get unitPostLabel;

  /// No description provided for @numberRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Number range (optional)'**
  String get numberRangeLabel;

  /// No description provided for @numberMinLabel.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get numberMinLabel;

  /// No description provided for @numberMaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get numberMaxLabel;

  /// No description provided for @invalidNumberRange.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid integers with minimum < maximum.'**
  String get invalidNumberRange;

  /// No description provided for @placeholderTextLabel.
  ///
  /// In en, this message translates to:
  /// **'Placeholder text (optional)'**
  String get placeholderTextLabel;

  /// No description provided for @placeholderTextHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. What happened?'**
  String get placeholderTextHint;

  /// No description provided for @numberStepsLabel.
  ///
  /// In en, this message translates to:
  /// **'Quick +/- buttons (optional)'**
  String get numberStepsLabel;

  /// No description provided for @numberStepsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. -100, -10, 10, 100'**
  String get numberStepsHint;

  /// No description provided for @invalidNumberSteps.
  ///
  /// In en, this message translates to:
  /// **'Quick buttons must be comma-separated non-zero integers (e.g. -10, 10).'**
  String get invalidNumberSteps;

  /// No description provided for @customizeReviewLayoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize review'**
  String get customizeReviewLayoutTitle;

  /// No description provided for @reviewBehaviorSection.
  ///
  /// In en, this message translates to:
  /// **'Display & behavior'**
  String get reviewBehaviorSection;

  /// No description provided for @reviewCollapseIncompleteGoals.
  ///
  /// In en, this message translates to:
  /// **'Start weekly goals collapsed during current week'**
  String get reviewCollapseIncompleteGoals;

  /// No description provided for @reviewCollapseIncompleteEvents.
  ///
  /// In en, this message translates to:
  /// **'Start events of the week collapsed during current week'**
  String get reviewCollapseIncompleteEvents;

  /// No description provided for @reviewShowDailyGoals.
  ///
  /// In en, this message translates to:
  /// **'Show daily goals under weekly goals'**
  String get reviewShowDailyGoals;

  /// No description provided for @reviewShowDailyEntries.
  ///
  /// In en, this message translates to:
  /// **'Show daily entries under events of the week'**
  String get reviewShowDailyEntries;

  /// No description provided for @notificationsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsSectionTitle;

  /// No description provided for @addNotification.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get addNotification;

  /// No description provided for @noNotificationsConfigured.
  ///
  /// In en, this message translates to:
  /// **'No reminders set.'**
  String get noNotificationsConfigured;

  /// No description provided for @deleteNotificationTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete reminder'**
  String get deleteNotificationTooltip;

  /// No description provided for @remindersActiveSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reminder active} other{{count} reminders active}}'**
  String remindersActiveSummary(int count);

  /// No description provided for @goalNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remind you to set your daily goal.'**
  String get goalNotificationsSubtitle;

  /// No description provided for @curveNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remind you to log your current tension level.'**
  String get curveNotificationsSubtitle;

  /// No description provided for @logNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remind you to complete your daily log and review your daily goal.'**
  String get logNotificationsSubtitle;

  /// No description provided for @notificationsUnavailableLinux.
  ///
  /// In en, this message translates to:
  /// **'Recurring notifications are not available on this device.'**
  String get notificationsUnavailableLinux;

  /// No description provided for @notificationsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Notifications are unavailable on this device.'**
  String get notificationsUnavailable;

  /// No description provided for @crisisSafetySection.
  ///
  /// In en, this message translates to:
  /// **'Crisis safety'**
  String get crisisSafetySection;

  /// No description provided for @popupRecencyWindow.
  ///
  /// In en, this message translates to:
  /// **'Time window for skills popup'**
  String get popupRecencyWindow;

  /// No description provided for @minutesUnit.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesUnit;

  /// No description provided for @showContactsSwitch.
  ///
  /// In en, this message translates to:
  /// **'Show buttons for trusted individual and crisis hotline'**
  String get showContactsSwitch;

  /// No description provided for @trustedContactNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Trusted individual number'**
  String get trustedContactNumberLabel;

  /// No description provided for @crisisHotlineNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Crisis hotline number'**
  String get crisisHotlineNumberLabel;

  /// No description provided for @notSetLabel.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSetLabel;

  /// No description provided for @defaultNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Default: {number}'**
  String defaultNumberHint(String number);

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get phoneNumberHint;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number (at least 3 digits).'**
  String get invalidPhoneNumber;

  /// No description provided for @numberCopiedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Copied {number} to clipboard'**
  String numberCopiedSnackbar(String number);

  /// No description provided for @backupSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup & Export'**
  String get backupSectionTitle;

  /// No description provided for @backupSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create an encrypted backup of your data or restore an existing one.'**
  String get backupSectionSubtitle;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get exportBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get restoreBackup;

  /// No description provided for @backupPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get backupPasswordTitle;

  /// No description provided for @backupPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Required to encrypt or restore your backup.'**
  String get backupPasswordHint;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Encrypted backup saved to {path}'**
  String backupSaved(String path);

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {error}'**
  String backupFailed(String error);

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored. Restart logbook to refresh entries.'**
  String get backupRestored;

  /// No description provided for @backupRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not restore that backup. Check the password and file.'**
  String get backupRestoreFailed;

  /// No description provided for @privateByDesignTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get privateByDesignTitle;

  /// No description provided for @privateByDesignBody.
  ///
  /// In en, this message translates to:
  /// **'Your settings and data are stored only in the local database. No connection to external servers is made.'**
  String get privateByDesignBody;

  /// No description provided for @privacyPolicyLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Read full privacy policy'**
  String get privacyPolicyLinkLabel;

  /// No description provided for @medicalDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Not a medical device'**
  String get medicalDisclaimerTitle;

  /// No description provided for @medicalDisclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'Logbook is a personal self-tracking companion for DBT therapy. It is not a medical device and does not replace professional medical, psychological, or emergency care.'**
  String get medicalDisclaimerBody;

  /// No description provided for @pdfWeeklyProtocolTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly Protocol'**
  String get pdfWeeklyProtocolTitle;

  /// No description provided for @pdfWeekOf.
  ///
  /// In en, this message translates to:
  /// **'Week of {day}.{month}.{year}'**
  String pdfWeekOf(int day, int month, int year);

  /// No description provided for @pdfMostPleasantWeek.
  ///
  /// In en, this message translates to:
  /// **'Most pleasant event of the week:'**
  String get pdfMostPleasantWeek;

  /// No description provided for @pdfMostUnpleasantWeek.
  ///
  /// In en, this message translates to:
  /// **'Most unpleasant event of the week:'**
  String get pdfMostUnpleasantWeek;

  /// No description provided for @pdfMostSelfEfficaciousWeek.
  ///
  /// In en, this message translates to:
  /// **'Self-efficacious moment of the week:'**
  String get pdfMostSelfEfficaciousWeek;

  /// No description provided for @pdfWeeklyHighlightFor.
  ///
  /// In en, this message translates to:
  /// **'{title} (week):'**
  String pdfWeeklyHighlightFor(String title);

  /// No description provided for @pdfTensionCurveTitle.
  ///
  /// In en, this message translates to:
  /// **'Tension Curve'**
  String get pdfTensionCurveTitle;

  /// No description provided for @pdfTensionScaleLabel.
  ///
  /// In en, this message translates to:
  /// **'Tension 1 - 10'**
  String get pdfTensionScaleLabel;

  /// No description provided for @pdfHourlyPointsLogged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tension point logged.} other{{count} tension points logged.}}'**
  String pdfHourlyPointsLogged(int count);

  /// No description provided for @pdfNoPointsLogged.
  ///
  /// In en, this message translates to:
  /// **'No tension points logged.'**
  String get pdfNoPointsLogged;

  /// No description provided for @pdfDayCycle.
  ///
  /// In en, this message translates to:
  /// **'Day cycle'**
  String get pdfDayCycle;

  /// No description provided for @pdfGoalsAndNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly & Daily Goals'**
  String get pdfGoalsAndNotesTitle;

  /// No description provided for @pdfTherapistNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Therapist Notes'**
  String get pdfTherapistNotesLabel;

  /// No description provided for @pdfBezugspflegeNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Bezugspflege Notes'**
  String get pdfBezugspflegeNotesLabel;

  /// No description provided for @pdfGoalColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get pdfGoalColumnLabel;

  /// No description provided for @pdfStatusColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get pdfStatusColumnLabel;

  /// No description provided for @pdfDissociationTitle.
  ///
  /// In en, this message translates to:
  /// **'Dissociation Diary'**
  String get pdfDissociationTitle;

  /// No description provided for @pdfColDateTime.
  ///
  /// In en, this message translates to:
  /// **'Date/Time'**
  String get pdfColDateTime;

  /// No description provided for @pdfColSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Dissociative symptoms'**
  String get pdfColSymptoms;

  /// No description provided for @pdfColIntensity.
  ///
  /// In en, this message translates to:
  /// **'Intensity 1 - 10'**
  String get pdfColIntensity;

  /// No description provided for @pdfColVulnerability.
  ///
  /// In en, this message translates to:
  /// **'General vulnerability'**
  String get pdfColVulnerability;

  /// No description provided for @pdfColTriggers.
  ///
  /// In en, this message translates to:
  /// **'Triggers'**
  String get pdfColTriggers;

  /// No description provided for @pdfColEarlyWarnings.
  ///
  /// In en, this message translates to:
  /// **'Early warning signs'**
  String get pdfColEarlyWarnings;

  /// No description provided for @pdfColConsequences.
  ///
  /// In en, this message translates to:
  /// **'Consequences'**
  String get pdfColConsequences;

  /// No description provided for @pdfColSkillsHelpful.
  ///
  /// In en, this message translates to:
  /// **'Skills tried?\nHow helpful?'**
  String get pdfColSkillsHelpful;

  /// No description provided for @notificationLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Log'**
  String get notificationLogTitle;

  /// No description provided for @notificationLogBody.
  ///
  /// In en, this message translates to:
  /// **'Remember to fill out your daily log and review your daily goal.'**
  String get notificationLogBody;

  /// No description provided for @notificationLogChannelName.
  ///
  /// In en, this message translates to:
  /// **'Daily log check-ins'**
  String get notificationLogChannelName;

  /// No description provided for @notificationLogChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to fill out your daily log.'**
  String get notificationLogChannelDescription;

  /// No description provided for @notificationCurveTitle.
  ///
  /// In en, this message translates to:
  /// **'Tension Curve'**
  String get notificationCurveTitle;

  /// No description provided for @notificationCurveBody.
  ///
  /// In en, this message translates to:
  /// **'How high is your tension right now?'**
  String get notificationCurveBody;

  /// No description provided for @notificationCurveChannelName.
  ///
  /// In en, this message translates to:
  /// **'Tension curve check-ins'**
  String get notificationCurveChannelName;

  /// No description provided for @notificationCurveChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to log your current tension level.'**
  String get notificationCurveChannelDescription;

  /// No description provided for @notificationGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Set daily goal'**
  String get notificationGoalTitle;

  /// No description provided for @notificationGoalBody.
  ///
  /// In en, this message translates to:
  /// **'What would you like to achieve or put into practice today?'**
  String get notificationGoalBody;

  /// No description provided for @notificationGoalChannelName.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get notificationGoalChannelName;

  /// No description provided for @notificationGoalChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to set your daily goal.'**
  String get notificationGoalChannelDescription;

  /// No description provided for @skillsChainTitle.
  ///
  /// In en, this message translates to:
  /// **'Skill Chain'**
  String get skillsChainTitle;

  /// No description provided for @skillsChainHighStressTitle.
  ///
  /// In en, this message translates to:
  /// **'High-Stress Chain'**
  String get skillsChainHighStressTitle;

  /// No description provided for @skillsChainDissociationTitle.
  ///
  /// In en, this message translates to:
  /// **'Anti-Dissociation Chain'**
  String get skillsChainDissociationTitle;

  /// No description provided for @skillsTabHighTension.
  ///
  /// In en, this message translates to:
  /// **'High Tension'**
  String get skillsTabHighTension;

  /// No description provided for @skillsTabDissociation.
  ///
  /// In en, this message translates to:
  /// **'Dissociation'**
  String get skillsTabDissociation;

  /// No description provided for @skillsCustomDeleteBlockedInOtherChain.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete: used in the other tab’s skill chain.'**
  String get skillsCustomDeleteBlockedInOtherChain;

  /// No description provided for @skillsCustomDeleteOtherTabWarning.
  ///
  /// In en, this message translates to:
  /// **'“{name}” is still active in the other tab. Deleting it will remove it from both tabs.'**
  String skillsCustomDeleteOtherTabWarning(String name);

  /// No description provided for @skillsChainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap a skill to open instructions.'**
  String get skillsChainSubtitle;

  /// No description provided for @skillsChainEmergencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap a skill to open instructions:'**
  String get skillsChainEmergencySubtitle;

  /// No description provided for @skillsSwipeToSwitchChainHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe left or right to switch chain'**
  String get skillsSwipeToSwitchChainHint;

  /// No description provided for @skillsCrisisCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'High-Stress (> 70%)'**
  String get skillsCrisisCategoryTitle;

  /// No description provided for @skillsCrisisCategorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Skills for acute high tension'**
  String get skillsCrisisCategorySubtitle;

  /// No description provided for @skillsStressToleranceCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Crisis Coping'**
  String get skillsStressToleranceCategoryTitle;

  /// No description provided for @skillsStressToleranceCategorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Skills for meaningful action in difficult situations'**
  String get skillsStressToleranceCategorySubtitle;

  /// No description provided for @skillsEmotionCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Emotion Regulation'**
  String get skillsEmotionCategoryTitle;

  /// No description provided for @skillsEmotionCategorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Skills for understanding and managing emotions'**
  String get skillsEmotionCategorySubtitle;

  /// No description provided for @skillsMindfulnessCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Mindfulness Exercises'**
  String get skillsMindfulnessCategoryTitle;

  /// No description provided for @skillsMindfulnessCategorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Skills for increasing presence and self-awareness.'**
  String get skillsMindfulnessCategorySubtitle;

  /// No description provided for @skillsEmptyCategory.
  ///
  /// In en, this message translates to:
  /// **'No active skills in this category. Click [+] to add skills.'**
  String get skillsEmptyCategory;

  /// No description provided for @skillsCustomBadge.
  ///
  /// In en, this message translates to:
  /// **'Custom skill'**
  String get skillsCustomBadge;

  /// No description provided for @skillsAddSkillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add skill'**
  String get skillsAddSkillTooltip;

  /// No description provided for @skillsAssignToChainTooltip.
  ///
  /// In en, this message translates to:
  /// **'Assign to skill chain'**
  String get skillsAssignToChainTooltip;

  /// No description provided for @skillsAssignToHighStressTooltip.
  ///
  /// In en, this message translates to:
  /// **'Assign to high-stress chain'**
  String get skillsAssignToHighStressTooltip;

  /// No description provided for @skillsAssignToDissociationTooltip.
  ///
  /// In en, this message translates to:
  /// **'Assign to anti-dissociation chain'**
  String get skillsAssignToDissociationTooltip;

  /// No description provided for @skillsAssignSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Assign to Skill Chain'**
  String get skillsAssignSheetTitle;

  /// No description provided for @skillsAssignHighStressSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'High-Stress Chain'**
  String get skillsAssignHighStressSheetTitle;

  /// No description provided for @skillsAssignDissociationSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Anti-Dissociation Chain'**
  String get skillsAssignDissociationSheetTitle;

  /// No description provided for @skillsAssignSelectedPrefix.
  ///
  /// In en, this message translates to:
  /// **'Selected:'**
  String get skillsAssignSelectedPrefix;

  /// No description provided for @skillsAssignRecommendation.
  ///
  /// In en, this message translates to:
  /// **'Recommendation: Use slots 1–3 for high-stress skills (> 70%) and slots 4–5 (optional) for crisis coping or emotion regulation.'**
  String get skillsAssignRecommendation;

  /// No description provided for @skillsAssignDissociationRecommendation.
  ///
  /// In en, this message translates to:
  /// **'Assign grounding and sensory skills that help you reconnect when dissociating.'**
  String get skillsAssignDissociationRecommendation;

  /// No description provided for @skillsSlot1Rec.
  ///
  /// In en, this message translates to:
  /// **'Slot 1: High stress (e.g. sensory emergency stop)'**
  String get skillsSlot1Rec;

  /// No description provided for @skillsSlot2Rec.
  ///
  /// In en, this message translates to:
  /// **'Slot 2: High stress (e.g. calm body / breathing)'**
  String get skillsSlot2Rec;

  /// No description provided for @skillsSlot3Rec.
  ///
  /// In en, this message translates to:
  /// **'Slot 3: High stress (e.g. cognitive distraction / movement)'**
  String get skillsSlot3Rec;

  /// No description provided for @skillsSlot4Rec.
  ///
  /// In en, this message translates to:
  /// **'Slot 4: Crisis coping / emotion regulation'**
  String get skillsSlot4Rec;

  /// No description provided for @skillsSlot5Rec.
  ///
  /// In en, this message translates to:
  /// **'Slot 5 (optional): Crisis coping / emotion regulation'**
  String get skillsSlot5Rec;

  /// No description provided for @skillsSlotUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Not yet assigned'**
  String get skillsSlotUnassigned;

  /// No description provided for @skillsAddSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Skill'**
  String get skillsAddSheetTitle;

  /// No description provided for @skillsFromTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose from templates:'**
  String get skillsFromTemplatesTitle;

  /// No description provided for @skillsAllTemplatesAdded.
  ///
  /// In en, this message translates to:
  /// **'All predefined skills of this category are already active.'**
  String get skillsAllTemplatesAdded;

  /// No description provided for @skillsCreateCustomButton.
  ///
  /// In en, this message translates to:
  /// **'Create custom skill'**
  String get skillsCreateCustomButton;

  /// No description provided for @skillsCreateCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Custom Skill'**
  String get skillsCreateCustomTitle;

  /// No description provided for @skillsCustomNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Skill name'**
  String get skillsCustomNameLabel;

  /// No description provided for @skillsCustomChooseIcon.
  ///
  /// In en, this message translates to:
  /// **'Choose icon:'**
  String get skillsCustomChooseIcon;

  /// No description provided for @skillsCustomDescLabel.
  ///
  /// In en, this message translates to:
  /// **'Description / Instructions'**
  String get skillsCustomDescLabel;

  /// No description provided for @skillsCustomCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get skillsCustomCancelAction;

  /// No description provided for @skillsCustomCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get skillsCustomCreateAction;

  /// No description provided for @skillsCustomDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete skill'**
  String get skillsCustomDeleteAction;

  /// No description provided for @skillsCustomInstructionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your personal instructions:'**
  String get skillsCustomInstructionsTitle;

  /// No description provided for @skillsCustomNoDesc.
  ///
  /// In en, this message translates to:
  /// **'No additional description provided.'**
  String get skillsCustomNoDesc;

  /// No description provided for @skillsTimerStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get skillsTimerStartLabel;

  /// No description provided for @skillsAddCustomSubSkillButton.
  ///
  /// In en, this message translates to:
  /// **'Add custom option'**
  String get skillsAddCustomSubSkillButton;

  /// No description provided for @skillsCustomSubSkillTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get skillsCustomSubSkillTitleLabel;

  /// No description provided for @skillsCustomSubSkillDescLabel.
  ///
  /// In en, this message translates to:
  /// **'Short description'**
  String get skillsCustomSubSkillDescLabel;

  /// No description provided for @skillsCustomSubSkillCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Sense / Area'**
  String get skillsCustomSubSkillCategoryLabel;

  /// No description provided for @skillsCustomSubSkillTimerLabel.
  ///
  /// In en, this message translates to:
  /// **'Timer in seconds (optional)'**
  String get skillsCustomSubSkillTimerLabel;

  /// No description provided for @skillsPacedBreathingRhythm.
  ///
  /// In en, this message translates to:
  /// **'Breathing rhythm'**
  String get skillsPacedBreathingRhythm;

  /// No description provided for @skillsPacedInhale.
  ///
  /// In en, this message translates to:
  /// **'Inhale...\n(3 sec.)'**
  String get skillsPacedInhale;

  /// No description provided for @skillsPacedHold.
  ///
  /// In en, this message translates to:
  /// **'Hold...\n(1 sec.)'**
  String get skillsPacedHold;

  /// No description provided for @skillsPacedExhale.
  ///
  /// In en, this message translates to:
  /// **'Exhale...\n(5 sec.)'**
  String get skillsPacedExhale;

  /// No description provided for @skillsPacedPause.
  ///
  /// In en, this message translates to:
  /// **'Pause...\n(1 sec.)'**
  String get skillsPacedPause;

  /// No description provided for @skillsPacedReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to\nBreathe'**
  String get skillsPacedReady;

  /// No description provided for @skillsPacedStart.
  ///
  /// In en, this message translates to:
  /// **'Start breathing rhythm'**
  String get skillsPacedStart;

  /// No description provided for @skillsPacedStop.
  ///
  /// In en, this message translates to:
  /// **'Pause breathing cycle'**
  String get skillsPacedStop;

  /// No description provided for @skillsPacedVagusNote.
  ///
  /// In en, this message translates to:
  /// **'Prolonged exhalation lowers pulse and blood pressure.'**
  String get skillsPacedVagusNote;

  /// No description provided for @skillsWallsitsInstructionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Instructions:'**
  String get skillsWallsitsInstructionsTitle;

  /// No description provided for @skillsWallsitsInstructions.
  ///
  /// In en, this message translates to:
  /// **'1. Stand with your back flat against an open wall.\n2. Slide down until your thighs are parallel to the floor (knees at 90°).\n3. Let your arms hang loose (do not rest hands on thighs!).\n4. Hold this posture and focus all attention on the burning sensation in your quadriceps.'**
  String get skillsWallsitsInstructions;

  /// No description provided for @skillsWallsitsGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal: 60 seconds'**
  String get skillsWallsitsGoal;

  /// No description provided for @skillsWallsitsStart.
  ///
  /// In en, this message translates to:
  /// **'Start timer (60s)'**
  String get skillsWallsitsStart;

  /// No description provided for @skillsWallsitsStop.
  ///
  /// In en, this message translates to:
  /// **'Stop timer'**
  String get skillsWallsitsStop;

  /// No description provided for @skillsMathNote.
  ///
  /// In en, this message translates to:
  /// **'Continue the math chain as long as possible.'**
  String get skillsMathNote;

  /// No description provided for @skillsDistractionMathModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Math Chain'**
  String get skillsDistractionMathModeTitle;

  /// No description provided for @skillsDistractionWordsModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Word Finding'**
  String get skillsDistractionWordsModeTitle;

  /// No description provided for @skillsDistractionWordsPrefix.
  ///
  /// In en, this message translates to:
  /// **'Find as many words as possible in your head starting with'**
  String get skillsDistractionWordsPrefix;

  /// No description provided for @skillsDistractionWordsConnector.
  ///
  /// In en, this message translates to:
  /// **'in the category'**
  String get skillsDistractionWordsConnector;

  /// No description provided for @skillsDistractionWordLetters.
  ///
  /// In en, this message translates to:
  /// **'ABCDEFGHIJKLMNOPQRSTUVWZ'**
  String get skillsDistractionWordLetters;

  /// No description provided for @skillsDistractionGameModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Mini Runner Game'**
  String get skillsDistractionGameModeTitle;

  /// No description provided for @skillsDistractionGameHint.
  ///
  /// In en, this message translates to:
  /// **'Tap “Jump” to jump over blocks.'**
  String get skillsDistractionGameHint;

  /// No description provided for @skillsDistractionGameStart.
  ///
  /// In en, this message translates to:
  /// **'Start game'**
  String get skillsDistractionGameStart;

  /// No description provided for @skillsDistractionGameJump.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get skillsDistractionGameJump;

  /// No description provided for @skillsDistractionGameRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get skillsDistractionGameRestart;

  /// No description provided for @skillsPmrTenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Tense!'**
  String get skillsPmrTenseTitle;

  /// No description provided for @skillsPmrReleaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Relax...'**
  String get skillsPmrReleaseTitle;

  /// No description provided for @skillsPmrReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Get ready for PMR'**
  String get skillsPmrReadyTitle;

  /// No description provided for @skillsPmrReadyDetail.
  ///
  /// In en, this message translates to:
  /// **'5 seconds of maximum tension, followed by 15 seconds of relaxation.'**
  String get skillsPmrReadyDetail;

  /// No description provided for @skillsPmrStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start exercise'**
  String get skillsPmrStartButton;

  /// No description provided for @skillsPmrCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'All muscle groups completed!'**
  String get skillsPmrCompletedTitle;

  /// No description provided for @skillsGroundingPrompt.
  ///
  /// In en, this message translates to:
  /// **'Complete the steps one by one:'**
  String get skillsGroundingPrompt;

  /// No description provided for @skillsOppositePrompt.
  ///
  /// In en, this message translates to:
  /// **'Which emotion are you feeling right now?'**
  String get skillsOppositePrompt;

  /// No description provided for @skillsEmotionWaveNote.
  ///
  /// In en, this message translates to:
  /// **'A current emotional intensity often lasts only about 60 to 90 seconds if you let it flow through your body like a wave without fueling it further with new thoughts. Repeat the exercise if necessary.'**
  String get skillsEmotionWaveNote;

  /// No description provided for @skillsEmotionWave90s.
  ///
  /// In en, this message translates to:
  /// **'90 seconds'**
  String get skillsEmotionWave90s;

  /// No description provided for @skillsEmotionWaveStart.
  ///
  /// In en, this message translates to:
  /// **'Ride the wave'**
  String get skillsEmotionWaveStart;

  /// No description provided for @skillsEmotionWaveStop.
  ///
  /// In en, this message translates to:
  /// **'Stop surfing'**
  String get skillsEmotionWaveStop;

  /// No description provided for @skillsRadicalAcceptanceFormulaTitle.
  ///
  /// In en, this message translates to:
  /// **'Core Concept:'**
  String get skillsRadicalAcceptanceFormulaTitle;

  /// No description provided for @skillsRadicalAcceptanceFormula.
  ///
  /// In en, this message translates to:
  /// **'“And this is how it is right now.”'**
  String get skillsRadicalAcceptanceFormula;

  /// No description provided for @skillsRadicalAcceptanceDetail.
  ///
  /// In en, this message translates to:
  /// **'Radical acceptance describes an attitude of acceptance toward unchangeable facts and the emotions associated with them.\nIt does not mean approving of or giving up on a situation, but rather that you stop fighting futile battles against unchangeable facts in order to regain your ability to act.'**
  String get skillsRadicalAcceptanceDetail;

  /// No description provided for @skillsWillingHandsTitle.
  ///
  /// In en, this message translates to:
  /// **'Willing Hands'**
  String get skillsWillingHandsTitle;

  /// No description provided for @skillsWillingHandsDetail.
  ///
  /// In en, this message translates to:
  /// **'An accepting turn toward life: stay awake and open, do what is necessary and possible right now, and listen to Wise Mind instead of “forcing your head through a wall”.\n\nRest forearms loosely, turn both palms upward, and let your shoulders drop.'**
  String get skillsWillingHandsDetail;

  /// No description provided for @skillsHalfSmileTitle.
  ///
  /// In en, this message translates to:
  /// **'Tutorial'**
  String get skillsHalfSmileTitle;

  /// No description provided for @skillsHalfSmileDetail.
  ///
  /// In en, this message translates to:
  /// **'Relax your forehead, chin, neck, and shoulders (briefly tense them and then let them go). Lift the corners of your mouth slightly to form a gentle smile that is barely visible from the outside but clearly felt on the inside.'**
  String get skillsHalfSmileDetail;

  /// No description provided for @skillsWhatMakesDifferenceIntro.
  ///
  /// In en, this message translates to:
  /// **'Consciously check what is different today compared to back then. What differences exist in these areas? Is an old emotional network active?'**
  String get skillsWhatMakesDifferenceIntro;

  /// No description provided for @skillsWhatMakesDifferenceTodayHeader.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get skillsWhatMakesDifferenceTodayHeader;

  /// No description provided for @skillsWhatMakesDifferenceThenHeader.
  ///
  /// In en, this message translates to:
  /// **'Difference Question (Today vs. Then)'**
  String get skillsWhatMakesDifferenceThenHeader;

  /// No description provided for @skillsProsConsProblemHeader.
  ///
  /// In en, this message translates to:
  /// **'Problem Behavior'**
  String get skillsProsConsProblemHeader;

  /// No description provided for @skillsProsConsSkillsHeader.
  ///
  /// In en, this message translates to:
  /// **'Using Skills'**
  String get skillsProsConsSkillsHeader;

  /// No description provided for @skillsProsConsProsLabel.
  ///
  /// In en, this message translates to:
  /// **'Pros'**
  String get skillsProsConsProsLabel;

  /// No description provided for @skillsProsConsConsLabel.
  ///
  /// In en, this message translates to:
  /// **'Cons'**
  String get skillsProsConsConsLabel;

  /// No description provided for @skillsProsConsShortTermLabel.
  ///
  /// In en, this message translates to:
  /// **'Short-term'**
  String get skillsProsConsShortTermLabel;

  /// No description provided for @skillsProsConsLongTermLabel.
  ///
  /// In en, this message translates to:
  /// **'Long-term'**
  String get skillsProsConsLongTermLabel;

  /// No description provided for @skillsProsConsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add your own points …'**
  String get skillsProsConsEmptyHint;

  /// No description provided for @skillsOldWayTitle.
  ///
  /// In en, this message translates to:
  /// **'Old Way'**
  String get skillsOldWayTitle;

  /// No description provided for @skillsOldWayDetail.
  ///
  /// In en, this message translates to:
  /// **'Self-harm, substances, isolation, blame.'**
  String get skillsOldWayDetail;

  /// No description provided for @skillsNewWayTitle.
  ///
  /// In en, this message translates to:
  /// **'New Way'**
  String get skillsNewWayTitle;

  /// No description provided for @skillsNewWayDetail.
  ///
  /// In en, this message translates to:
  /// **'Use skills, self-respect, long-term life goals.'**
  String get skillsNewWayDetail;

  /// No description provided for @skillsPositiveEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'Possible ways to counterbalance'**
  String get skillsPositiveEventsTitle;

  /// No description provided for @skillsWiseMindNote.
  ///
  /// In en, this message translates to:
  /// **'Wise Mind is the inner center: The integration of Rational Mind (logic, facts) and Emotion Mind (feelings, urges).'**
  String get skillsWiseMindNote;

  /// No description provided for @skillsWiseMindImpulseTitle.
  ///
  /// In en, this message translates to:
  /// **'Centering impulse:'**
  String get skillsWiseMindImpulseTitle;

  /// No description provided for @skillsWiseMindImpulse.
  ///
  /// In en, this message translates to:
  /// **'“Breathe deeply into your abdomen. In the pause after exhaling, ask yourself: What does my Wise Mind advise me?”'**
  String get skillsWiseMindImpulse;

  /// No description provided for @skillsWiseMindButton.
  ///
  /// In en, this message translates to:
  /// **'60s Stillness & Reflection'**
  String get skillsWiseMindButton;

  /// No description provided for @skillsConnectionTetherTitle.
  ///
  /// In en, this message translates to:
  /// **'The Invisible Tether (Relationship Anchor):'**
  String get skillsConnectionTetherTitle;

  /// No description provided for @skillsConnectionTetherDetail.
  ///
  /// In en, this message translates to:
  /// **'1. Close your eyes for a moment.\n2. Think of someone (or a pet) who cares about you: A friend, pet, partner, or family member.\n3. Imagine a fine, glowing cord leading from your heart directly to this person.\n4. Notice: This connection does not break just because you are physically apart. You are not alone.'**
  String get skillsConnectionTetherDetail;

  /// No description provided for @skillsJustNoticeNote.
  ///
  /// In en, this message translates to:
  /// **'Register pure sensory input without attaching judgments. No descriptions, no judgments.'**
  String get skillsJustNoticeNote;

  /// No description provided for @skillsJustNotice2Min.
  ///
  /// In en, this message translates to:
  /// **'2 minutes of presence'**
  String get skillsJustNotice2Min;

  /// No description provided for @skillsJustNoticeStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get skillsJustNoticeStart;

  /// No description provided for @skillsJustNoticeStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get skillsJustNoticeStop;

  /// No description provided for @skillsOneMindfullyNote.
  ///
  /// In en, this message translates to:
  /// **'Do something with undivided attention. If your mind wanders: notice it without judging and return to the task at hand.'**
  String get skillsOneMindfullyNote;

  /// No description provided for @skillsOneMindfully3Min.
  ///
  /// In en, this message translates to:
  /// **'3 Minutes Focus'**
  String get skillsOneMindfully3Min;

  /// No description provided for @skillsOneMindfullyStart.
  ///
  /// In en, this message translates to:
  /// **'Start 3-minute focus'**
  String get skillsOneMindfullyStart;

  /// No description provided for @skillsOneMindfullyStop.
  ///
  /// In en, this message translates to:
  /// **'End focus'**
  String get skillsOneMindfullyStop;

  /// No description provided for @skillsBodyscanBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get skillsBodyscanBack;

  /// No description provided for @skillsBodyscanNext.
  ///
  /// In en, this message translates to:
  /// **'Next area'**
  String get skillsBodyscanNext;

  /// No description provided for @skillsBreathAwarenessNote.
  ///
  /// In en, this message translates to:
  /// **'Observe your breath. Count after each exhalation: 1, 2, ... up to 20. If distracted, start again at 1.'**
  String get skillsBreathAwarenessNote;

  /// No description provided for @skillsLeavesOnStreamNote.
  ///
  /// In en, this message translates to:
  /// **'Imagine a gently flowing woodland stream. Whenever a thought appears, place it on a falling leaf and watch it float downstream.'**
  String get skillsLeavesOnStreamNote;

  /// No description provided for @skillsLeavesOnStreamHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a distressing thought...'**
  String get skillsLeavesOnStreamHint;

  /// No description provided for @skillsOppositeActionTitle.
  ///
  /// In en, this message translates to:
  /// **'Opposite action'**
  String get skillsOppositeActionTitle;

  /// No description provided for @skillsActionUrgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Action urge'**
  String get skillsActionUrgeTitle;

  /// No description provided for @skillsBackToEmotions.
  ///
  /// In en, this message translates to:
  /// **'Back to overview'**
  String get skillsBackToEmotions;

  /// No description provided for @skillsBreathTapCircleHint.
  ///
  /// In en, this message translates to:
  /// **'Tap circle to count breaths'**
  String get skillsBreathTapCircleHint;

  /// No description provided for @skillsEditCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit skill'**
  String get skillsEditCustomTitle;

  /// No description provided for @skillsCustomSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get skillsCustomSaveAction;

  /// No description provided for @skillsMathStartBoxInstruction.
  ///
  /// In en, this message translates to:
  /// **'Keep this starting number in mind.'**
  String get skillsMathStartBoxInstruction;

  /// No description provided for @skillsMathStep1BoxTitle.
  ///
  /// In en, this message translates to:
  /// **'– 3'**
  String get skillsMathStep1BoxTitle;

  /// No description provided for @skillsMathStep1BoxInstruction.
  ///
  /// In en, this message translates to:
  /// **'Subtract 3'**
  String get skillsMathStep1BoxInstruction;

  /// No description provided for @skillsMathStep2BoxTitle.
  ///
  /// In en, this message translates to:
  /// **'× 2'**
  String get skillsMathStep2BoxTitle;

  /// No description provided for @skillsMathStep2BoxInstruction.
  ///
  /// In en, this message translates to:
  /// **'Multiply by 2'**
  String get skillsMathStep2BoxInstruction;

  /// No description provided for @skillsMathCycleRepeatInstruction.
  ///
  /// In en, this message translates to:
  /// **'Repeat the cycle mentally: – 3, then × 2, then – 3, then × 2 ...'**
  String get skillsMathCycleRepeatInstruction;

  /// No description provided for @skillsMathNewStartNumberButton.
  ///
  /// In en, this message translates to:
  /// **'New start number'**
  String get skillsMathNewStartNumberButton;

  /// No description provided for @skillsLeavesEmptyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Type a thought above\nto place it on a leaf in the stream.'**
  String get skillsLeavesEmptyPrompt;

  /// No description provided for @skillsPmrNextGroup.
  ///
  /// In en, this message translates to:
  /// **'Next group'**
  String get skillsPmrNextGroup;

  /// No description provided for @skillsPmrBodyPartsTitle.
  ///
  /// In en, this message translates to:
  /// **'Muscle groups in order:'**
  String get skillsPmrBodyPartsTitle;

  /// No description provided for @skillsRadicalAcceptanceStatementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Example statements for radical acceptance:'**
  String get skillsRadicalAcceptanceStatementsTitle;

  /// No description provided for @skillsSensoryShowFavoritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Show favorites only'**
  String get skillsSensoryShowFavoritesOnly;

  /// No description provided for @skillsSensoryNoFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorite sensory stimuli in this category yet.'**
  String get skillsSensoryNoFavorites;

  /// No description provided for @skillsSlotAssignedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'“{name}” was assigned to slot {slot} of the skill chain.'**
  String skillsSlotAssignedSnackbar(String name, int slot);

  /// No description provided for @skillsTemplateAddedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'“{name}” added.'**
  String skillsTemplateAddedSnackbar(String name);

  /// No description provided for @skillsCustomCreatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Custom skill “{name}” created.'**
  String skillsCustomCreatedSnackbar(String name);

  /// No description provided for @skillsCustomDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'“{name}” removed.'**
  String skillsCustomDeletedSnackbar(String name);

  /// No description provided for @skillsWallsitsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{sec} seconds'**
  String skillsWallsitsRemaining(int sec);

  /// No description provided for @skillsDistractionMathRule.
  ///
  /// In en, this message translates to:
  /// **'Rule: − {sub}, then × 2 (continue endlessly in your head)'**
  String skillsDistractionMathRule(int sub);

  /// No description provided for @skillsDistractionWordsPrompt.
  ///
  /// In en, this message translates to:
  /// **'Find as many words as possible in your head starting with “{letter}” in: {category}'**
  String skillsDistractionWordsPrompt(String letter, String category);

  /// No description provided for @skillsDistractionGameScore.
  ///
  /// In en, this message translates to:
  /// **'Score: {score}'**
  String skillsDistractionGameScore(int score);

  /// No description provided for @skillsDistractionGameBest.
  ///
  /// In en, this message translates to:
  /// **'All-time best: {best}'**
  String skillsDistractionGameBest(int best);

  /// No description provided for @skillsDistractionGameOver.
  ///
  /// In en, this message translates to:
  /// **'Game over! Score: {score}'**
  String skillsDistractionGameOver(int score);

  /// No description provided for @skillsPmrTenseDetail.
  ///
  /// In en, this message translates to:
  /// **'Hold the tension for {sec} more seconds!'**
  String skillsPmrTenseDetail(int sec);

  /// No description provided for @skillsPmrReleaseDetail.
  ///
  /// In en, this message translates to:
  /// **'Instantly release all tension. Feel the tingling, warmth, and heaviness in your hands and shoulders. Notice for {sec} more seconds.'**
  String skillsPmrReleaseDetail(int sec);

  /// No description provided for @skillsPmrNextGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Next group: {group}'**
  String skillsPmrNextGroupHint(String group);

  /// No description provided for @skillsEmotionWaveRemaining.
  ///
  /// In en, this message translates to:
  /// **'{sec} seconds'**
  String skillsEmotionWaveRemaining(int sec);

  /// No description provided for @skillsWiseMindSeconds.
  ///
  /// In en, this message translates to:
  /// **'{sec} s'**
  String skillsWiseMindSeconds(int sec);

  /// No description provided for @skillsJustNoticeSeconds.
  ///
  /// In en, this message translates to:
  /// **'{sec} seconds'**
  String skillsJustNoticeSeconds(int sec);

  /// No description provided for @skillsOneMindfullySeconds.
  ///
  /// In en, this message translates to:
  /// **'{sec} seconds'**
  String skillsOneMindfullySeconds(int sec);

  /// No description provided for @skillsCustomEditedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Skill \"{name}\" saved.'**
  String skillsCustomEditedSnackbar(String name);

  /// No description provided for @skillsMathStartBoxTitle.
  ///
  /// In en, this message translates to:
  /// **'Start number: {val}'**
  String skillsMathStartBoxTitle(int val);

  /// No description provided for @skillsSensoryShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String skillsSensoryShowAll(int count);

  /// No description provided for @skillsSkillNameSensoryStimuli.
  ///
  /// In en, this message translates to:
  /// **'Intense Sensory Stimuli'**
  String get skillsSkillNameSensoryStimuli;

  /// No description provided for @skillsSkillNamePacedBreathing.
  ///
  /// In en, this message translates to:
  /// **'Paced Breathing'**
  String get skillsSkillNamePacedBreathing;

  /// No description provided for @skillsSkillNameWallsits.
  ///
  /// In en, this message translates to:
  /// **'Physical Activity'**
  String get skillsSkillNameWallsits;

  /// No description provided for @skillsSkillNameDistractionMath.
  ///
  /// In en, this message translates to:
  /// **'Mental Math'**
  String get skillsSkillNameDistractionMath;

  /// No description provided for @skillsSkillNameStopSkill.
  ///
  /// In en, this message translates to:
  /// **'STOP – Ask Wise Mind'**
  String get skillsSkillNameStopSkill;

  /// No description provided for @skillsSkillNamePmr.
  ///
  /// In en, this message translates to:
  /// **'PMR'**
  String get skillsSkillNamePmr;

  /// No description provided for @skillsSkillNameGrounding54321.
  ///
  /// In en, this message translates to:
  /// **'5-4-3-2-1'**
  String get skillsSkillNameGrounding54321;

  /// No description provided for @skillsSkillNameImproveMoment.
  ///
  /// In en, this message translates to:
  /// **'IMPROVE the Moment'**
  String get skillsSkillNameImproveMoment;

  /// No description provided for @skillsSkillNameWhatMakesDifference.
  ///
  /// In en, this message translates to:
  /// **'Then vs. Now'**
  String get skillsSkillNameWhatMakesDifference;

  /// No description provided for @skillsSkillNameProsCons.
  ///
  /// In en, this message translates to:
  /// **'Pros & Cons'**
  String get skillsSkillNameProsCons;

  /// No description provided for @skillsSkillNameProblemSolutionAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Problem & Solution'**
  String get skillsSkillNameProblemSolutionAnalysis;

  /// No description provided for @skillsSkillNameOppositeAction.
  ///
  /// In en, this message translates to:
  /// **'Opposite Action'**
  String get skillsSkillNameOppositeAction;

  /// No description provided for @skillsSkillNameCheckFacts.
  ///
  /// In en, this message translates to:
  /// **'Check the Facts'**
  String get skillsSkillNameCheckFacts;

  /// No description provided for @skillsSkillNameEmotionWave.
  ///
  /// In en, this message translates to:
  /// **'Emotion Surfing'**
  String get skillsSkillNameEmotionWave;

  /// No description provided for @skillsSkillNameRadicalAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Radical Acceptance'**
  String get skillsSkillNameRadicalAcceptance;

  /// No description provided for @skillsSkillNameWillingness.
  ///
  /// In en, this message translates to:
  /// **'Willingness'**
  String get skillsSkillNameWillingness;

  /// No description provided for @skillsSkillNameHalfSmile.
  ///
  /// In en, this message translates to:
  /// **'Half-Smile'**
  String get skillsSkillNameHalfSmile;

  /// No description provided for @skillsSkillNameFourStepsNewWay.
  ///
  /// In en, this message translates to:
  /// **'Four Steps to the New Way'**
  String get skillsSkillNameFourStepsNewWay;

  /// No description provided for @skillsSkillNamePositiveEvents.
  ///
  /// In en, this message translates to:
  /// **'Counter with Positives'**
  String get skillsSkillNamePositiveEvents;

  /// No description provided for @skillsSkillNameWiseMind.
  ///
  /// In en, this message translates to:
  /// **'Wise Mind Meditation'**
  String get skillsSkillNameWiseMind;

  /// No description provided for @skillsSkillNameConnectionTether.
  ///
  /// In en, this message translates to:
  /// **'Connection Anchor'**
  String get skillsSkillNameConnectionTether;

  /// No description provided for @skillsSkillNameJustNotice.
  ///
  /// In en, this message translates to:
  /// **'Just Notice'**
  String get skillsSkillNameJustNotice;

  /// No description provided for @skillsSkillNameDescribeFacts.
  ///
  /// In en, this message translates to:
  /// **'Describe Facts'**
  String get skillsSkillNameDescribeFacts;

  /// No description provided for @skillsSkillNameOneMindfully.
  ///
  /// In en, this message translates to:
  /// **'One-Mindfully'**
  String get skillsSkillNameOneMindfully;

  /// No description provided for @skillsSkillNameBodyscan.
  ///
  /// In en, this message translates to:
  /// **'Body Scan'**
  String get skillsSkillNameBodyscan;

  /// No description provided for @skillsSkillNameBreathAwareness.
  ///
  /// In en, this message translates to:
  /// **'Breath Awareness'**
  String get skillsSkillNameBreathAwareness;

  /// No description provided for @skillsSkillNameLeavesOnStream.
  ///
  /// In en, this message translates to:
  /// **'Leaves on a Stream'**
  String get skillsSkillNameLeavesOnStream;

  /// No description provided for @skillsSkillDescriptionSensoryStimuli.
  ///
  /// In en, this message translates to:
  /// **'Use cold, sour, spicy, scent, touch, or sound stimuli.'**
  String get skillsSkillDescriptionSensoryStimuli;

  /// No description provided for @skillsSkillDescriptionPacedBreathing.
  ///
  /// In en, this message translates to:
  /// **'Inhale 3s, hold 1s, exhale 5s, pause 1s.'**
  String get skillsSkillDescriptionPacedBreathing;

  /// No description provided for @skillsSkillDescriptionWallsits.
  ///
  /// In en, this message translates to:
  /// **'Brief flashes of intense movement.'**
  String get skillsSkillDescriptionWallsits;

  /// No description provided for @skillsSkillDescriptionDistractionMath.
  ///
  /// In en, this message translates to:
  /// **'Count down from a random start number in fixed steps.'**
  String get skillsSkillDescriptionDistractionMath;

  /// No description provided for @skillsSkillDescriptionStopSkill.
  ///
  /// In en, this message translates to:
  /// **'Pause, check tensioncheck old networks or mixed emotions, then ask Wise Mind what you need.'**
  String get skillsSkillDescriptionStopSkill;

  /// No description provided for @skillsSkillDescriptionPmr.
  ///
  /// In en, this message translates to:
  /// **'Tense each muscle group for 5s, then release for 15s.'**
  String get skillsSkillDescriptionPmr;

  /// No description provided for @skillsSkillDescriptionGrounding54321.
  ///
  /// In en, this message translates to:
  /// **'Name 5 things you see, 4 hear, 3 feel, 2 smell, 1 taste.'**
  String get skillsSkillDescriptionGrounding54321;

  /// No description provided for @skillsSkillDescriptionImproveMoment.
  ///
  /// In en, this message translates to:
  /// **'Pick one focus: imagery, meaning, relaxation, break, or encouragement.'**
  String get skillsSkillDescriptionImproveMoment;

  /// No description provided for @skillsSkillDescriptionWhatMakesDifference.
  ///
  /// In en, this message translates to:
  /// **'Compare what you see, hear, and feel today versus in the past.'**
  String get skillsSkillDescriptionWhatMakesDifference;

  /// No description provided for @skillsSkillDescriptionProsCons.
  ///
  /// In en, this message translates to:
  /// **'List short- and long-term pros and cons of urge vs. skill.'**
  String get skillsSkillDescriptionProsCons;

  /// No description provided for @skillsSkillDescriptionProblemSolutionAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Define the problem, set a goal, list options, pick one step.'**
  String get skillsSkillDescriptionProblemSolutionAnalysis;

  /// No description provided for @skillsSkillDescriptionOppositeAction.
  ///
  /// In en, this message translates to:
  /// **'Act opposite to the emotion urge (fear, shame, anger, sadness).'**
  String get skillsSkillDescriptionOppositeAction;

  /// No description provided for @skillsSkillDescriptionCheckFacts.
  ///
  /// In en, this message translates to:
  /// **'Separate observable facts from thoughts and assumptions.'**
  String get skillsSkillDescriptionCheckFacts;

  /// No description provided for @skillsSkillDescriptionEmotionWave.
  ///
  /// In en, this message translates to:
  /// **'Notice the emotion in your body and stay with it as it rises and fades.'**
  String get skillsSkillDescriptionEmotionWave;

  /// No description provided for @skillsSkillDescriptionRadicalAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge facts as they are without fighting them.'**
  String get skillsSkillDescriptionRadicalAcceptance;

  /// No description provided for @skillsSkillDescriptionWillingness.
  ///
  /// In en, this message translates to:
  /// **'Stay awake and open to what is needed.'**
  String get skillsSkillDescriptionWillingness;

  /// No description provided for @skillsSkillDescriptionHalfSmile.
  ///
  /// In en, this message translates to:
  /// **'Relax your jaw and face into a gentle slight smile.'**
  String get skillsSkillDescriptionHalfSmile;

  /// No description provided for @skillsSkillDescriptionFourStepsNewWay.
  ///
  /// In en, this message translates to:
  /// **'Find new ways using the following four steps.'**
  String get skillsSkillDescriptionFourStepsNewWay;

  /// No description provided for @skillsSkillDescriptionPositiveEvents.
  ///
  /// In en, this message translates to:
  /// **'Do something deliberately pleasant to counterbalance negative stress.'**
  String get skillsSkillDescriptionPositiveEvents;

  /// No description provided for @skillsSkillDescriptionWiseMind.
  ///
  /// In en, this message translates to:
  /// **'Choose and play your own meditation audio file.'**
  String get skillsSkillDescriptionWiseMind;

  /// No description provided for @skillsSkillDescriptionConnectionTether.
  ///
  /// In en, this message translates to:
  /// **'Picture an anchor connecting you to a trusted person.'**
  String get skillsSkillDescriptionConnectionTether;

  /// No description provided for @skillsSkillDescriptionJustNotice.
  ///
  /// In en, this message translates to:
  /// **'Observe raw sensory input without words or judgments.'**
  String get skillsSkillDescriptionJustNotice;

  /// No description provided for @skillsSkillDescriptionDescribeFacts.
  ///
  /// In en, this message translates to:
  /// **'State plain observable facts instead of labels or judgments.'**
  String get skillsSkillDescriptionDescribeFacts;

  /// No description provided for @skillsSkillDescriptionOneMindfully.
  ///
  /// In en, this message translates to:
  /// **'Focus all attention on one single activity at a time.'**
  String get skillsSkillDescriptionOneMindfully;

  /// No description provided for @skillsSkillDescriptionBodyscan.
  ///
  /// In en, this message translates to:
  /// **'Move attention step by step from feet to head.'**
  String get skillsSkillDescriptionBodyscan;

  /// No description provided for @skillsSkillDescriptionBreathAwareness.
  ///
  /// In en, this message translates to:
  /// **'Follow your natural breath in and out without changing it.'**
  String get skillsSkillDescriptionBreathAwareness;

  /// No description provided for @skillsSkillDescriptionLeavesOnStream.
  ///
  /// In en, this message translates to:
  /// **'Place each thought on a leaf and watch it float downstream.'**
  String get skillsSkillDescriptionLeavesOnStream;

  /// No description provided for @skillsSkillDescriptionDefault.
  ///
  /// In en, this message translates to:
  /// **''**
  String get skillsSkillDescriptionDefault;

  /// No description provided for @skillsSenseTitleEispack.
  ///
  /// In en, this message translates to:
  /// **'Ice pack'**
  String get skillsSenseTitleEispack;

  /// No description provided for @skillsSenseTitleIgelball.
  ///
  /// In en, this message translates to:
  /// **'Spiky massage ball'**
  String get skillsSenseTitleIgelball;

  /// No description provided for @skillsSenseTitleKaltesWasser.
  ///
  /// In en, this message translates to:
  /// **'Cold water over forearms'**
  String get skillsSenseTitleKaltesWasser;

  /// No description provided for @skillsSenseTitleGummiband.
  ///
  /// In en, this message translates to:
  /// **'Acupressure ring / rubber band'**
  String get skillsSenseTitleGummiband;

  /// No description provided for @skillsSenseTitleCenterShock.
  ///
  /// In en, this message translates to:
  /// **'Sour candy / gum'**
  String get skillsSenseTitleCenterShock;

  /// No description provided for @skillsSenseTitleChillibonbon.
  ///
  /// In en, this message translates to:
  /// **'Chili candy / hot sauce'**
  String get skillsSenseTitleChillibonbon;

  /// No description provided for @skillsSenseTitleZitrone.
  ///
  /// In en, this message translates to:
  /// **'Bite into a fresh lemon'**
  String get skillsSenseTitleZitrone;

  /// No description provided for @skillsSenseTitleFishermans.
  ///
  /// In en, this message translates to:
  /// **'Strong mint candy'**
  String get skillsSenseTitleFishermans;

  /// No description provided for @skillsSenseTitleAmmoniak.
  ///
  /// In en, this message translates to:
  /// **'Ammonia inhalant'**
  String get skillsSenseTitleAmmoniak;

  /// No description provided for @skillsSenseTitleJapanischesOel.
  ///
  /// In en, this message translates to:
  /// **'Japanese mint oil'**
  String get skillsSenseTitleJapanischesOel;

  /// No description provided for @skillsSenseTitleLavendel.
  ///
  /// In en, this message translates to:
  /// **'Lavender oil'**
  String get skillsSenseTitleLavendel;

  /// No description provided for @skillsSenseTitleKnackfolie.
  ///
  /// In en, this message translates to:
  /// **'Bubble wrap'**
  String get skillsSenseTitleKnackfolie;

  /// No description provided for @skillsSenseTitleSignalton.
  ///
  /// In en, this message translates to:
  /// **'Sharp chime / tone'**
  String get skillsSenseTitleSignalton;

  /// No description provided for @skillsSenseTitleMeeresrauschen.
  ///
  /// In en, this message translates to:
  /// **'Nature sounds & white noise'**
  String get skillsSenseTitleMeeresrauschen;

  /// No description provided for @skillsSenseTitleAugenbewegung.
  ///
  /// In en, this message translates to:
  /// **'Rhythmic Eye Movements'**
  String get skillsSenseTitleAugenbewegung;

  /// No description provided for @skillsSenseTitleOptischeMuster.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope & contrast patterns'**
  String get skillsSenseTitleOptischeMuster;

  /// No description provided for @skillsSenseTitleHeisserStuhl.
  ///
  /// In en, this message translates to:
  /// **'Wall Sits'**
  String get skillsSenseTitleHeisserStuhl;

  /// No description provided for @skillsSenseTitleTreppenlaufen.
  ///
  /// In en, this message translates to:
  /// **'Stair Climbing'**
  String get skillsSenseTitleTreppenlaufen;

  /// No description provided for @skillsSenseTitleSeilspringen.
  ///
  /// In en, this message translates to:
  /// **'Jump rope'**
  String get skillsSenseTitleSeilspringen;

  /// No description provided for @skillsSenseTitleStelleSprinten.
  ///
  /// In en, this message translates to:
  /// **'Sprinting in place'**
  String get skillsSenseTitleStelleSprinten;

  /// No description provided for @skillsSenseTitleLiegestuetze.
  ///
  /// In en, this message translates to:
  /// **'Push-ups'**
  String get skillsSenseTitleLiegestuetze;

  /// No description provided for @skillsSenseTitleKniebeugen.
  ///
  /// In en, this message translates to:
  /// **'Squats'**
  String get skillsSenseTitleKniebeugen;

  /// No description provided for @skillsSenseTitleTennisball.
  ///
  /// In en, this message translates to:
  /// **'Tennis ball against the wall'**
  String get skillsSenseTitleTennisball;

  /// No description provided for @skillsSenseTitleTanzen.
  ///
  /// In en, this message translates to:
  /// **'Dance to music'**
  String get skillsSenseTitleTanzen;

  /// No description provided for @skillsSenseDescriptionEispack.
  ///
  /// In en, this message translates to:
  /// **'Apply a cold pack or immerse face in cold water.'**
  String get skillsSenseDescriptionEispack;

  /// No description provided for @skillsSenseDescriptionIgelball.
  ///
  /// In en, this message translates to:
  /// **'Squeeze a spiky ball with both hands as firmly as tolerable, or roll it under the soles of your feet.'**
  String get skillsSenseDescriptionIgelball;

  /// No description provided for @skillsSenseDescriptionKaltesWasser.
  ///
  /// In en, this message translates to:
  /// **'Turn the tap to ice cold and hold both forearms and wrists under running water for 30 to 60 seconds.'**
  String get skillsSenseDescriptionKaltesWasser;

  /// No description provided for @skillsSenseDescriptionGummiband.
  ///
  /// In en, this message translates to:
  /// **'Roll an acupressure ring firmly over your fingers or snap a rubber band on your wrist.'**
  String get skillsSenseDescriptionGummiband;

  /// No description provided for @skillsSenseDescriptionCenterShock.
  ///
  /// In en, this message translates to:
  /// **'Chew sour gum or sour candy.'**
  String get skillsSenseDescriptionCenterShock;

  /// No description provided for @skillsSenseDescriptionChillibonbon.
  ///
  /// In en, this message translates to:
  /// **'Place a drop of hot sauce or chili candy on your tongue.'**
  String get skillsSenseDescriptionChillibonbon;

  /// No description provided for @skillsSenseDescriptionZitrone.
  ///
  /// In en, this message translates to:
  /// **'Bite into a freshly sliced lemon.'**
  String get skillsSenseDescriptionZitrone;

  /// No description provided for @skillsSenseDescriptionFishermans.
  ///
  /// In en, this message translates to:
  /// **'Slowly dissolve a eucalyptus candy and feel the cooling sensation when inhaling.'**
  String get skillsSenseDescriptionFishermans;

  /// No description provided for @skillsSenseDescriptionAmmoniak.
  ///
  /// In en, this message translates to:
  /// **'Snap an inhalant ampoule and sniff cautiously. Do not apply directly to mucous membranes.'**
  String get skillsSenseDescriptionAmmoniak;

  /// No description provided for @skillsSenseDescriptionJapanischesOel.
  ///
  /// In en, this message translates to:
  /// **'Rub a drop of mint oil onto your palms and breathe in deeply with hands in front of your face.'**
  String get skillsSenseDescriptionJapanischesOel;

  /// No description provided for @skillsSenseDescriptionLavendel.
  ///
  /// In en, this message translates to:
  /// **'Inhale strong, herbaceous lavender oil.'**
  String get skillsSenseDescriptionLavendel;

  /// No description provided for @skillsSenseDescriptionKnackfolie.
  ///
  /// In en, this message translates to:
  /// **'Pop bubble wrap with thumb and index finger.'**
  String get skillsSenseDescriptionKnackfolie;

  /// No description provided for @skillsSenseDescriptionSignalton.
  ///
  /// In en, this message translates to:
  /// **'Listen to a bell, singing bowl, or clear chime and follow the fading vibration to complete silence.'**
  String get skillsSenseDescriptionSignalton;

  /// No description provided for @skillsSenseDescriptionMeeresrauschen.
  ///
  /// In en, this message translates to:
  /// **'Play ocean waves, thunderstorm, or white noise through headphones to block out external sensory overload.'**
  String get skillsSenseDescriptionMeeresrauschen;

  /// No description provided for @skillsSenseDescriptionAugenbewegung.
  ///
  /// In en, this message translates to:
  /// **'Without moving your head, move your eyes rhythmically from left to right or from one corner of the ceiling to the opposite one.'**
  String get skillsSenseDescriptionAugenbewegung;

  /// No description provided for @skillsSenseDescriptionOptischeMuster.
  ///
  /// In en, this message translates to:
  /// **'Look at complex geometric mandalas or kaleidoscope patterns and trace the geometric symmetries.'**
  String get skillsSenseDescriptionOptischeMuster;

  /// No description provided for @skillsSenseDescriptionHeisserStuhl.
  ///
  /// In en, this message translates to:
  /// **'Back flat against the wall, knees bent at 90 degrees and hold. Intense muscle sensation in thighs releases high tension.'**
  String get skillsSenseDescriptionHeisserStuhl;

  /// No description provided for @skillsSenseDescriptionTreppenlaufen.
  ///
  /// In en, this message translates to:
  /// **'Briskly walk up and down one or two flights of stairs to release high tension and reconnect with your body.'**
  String get skillsSenseDescriptionTreppenlaufen;

  /// No description provided for @skillsSenseDescriptionSeilspringen.
  ///
  /// In en, this message translates to:
  /// **'Jump rope briskly for 1–2 minutes (or bounce on the balls of your feet without a rope) to discharge excess stress energy.'**
  String get skillsSenseDescriptionSeilspringen;

  /// No description provided for @skillsSenseDescriptionStelleSprinten.
  ///
  /// In en, this message translates to:
  /// **'Sprint in place as fast as you can for 30 seconds, lifting your knees high. Engages large muscle groups.'**
  String get skillsSenseDescriptionStelleSprinten;

  /// No description provided for @skillsSenseDescriptionLiegestuetze.
  ///
  /// In en, this message translates to:
  /// **'Classic push-ups, or on your knees / against a wall. Feel your strength and bodily tension.'**
  String get skillsSenseDescriptionLiegestuetze;

  /// No description provided for @skillsSenseDescriptionKniebeugen.
  ///
  /// In en, this message translates to:
  /// **'Perform brisk or held squats. Strengthens leg muscles and brings your attention back into your body.'**
  String get skillsSenseDescriptionKniebeugen;

  /// No description provided for @skillsSenseDescriptionTennisball.
  ///
  /// In en, this message translates to:
  /// **'Lean your back against the wall, feet at a right angle, place a tennis ball behind your back, and roll it up and down.'**
  String get skillsSenseDescriptionTennisball;

  /// No description provided for @skillsSenseDescriptionTanzen.
  ///
  /// In en, this message translates to:
  /// **'Dance energetically to rhythmic music (e.g. flamenco or your favorite upbeat song).'**
  String get skillsSenseDescriptionTanzen;

  /// No description provided for @skillsSenseDescriptionDefault.
  ///
  /// In en, this message translates to:
  /// **''**
  String get skillsSenseDescriptionDefault;

  /// No description provided for @skillsSenseSafetyWarningEispack.
  ///
  /// In en, this message translates to:
  /// **'Important: Never apply a cold pack directly to bare skin without a cloth (or only with great care) to prevent frostbite!'**
  String get skillsSenseSafetyWarningEispack;

  /// No description provided for @skillsSenseSafetyWarningAmmoniak.
  ///
  /// In en, this message translates to:
  /// **'Use only while seated or standing with a secure footing. Do not apply directly to mucous membranes.'**
  String get skillsSenseSafetyWarningAmmoniak;

  /// No description provided for @skillsSenseFilterLabelSpueren.
  ///
  /// In en, this message translates to:
  /// **'Touch'**
  String get skillsSenseFilterLabelSpueren;

  /// No description provided for @skillsSenseFilterLabelSchmecken.
  ///
  /// In en, this message translates to:
  /// **'Taste'**
  String get skillsSenseFilterLabelSchmecken;

  /// No description provided for @skillsSenseFilterLabelRiechen.
  ///
  /// In en, this message translates to:
  /// **'Smell'**
  String get skillsSenseFilterLabelRiechen;

  /// No description provided for @skillsSenseFilterLabelHoeren.
  ///
  /// In en, this message translates to:
  /// **'Hearing'**
  String get skillsSenseFilterLabelHoeren;

  /// No description provided for @skillsSenseFilterLabelSehen.
  ///
  /// In en, this message translates to:
  /// **'Vision'**
  String get skillsSenseFilterLabelSehen;

  /// No description provided for @skillsSenseFilterLabelAktivitaet.
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get skillsSenseFilterLabelAktivitaet;

  /// No description provided for @skillsSenseFilterLabelDefault.
  ///
  /// In en, this message translates to:
  /// **'All Senses'**
  String get skillsSenseFilterLabelDefault;

  /// No description provided for @skillsCategoryBadgeCrisis.
  ///
  /// In en, this message translates to:
  /// **'High Stress (> 70%)'**
  String get skillsCategoryBadgeCrisis;

  /// No description provided for @skillsCategoryBadgeStressTolerance.
  ///
  /// In en, this message translates to:
  /// **'Crisis Coping'**
  String get skillsCategoryBadgeStressTolerance;

  /// No description provided for @skillsCategoryBadgeEmotion.
  ///
  /// In en, this message translates to:
  /// **'Emotion Regulation'**
  String get skillsCategoryBadgeEmotion;

  /// No description provided for @skillsCategoryBadgeMindfulness.
  ///
  /// In en, this message translates to:
  /// **'Mindfulness Exercise'**
  String get skillsCategoryBadgeMindfulness;

  /// No description provided for @skillsDistractionWordCategoriesItem0.
  ///
  /// In en, this message translates to:
  /// **'Female first names'**
  String get skillsDistractionWordCategoriesItem0;

  /// No description provided for @skillsDistractionWordCategoriesItem1.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get skillsDistractionWordCategoriesItem1;

  /// No description provided for @skillsDistractionWordCategoriesItem2.
  ///
  /// In en, this message translates to:
  /// **'Cities & Countries'**
  String get skillsDistractionWordCategoriesItem2;

  /// No description provided for @skillsDistractionWordCategoriesItem3.
  ///
  /// In en, this message translates to:
  /// **'Foods & Fruits'**
  String get skillsDistractionWordCategoriesItem3;

  /// No description provided for @skillsDistractionWordCategoriesItem4.
  ///
  /// In en, this message translates to:
  /// **'Professions'**
  String get skillsDistractionWordCategoriesItem4;

  /// No description provided for @skillsDistractionWordCategoriesItem5.
  ///
  /// In en, this message translates to:
  /// **'Plants & Trees'**
  String get skillsDistractionWordCategoriesItem5;

  /// No description provided for @skillsDistractionWordCategoriesItem6.
  ///
  /// In en, this message translates to:
  /// **'Household items'**
  String get skillsDistractionWordCategoriesItem6;

  /// No description provided for @skillsCheckFactsStepsItem0.
  ///
  /// In en, this message translates to:
  /// **'1. What is the triggering event? (Only what a camera could record, without interpretations)'**
  String get skillsCheckFactsStepsItem0;

  /// No description provided for @skillsCheckFactsStepsItem1.
  ///
  /// In en, this message translates to:
  /// **'2. What automatic thoughts and judgments do I add? (“They hate me”, “I always fail”)'**
  String get skillsCheckFactsStepsItem1;

  /// No description provided for @skillsCheckFactsStepsItem2.
  ///
  /// In en, this message translates to:
  /// **'3. Does the intensity of my emotion fit the objective facts?'**
  String get skillsCheckFactsStepsItem2;

  /// No description provided for @skillsCheckFactsStepsItem3.
  ///
  /// In en, this message translates to:
  /// **'4. What is the worst realistic outcome, and how can I handle it?'**
  String get skillsCheckFactsStepsItem3;

  /// No description provided for @skillsPositiveEventsSuggestionsItem0.
  ///
  /// In en, this message translates to:
  /// **'Make a hot cup of tea or cocoa and drink it slowly.'**
  String get skillsPositiveEventsSuggestionsItem0;

  /// No description provided for @skillsPositiveEventsSuggestionsItem1.
  ///
  /// In en, this message translates to:
  /// **'Feel fresh air on your face during a walk.'**
  String get skillsPositiveEventsSuggestionsItem1;

  /// No description provided for @skillsPositiveEventsSuggestionsItem2.
  ///
  /// In en, this message translates to:
  /// **'Listen to three favorite songs on headphones.'**
  String get skillsPositiveEventsSuggestionsItem2;

  /// No description provided for @skillsPositiveEventsSuggestionsItem3.
  ///
  /// In en, this message translates to:
  /// **'Apply nice-smelling hand cream and massage your hands.'**
  String get skillsPositiveEventsSuggestionsItem3;

  /// No description provided for @skillsPositiveEventsSuggestionsItem4.
  ///
  /// In en, this message translates to:
  /// **'Enjoy a warm bath or a hot shower.'**
  String get skillsPositiveEventsSuggestionsItem4;

  /// No description provided for @skillsPositiveEventsSuggestionsItem5.
  ///
  /// In en, this message translates to:
  /// **'Watch a comfort show.'**
  String get skillsPositiveEventsSuggestionsItem5;

  /// No description provided for @skillsPmrBodyPartsItem0.
  ///
  /// In en, this message translates to:
  /// **'1. Calves & feet'**
  String get skillsPmrBodyPartsItem0;

  /// No description provided for @skillsPmrBodyPartsItem1.
  ///
  /// In en, this message translates to:
  /// **'2. Thighs & buttocks'**
  String get skillsPmrBodyPartsItem1;

  /// No description provided for @skillsPmrBodyPartsItem2.
  ///
  /// In en, this message translates to:
  /// **'3. Abdomen'**
  String get skillsPmrBodyPartsItem2;

  /// No description provided for @skillsPmrBodyPartsItem3.
  ///
  /// In en, this message translates to:
  /// **'4. Neck & shoulders'**
  String get skillsPmrBodyPartsItem3;

  /// No description provided for @skillsPmrBodyPartsItem4.
  ///
  /// In en, this message translates to:
  /// **'5. Upper arms & biceps'**
  String get skillsPmrBodyPartsItem4;

  /// No description provided for @skillsPmrBodyPartsItem5.
  ///
  /// In en, this message translates to:
  /// **'6. Hands & forearms'**
  String get skillsPmrBodyPartsItem5;

  /// No description provided for @skillsRadicalAcceptanceStatementsItem0.
  ///
  /// In en, this message translates to:
  /// **'\"... and it may be that this cannot be changed.\"'**
  String get skillsRadicalAcceptanceStatementsItem0;

  /// No description provided for @skillsRadicalAcceptanceStatementsItem1.
  ///
  /// In en, this message translates to:
  /// **'\"It is what it is.\"'**
  String get skillsRadicalAcceptanceStatementsItem1;

  /// No description provided for @skillsRadicalAcceptanceStatementsItem2.
  ///
  /// In en, this message translates to:
  /// **'\"I cannot undo what has happened.\"'**
  String get skillsRadicalAcceptanceStatementsItem2;

  /// No description provided for @skillsRadicalAcceptanceStatementsItem3.
  ///
  /// In en, this message translates to:
  /// **'\"Reality is exactly like this in this moment.\"'**
  String get skillsRadicalAcceptanceStatementsItem3;

  /// No description provided for @skillsRadicalAcceptanceStatementsItem4.
  ///
  /// In en, this message translates to:
  /// **'\"I am not fighting against reality right now.\"'**
  String get skillsRadicalAcceptanceStatementsItem4;

  /// No description provided for @skillsRadicalAcceptanceStatementsItem5.
  ///
  /// In en, this message translates to:
  /// **'\"Pain is a part of life, suffering comes from resistance.\"'**
  String get skillsRadicalAcceptanceStatementsItem5;

  /// No description provided for @skillsStopStepsItem0A.
  ///
  /// In en, this message translates to:
  /// **'STOP'**
  String get skillsStopStepsItem0A;

  /// No description provided for @skillsStopStepsItem0B.
  ///
  /// In en, this message translates to:
  /// **'Pause. Step back internally. Do not act yet.'**
  String get skillsStopStepsItem0B;

  /// No description provided for @skillsStopStepsItem1A.
  ///
  /// In en, this message translates to:
  /// **'Check tension'**
  String get skillsStopStepsItem1A;

  /// No description provided for @skillsStopStepsItem1B.
  ///
  /// In en, this message translates to:
  /// **'> 70%: use high-stress skills first. < 70%: continue.'**
  String get skillsStopStepsItem1B;

  /// No description provided for @skillsStopStepsItem2A.
  ///
  /// In en, this message translates to:
  /// **'Open to Wise Mind'**
  String get skillsStopStepsItem2A;

  /// No description provided for @skillsStopStepsItem2B.
  ///
  /// In en, this message translates to:
  /// **'Hand on chest/belly, relax jaw & hands, 10 slow breaths: inhale \"Wise\", exhale \"Mind\".'**
  String get skillsStopStepsItem2B;

  /// No description provided for @skillsStopStepsItem3A.
  ///
  /// In en, this message translates to:
  /// **'Describe & check'**
  String get skillsStopStepsItem3A;

  /// No description provided for @skillsStopStepsItem3B.
  ///
  /// In en, this message translates to:
  /// **'Old network? -> Then vs. Now.\nMixed emotions? Name feelings and needs.'**
  String get skillsStopStepsItem3B;

  /// No description provided for @skillsStopStepsItem4A.
  ///
  /// In en, this message translates to:
  /// **'Ask Wise Mind'**
  String get skillsStopStepsItem4A;

  /// No description provided for @skillsStopStepsItem4B.
  ///
  /// In en, this message translates to:
  /// **'1. What do I need right now?\n2. What is the wise action?\n3. Do it.'**
  String get skillsStopStepsItem4B;

  /// No description provided for @skillsGroundingItemsItem0A.
  ///
  /// In en, this message translates to:
  /// **'5 things you see'**
  String get skillsGroundingItemsItem0A;

  /// No description provided for @skillsGroundingItemsItem0B.
  ///
  /// In en, this message translates to:
  /// **''**
  String get skillsGroundingItemsItem0B;

  /// No description provided for @skillsGroundingItemsItem1A.
  ///
  /// In en, this message translates to:
  /// **'4 things you hear'**
  String get skillsGroundingItemsItem1A;

  /// No description provided for @skillsGroundingItemsItem1B.
  ///
  /// In en, this message translates to:
  /// **''**
  String get skillsGroundingItemsItem1B;

  /// No description provided for @skillsGroundingItemsItem2A.
  ///
  /// In en, this message translates to:
  /// **'3 things you feel'**
  String get skillsGroundingItemsItem2A;

  /// No description provided for @skillsGroundingItemsItem2B.
  ///
  /// In en, this message translates to:
  /// **''**
  String get skillsGroundingItemsItem2B;

  /// No description provided for @skillsGroundingItemsItem3A.
  ///
  /// In en, this message translates to:
  /// **'2 things you smell'**
  String get skillsGroundingItemsItem3A;

  /// No description provided for @skillsGroundingItemsItem3B.
  ///
  /// In en, this message translates to:
  /// **''**
  String get skillsGroundingItemsItem3B;

  /// No description provided for @skillsGroundingItemsItem4A.
  ///
  /// In en, this message translates to:
  /// **'1 thing you taste'**
  String get skillsGroundingItemsItem4A;

  /// No description provided for @skillsGroundingItemsItem4B.
  ///
  /// In en, this message translates to:
  /// **''**
  String get skillsGroundingItemsItem4B;

  /// No description provided for @skillsImproveFacetsItem0A.
  ///
  /// In en, this message translates to:
  /// **'Imagery'**
  String get skillsImproveFacetsItem0A;

  /// No description provided for @skillsImproveFacetsItem0B.
  ///
  /// In en, this message translates to:
  /// **'Imagine pleasant experiences, take an inner journey to a safe place, or look at travel guides or souvenir photos.'**
  String get skillsImproveFacetsItem0B;

  /// No description provided for @skillsImproveFacetsItem1A.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get skillsImproveFacetsItem1A;

  /// No description provided for @skillsImproveFacetsItem1B.
  ///
  /// In en, this message translates to:
  /// **'Look for deeper meaning even in unpleasant situations. Every frightening moment you master makes you stronger; focus on positive aspects.'**
  String get skillsImproveFacetsItem1B;

  /// No description provided for @skillsImproveFacetsItem2A.
  ///
  /// In en, this message translates to:
  /// **'Relaxation'**
  String get skillsImproveFacetsItem2A;

  /// No description provided for @skillsImproveFacetsItem2B.
  ///
  /// In en, this message translates to:
  /// **'Adopt a relaxed, upright posture, turn your palms upward, relax your facial muscles, smile slightly, and notice your breathing (even while walking).'**
  String get skillsImproveFacetsItem2B;

  /// No description provided for @skillsImproveFacetsItem3A.
  ///
  /// In en, this message translates to:
  /// **'Time-out'**
  String get skillsImproveFacetsItem3A;

  /// No description provided for @skillsImproveFacetsItem3B.
  ///
  /// In en, this message translates to:
  /// **'Interrupt a demanding day for a limited time: set a 10-minute timer, make a cup of tea, and put on gentle music.'**
  String get skillsImproveFacetsItem3B;

  /// No description provided for @skillsImproveFacetsItem4A.
  ///
  /// In en, this message translates to:
  /// **'Encouragement'**
  String get skillsImproveFacetsItem4A;

  /// No description provided for @skillsImproveFacetsItem4B.
  ///
  /// In en, this message translates to:
  /// **'Speak encouragingly to yourself: “I can do this! I have overcome similar or worse situations, it will not last forever, I will do my best.”'**
  String get skillsImproveFacetsItem4B;

  /// No description provided for @skillsHalfSmileSituationsItem0A.
  ///
  /// In en, this message translates to:
  /// **'Waking up in the morning'**
  String get skillsHalfSmileSituationsItem0A;

  /// No description provided for @skillsHalfSmileSituationsItem0B.
  ///
  /// In en, this message translates to:
  /// **'Place a reminder symbol (e.g. the word “Smile”) on the wall or ceiling. Before getting up, breathe in and out gently 3× while holding a slight smile.'**
  String get skillsHalfSmileSituationsItem0B;

  /// No description provided for @skillsHalfSmileSituationsItem1A.
  ///
  /// In en, this message translates to:
  /// **'In free moments'**
  String get skillsHalfSmileSituationsItem1A;

  /// No description provided for @skillsHalfSmileSituationsItem1B.
  ///
  /// In en, this message translates to:
  /// **'Wherever you are sitting or standing: look at something calming (a leaf, a painting), breathe quietly 3×, and smile gently.'**
  String get skillsHalfSmileSituationsItem1B;

  /// No description provided for @skillsHalfSmileSituationsItem2A.
  ///
  /// In en, this message translates to:
  /// **'When irritable'**
  String get skillsHalfSmileSituationsItem2A;

  /// No description provided for @skillsHalfSmileSituationsItem2B.
  ///
  /// In en, this message translates to:
  /// **'When you notice irritability: breathe calmly in and out and hold the gentle smile for 3 breaths.'**
  String get skillsHalfSmileSituationsItem2B;

  /// No description provided for @skillsHalfSmileSituationsItem3A.
  ///
  /// In en, this message translates to:
  /// **'During mindfulness exercises'**
  String get skillsHalfSmileSituationsItem3A;

  /// No description provided for @skillsHalfSmileSituationsItem3B.
  ///
  /// In en, this message translates to:
  /// **'Try to maintain a slight smile during all mindfulness exercises.'**
  String get skillsHalfSmileSituationsItem3B;

  /// No description provided for @skillsWhatMakesDifferencePairsItem0A.
  ///
  /// In en, this message translates to:
  /// **'Agency & Reactions'**
  String get skillsWhatMakesDifferencePairsItem0A;

  /// No description provided for @skillsWhatMakesDifferencePairsItem0B.
  ///
  /// In en, this message translates to:
  /// **'Are there differences in your agency and possibilities for reacting today (e.g. setting boundaries, leaving, saying no)?'**
  String get skillsWhatMakesDifferencePairsItem0B;

  /// No description provided for @skillsWhatMakesDifferencePairsItem1A.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get skillsWhatMakesDifferencePairsItem1A;

  /// No description provided for @skillsWhatMakesDifferencePairsItem1B.
  ///
  /// In en, this message translates to:
  /// **'Are there differences in your current physical environment compared to then (place, safety, ways to retreat)?'**
  String get skillsWhatMakesDifferencePairsItem1B;

  /// No description provided for @skillsWhatMakesDifferencePairsItem2A.
  ///
  /// In en, this message translates to:
  /// **'Social Conditions'**
  String get skillsWhatMakesDifferencePairsItem2A;

  /// No description provided for @skillsWhatMakesDifferencePairsItem2B.
  ///
  /// In en, this message translates to:
  /// **'Are there differences in the social conditions and the people around you today?'**
  String get skillsWhatMakesDifferencePairsItem2B;

  /// No description provided for @skillsWhatMakesDifferencePairsItem3A.
  ///
  /// In en, this message translates to:
  /// **'Mental Resources'**
  String get skillsWhatMakesDifferencePairsItem3A;

  /// No description provided for @skillsWhatMakesDifferencePairsItem3B.
  ///
  /// In en, this message translates to:
  /// **'Are there differences in your mental resources, knowledge, experience, and skills today?'**
  String get skillsWhatMakesDifferencePairsItem3B;

  /// No description provided for @skillsWhatMakesDifferencePairsItem4A.
  ///
  /// In en, this message translates to:
  /// **'Available Help'**
  String get skillsWhatMakesDifferencePairsItem4A;

  /// No description provided for @skillsWhatMakesDifferencePairsItem4B.
  ///
  /// In en, this message translates to:
  /// **'Are there differences in the help and support available to you today (e.g. trusted people, therapy, crisis contacts)?'**
  String get skillsWhatMakesDifferencePairsItem4B;

  /// No description provided for @skillsProblemSolutionStepsItem0A.
  ///
  /// In en, this message translates to:
  /// **'Step 1: Describe the problem concretely'**
  String get skillsProblemSolutionStepsItem0A;

  /// No description provided for @skillsProblemSolutionStepsItem0B.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem as accurately and objectively as possible instead of global judgments.'**
  String get skillsProblemSolutionStepsItem0B;

  /// No description provided for @skillsProblemSolutionStepsItem1A.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Formulate a concrete goal'**
  String get skillsProblemSolutionStepsItem1A;

  /// No description provided for @skillsProblemSolutionStepsItem1B.
  ///
  /// In en, this message translates to:
  /// **'What would things look like if the problem were solved? Define a concrete, observable goal.'**
  String get skillsProblemSolutionStepsItem1B;

  /// No description provided for @skillsProblemSolutionStepsItem2A.
  ///
  /// In en, this message translates to:
  /// **'Step 3: Prioritize'**
  String get skillsProblemSolutionStepsItem2A;

  /// No description provided for @skillsProblemSolutionStepsItem2B.
  ///
  /// In en, this message translates to:
  /// **'Decide which problem to tackle first: existential priorities first, or an easier problem for quick relief and confidence.'**
  String get skillsProblemSolutionStepsItem2B;

  /// No description provided for @skillsProblemSolutionStepsItem3A.
  ///
  /// In en, this message translates to:
  /// **'Step 4: Brainstorm solutions'**
  String get skillsProblemSolutionStepsItem3A;

  /// No description provided for @skillsProblemSolutionStepsItem3B.
  ///
  /// In en, this message translates to:
  /// **'Gather many possible solutions and add realistic options.'**
  String get skillsProblemSolutionStepsItem3B;

  /// No description provided for @skillsProblemSolutionStepsItem4A.
  ///
  /// In en, this message translates to:
  /// **'Step 5: Choose the best solution'**
  String get skillsProblemSolutionStepsItem4A;

  /// No description provided for @skillsProblemSolutionStepsItem4B.
  ///
  /// In en, this message translates to:
  /// **'Pick the most realistic solution that is within your control, feasible soon, and likely to move you toward your goal.'**
  String get skillsProblemSolutionStepsItem4B;

  /// No description provided for @skillsProblemSolutionStepsItem5A.
  ///
  /// In en, this message translates to:
  /// **'Step 6: Plan the next steps'**
  String get skillsProblemSolutionStepsItem5A;

  /// No description provided for @skillsProblemSolutionStepsItem5B.
  ///
  /// In en, this message translates to:
  /// **'Use “Old Way & New Way”: anticipate inner/outer obstacles and note who or what can support you.'**
  String get skillsProblemSolutionStepsItem5B;

  /// No description provided for @skillsFourStepsNewWayItem0A.
  ///
  /// In en, this message translates to:
  /// **'Step 1: Wise Mind'**
  String get skillsFourStepsNewWayItem0A;

  /// No description provided for @skillsFourStepsNewWayItem0B.
  ///
  /// In en, this message translates to:
  /// **'Place your hand where you feel Wise Mind best. Relax open hands and jaw muscles, smile gently. Slowly breathe in and out.'**
  String get skillsFourStepsNewWayItem0B;

  /// No description provided for @skillsFourStepsNewWayItem1A.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Brief stocktaking'**
  String get skillsFourStepsNewWayItem1A;

  /// No description provided for @skillsFourStepsNewWayItem1B.
  ///
  /// In en, this message translates to:
  /// **'Observe and describe without judging: How am I doing right now? What feelings and thoughts are present?'**
  String get skillsFourStepsNewWayItem1B;

  /// No description provided for @skillsFourStepsNewWayItem2A.
  ///
  /// In en, this message translates to:
  /// **'Step 3: Think of the new way'**
  String get skillsFourStepsNewWayItem2A;

  /// No description provided for @skillsFourStepsNewWayItem2B.
  ///
  /// In en, this message translates to:
  /// **'Where do I want to go long-term? What are my goals? What does a meaningful life look like? Open yourself to advice from Wise Mind.'**
  String get skillsFourStepsNewWayItem2B;

  /// No description provided for @skillsFourStepsNewWayItem3A.
  ///
  /// In en, this message translates to:
  /// **'Step 4: Ask Wise Mind for advice'**
  String get skillsFourStepsNewWayItem3A;

  /// No description provided for @skillsFourStepsNewWayItem3B.
  ///
  /// In en, this message translates to:
  /// **'“What do I need right now? How can I act wisely to take a step on the new path?”'**
  String get skillsFourStepsNewWayItem3B;

  /// No description provided for @skillsBodyscanStationsItem0A.
  ///
  /// In en, this message translates to:
  /// **'1. Soles & toes'**
  String get skillsBodyscanStationsItem0A;

  /// No description provided for @skillsBodyscanStationsItem0B.
  ///
  /// In en, this message translates to:
  /// **'Feel the contact of your soles with the floor. Notice pressure, warmth, or coolness.'**
  String get skillsBodyscanStationsItem0B;

  /// No description provided for @skillsBodyscanStationsItem1A.
  ///
  /// In en, this message translates to:
  /// **'2. Lower legs & calves'**
  String get skillsBodyscanStationsItem1A;

  /// No description provided for @skillsBodyscanStationsItem1B.
  ///
  /// In en, this message translates to:
  /// **'Feel the weight of your legs, the contact with the surface, and the muscles of your calves.'**
  String get skillsBodyscanStationsItem1B;

  /// No description provided for @skillsBodyscanStationsItem2A.
  ///
  /// In en, this message translates to:
  /// **'3. Thighs & pelvis'**
  String get skillsBodyscanStationsItem2A;

  /// No description provided for @skillsBodyscanStationsItem2B.
  ///
  /// In en, this message translates to:
  /// **'Let your thighs become heavy. Release any tension in the pelvic area.'**
  String get skillsBodyscanStationsItem2B;

  /// No description provided for @skillsBodyscanStationsItem3A.
  ///
  /// In en, this message translates to:
  /// **'4. Abdomen & back'**
  String get skillsBodyscanStationsItem3A;

  /// No description provided for @skillsBodyscanStationsItem3B.
  ///
  /// In en, this message translates to:
  /// **'Notice the gentle rising and falling of your belly and the contact points along your back.'**
  String get skillsBodyscanStationsItem3B;

  /// No description provided for @skillsBodyscanStationsItem4A.
  ///
  /// In en, this message translates to:
  /// **'5. Chest & heart space'**
  String get skillsBodyscanStationsItem4A;

  /// No description provided for @skillsBodyscanStationsItem4B.
  ///
  /// In en, this message translates to:
  /// **'Expand your chest, making room for each breath.'**
  String get skillsBodyscanStationsItem4B;

  /// No description provided for @skillsBodyscanStationsItem5A.
  ///
  /// In en, this message translates to:
  /// **'6. Hands & fingers'**
  String get skillsBodyscanStationsItem5A;

  /// No description provided for @skillsBodyscanStationsItem5B.
  ///
  /// In en, this message translates to:
  /// **'Feel your palms and fingertips. Notice warmth, tingling, or stillness.'**
  String get skillsBodyscanStationsItem5B;

  /// No description provided for @skillsBodyscanStationsItem6A.
  ///
  /// In en, this message translates to:
  /// **'7. Arms & shoulders'**
  String get skillsBodyscanStationsItem6A;

  /// No description provided for @skillsBodyscanStationsItem6B.
  ///
  /// In en, this message translates to:
  /// **'Let forearms and upper arms rest heavily, consciously dropping your shoulders.'**
  String get skillsBodyscanStationsItem6B;

  /// No description provided for @skillsBodyscanStationsItem7A.
  ///
  /// In en, this message translates to:
  /// **'8. Neck, jaw & face'**
  String get skillsBodyscanStationsItem7A;

  /// No description provided for @skillsBodyscanStationsItem7B.
  ///
  /// In en, this message translates to:
  /// **'Unclench your jaw. Rest your tongue gently against your palate. Smooth your forehead.'**
  String get skillsBodyscanStationsItem7B;

  /// No description provided for @skillsDescribeFactsComparisonsItem0A.
  ///
  /// In en, this message translates to:
  /// **'Judgment (harmful)'**
  String get skillsDescribeFactsComparisonsItem0A;

  /// No description provided for @skillsDescribeFactsComparisonsItem0B.
  ///
  /// In en, this message translates to:
  /// **'“The food is disgusting.”'**
  String get skillsDescribeFactsComparisonsItem0B;

  /// No description provided for @skillsDescribeFactsComparisonsItem0C.
  ///
  /// In en, this message translates to:
  /// **'Fact (descriptive)'**
  String get skillsDescribeFactsComparisonsItem0C;

  /// No description provided for @skillsDescribeFactsComparisonsItem0D.
  ///
  /// In en, this message translates to:
  /// **'“The food tastes too salty to me.”'**
  String get skillsDescribeFactsComparisonsItem0D;

  /// No description provided for @skillsDescribeFactsComparisonsItem1A.
  ///
  /// In en, this message translates to:
  /// **'Judgment (harmful)'**
  String get skillsDescribeFactsComparisonsItem1A;

  /// No description provided for @skillsDescribeFactsComparisonsItem1B.
  ///
  /// In en, this message translates to:
  /// **'“I failed.”'**
  String get skillsDescribeFactsComparisonsItem1B;

  /// No description provided for @skillsDescribeFactsComparisonsItem1C.
  ///
  /// In en, this message translates to:
  /// **'Fact (descriptive)'**
  String get skillsDescribeFactsComparisonsItem1C;

  /// No description provided for @skillsDescribeFactsComparisonsItem1D.
  ///
  /// In en, this message translates to:
  /// **'“I did not finish this task today.”'**
  String get skillsDescribeFactsComparisonsItem1D;

  /// No description provided for @skillsDescribeFactsComparisonsItem2A.
  ///
  /// In en, this message translates to:
  /// **'Judgment (harmful)'**
  String get skillsDescribeFactsComparisonsItem2A;

  /// No description provided for @skillsDescribeFactsComparisonsItem2B.
  ///
  /// In en, this message translates to:
  /// **'“He hates me.”'**
  String get skillsDescribeFactsComparisonsItem2B;

  /// No description provided for @skillsDescribeFactsComparisonsItem2C.
  ///
  /// In en, this message translates to:
  /// **'Fact (descriptive)'**
  String get skillsDescribeFactsComparisonsItem2C;

  /// No description provided for @skillsDescribeFactsComparisonsItem2D.
  ///
  /// In en, this message translates to:
  /// **'“He frowned today.”'**
  String get skillsDescribeFactsComparisonsItem2D;

  /// No description provided for @skillsOppositeEmotionsAngstA.
  ///
  /// In en, this message translates to:
  /// **'Fear / Panic'**
  String get skillsOppositeEmotionsAngstA;

  /// No description provided for @skillsOppositeEmotionsAngstB.
  ///
  /// In en, this message translates to:
  /// **'Action impulse: Avoidance, flight, withdrawal.'**
  String get skillsOppositeEmotionsAngstB;

  /// No description provided for @skillsOppositeEmotionsAngstC.
  ///
  /// In en, this message translates to:
  /// **'Opposite action:\n• Stay in the situation until fear decreases.\n• Head up, shoulders back, open body posture.'**
  String get skillsOppositeEmotionsAngstC;

  /// No description provided for @skillsOppositeEmotionsWutA.
  ///
  /// In en, this message translates to:
  /// **'Anger / Rage'**
  String get skillsOppositeEmotionsWutA;

  /// No description provided for @skillsOppositeEmotionsWutB.
  ///
  /// In en, this message translates to:
  /// **'Action impulse: Attack, yell, blame, slam doors.'**
  String get skillsOppositeEmotionsWutB;

  /// No description provided for @skillsOppositeEmotionsWutC.
  ///
  /// In en, this message translates to:
  /// **'Opposite action:\n• Calmly step away to take space.\n• Consciously lower your voice and speak quietly.\n• Open your hands, relax your body.'**
  String get skillsOppositeEmotionsWutC;

  /// No description provided for @skillsOppositeEmotionsSchamA.
  ///
  /// In en, this message translates to:
  /// **'Shame / Guilt'**
  String get skillsOppositeEmotionsSchamA;

  /// No description provided for @skillsOppositeEmotionsSchamB.
  ///
  /// In en, this message translates to:
  /// **'Action impulse: Hide, avoid eye contact, make yourself invisible.'**
  String get skillsOppositeEmotionsSchamB;

  /// No description provided for @skillsOppositeEmotionsSchamC.
  ///
  /// In en, this message translates to:
  /// **'Opposite action:\n• Look up and hold eye contact.\n• If unjustified shame: Do what you feel ashamed of.'**
  String get skillsOppositeEmotionsSchamC;

  /// No description provided for @skillsOppositeEmotionsTrauerA.
  ///
  /// In en, this message translates to:
  /// **'Sadness / Depression'**
  String get skillsOppositeEmotionsTrauerA;

  /// No description provided for @skillsOppositeEmotionsTrauerB.
  ///
  /// In en, this message translates to:
  /// **'Action impulse: Stay in bed, darkness, isolation.'**
  String get skillsOppositeEmotionsTrauerB;

  /// No description provided for @skillsOppositeEmotionsTrauerC.
  ///
  /// In en, this message translates to:
  /// **'Opposite action:\n• Open the curtains, turn on lights.\n• Meet with someone or go for a walk outside.'**
  String get skillsOppositeEmotionsTrauerC;

  /// No description provided for @skillsSkillNameDistractionWords.
  ///
  /// In en, this message translates to:
  /// **'Word Finding'**
  String get skillsSkillNameDistractionWords;

  /// No description provided for @skillsSkillNameDistractionGame.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get skillsSkillNameDistractionGame;

  /// No description provided for @skillsSkillDescriptionDistractionWords.
  ///
  /// In en, this message translates to:
  /// **'Name words for a random letter and category.'**
  String get skillsSkillDescriptionDistractionWords;

  /// No description provided for @skillsSkillDescriptionDistractionGame.
  ///
  /// In en, this message translates to:
  /// **'Play a short jump-and-dodge reaction game.'**
  String get skillsSkillDescriptionDistractionGame;

  /// No description provided for @skillsWiseMindAudioReadError.
  ///
  /// In en, this message translates to:
  /// **'Could not read the selected audio file.'**
  String get skillsWiseMindAudioReadError;

  /// No description provided for @skillsWiseMindAudioLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load audio file.'**
  String get skillsWiseMindAudioLoadError;

  /// No description provided for @skillsWiseMindAudioNotFound.
  ///
  /// In en, this message translates to:
  /// **'Audio file not found. Please pick it again.'**
  String get skillsWiseMindAudioNotFound;

  /// No description provided for @skillsWiseMindAudioPlayError.
  ///
  /// In en, this message translates to:
  /// **'Could not play audio file.'**
  String get skillsWiseMindAudioPlayError;

  /// No description provided for @skillsWiseMindNoAudioSelected.
  ///
  /// In en, this message translates to:
  /// **'No audio file selected'**
  String get skillsWiseMindNoAudioSelected;

  /// No description provided for @skillsWiseMindChooseAudio.
  ///
  /// In en, this message translates to:
  /// **'Choose audio file'**
  String get skillsWiseMindChooseAudio;

  /// No description provided for @skillsWiseMindPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get skillsWiseMindPlay;

  /// No description provided for @skillsWiseMindPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get skillsWiseMindPause;

  /// No description provided for @skillsWiseMindChangeAudio.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get skillsWiseMindChangeAudio;

  /// No description provided for @skillsWiseMindRemoveAudio.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get skillsWiseMindRemoveAudio;

  /// No description provided for @skillsDistractionWordsRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'New prompt'**
  String get skillsDistractionWordsRefreshTooltip;

  /// No description provided for @skillsDistractionMathRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'New numbers'**
  String get skillsDistractionMathRefreshTooltip;

  /// No description provided for @skillsCustomDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{name}\"?'**
  String skillsCustomDeleteConfirm(String name);

  /// No description provided for @logSectionOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Section Order'**
  String get logSectionOrderTitle;

  /// No description provided for @logSectionOrderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Move sections up or down to change their order in the Protocol tab.'**
  String get logSectionOrderSubtitle;

  /// No description provided for @setupWizardTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Logbook'**
  String get setupWizardTitle;

  /// No description provided for @setupWizardStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String setupWizardStepOf(int current, int total);

  /// No description provided for @setupWizardSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get setupWizardSkip;

  /// No description provided for @setupWizardFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get setupWizardFinish;

  /// No description provided for @setupWizardNameQuestion.
  ///
  /// In en, this message translates to:
  /// **'Would you like to enter a name?'**
  String get setupWizardNameQuestion;

  /// No description provided for @setupWizardNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional — used in the greeting and PDF exports. You can change it anytime in Settings.'**
  String get setupWizardNameSubtitle;

  /// No description provided for @setupWizardDissociationQuestion.
  ///
  /// In en, this message translates to:
  /// **'Enable dissociation features?'**
  String get setupWizardDissociationQuestion;

  /// No description provided for @setupWizardBehaviorsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Your Problem Behaviors & New Ways'**
  String get setupWizardBehaviorsQuestion;

  /// No description provided for @setupWizardBehaviorsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add, rename, or remove items below. You can change these anytime in Log Settings.'**
  String get setupWizardBehaviorsSubtitle;

  /// No description provided for @setupWizardNewItemHint.
  ///
  /// In en, this message translates to:
  /// **'Add item...'**
  String get setupWizardNewItemHint;

  /// No description provided for @setupWizardCrisisQuestion.
  ///
  /// In en, this message translates to:
  /// **'Show crisis safety contact buttons?'**
  String get setupWizardCrisisQuestion;

  /// No description provided for @setupWizardCrisisSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optionally configure numbers for quick calling during high distress.'**
  String get setupWizardCrisisSubtitle;

  /// No description provided for @curveIntervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Time interval'**
  String get curveIntervalLabel;

  /// No description provided for @curveInterval30m.
  ///
  /// In en, this message translates to:
  /// **'30 min'**
  String get curveInterval30m;

  /// No description provided for @curveInterval1h.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get curveInterval1h;

  /// No description provided for @curveInterval2h.
  ///
  /// In en, this message translates to:
  /// **'2 hours'**
  String get curveInterval2h;

  /// No description provided for @curveMiscSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous'**
  String get curveMiscSectionTitle;

  /// No description provided for @setupWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to explore the settings and customize the app to your needs.\n\nEach tab also has its own tab-specific settings that only appear while you are in that tab — so it is worth opening the settings icon on every tab before getting started.'**
  String get setupWelcomeBody;

  /// No description provided for @setupWelcomeButton.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get setupWelcomeButton;

  /// No description provided for @changelogTitle.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get changelogTitle;

  /// No description provided for @backupReminderNever.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created a backup yet. Export one regularly to keep your data safe.'**
  String get backupReminderNever;

  /// No description provided for @backupReminderDays.
  ///
  /// In en, this message translates to:
  /// **'Last backup was {days} days ago. Consider exporting a fresh backup.'**
  String backupReminderDays(int days);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
