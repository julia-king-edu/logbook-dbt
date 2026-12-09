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
  /// **'1. Daily reflection'**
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
  /// **'2. Symptoms'**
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
  /// **'3. New ways'**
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
  /// **'4. Problem behavior'**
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
  /// **'5. Influences'**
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

  /// No description provided for @showTensionDotNumbersLabel.
  ///
  /// In en, this message translates to:
  /// **'Show numbers on tension points'**
  String get showTensionDotNumbersLabel;

  /// No description provided for @showDissociationDiaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Enable dissociation diary'**
  String get showDissociationDiaryLabel;

  /// No description provided for @showDissociationDiarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allows choosing the dissociation questionnaire during high-tension analyses and includes it in Review and PDF export.'**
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
