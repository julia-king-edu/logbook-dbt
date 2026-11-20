import '../../features/skills/models/skill_models.dart';

abstract class SkillsLocalizations {
  const SkillsLocalizations();

  // Tab & Categories
  String get chainTitle;
  String get chainSubtitle;
  String get chainEmergencySubtitle;
  String get crisisCategoryTitle;
  String get crisisCategorySubtitle;
  String get stressToleranceCategoryTitle;
  String get stressToleranceCategorySubtitle;
  String get emotionCategoryTitle;
  String get emotionCategorySubtitle;
  String get mindfulnessCategoryTitle;
  String get mindfulnessCategorySubtitle;
  String get emptyCategory;
  String get customBadge;
  String get addSkillTooltip;
  String get assignToChainTooltip;

  // Skillskette Sheet
  String get assignSheetTitle;
  String get assignSelectedPrefix;
  String get assignRecommendation;
  String get slot1Rec;
  String get slot2Rec;
  String get slot3Rec;
  String get slot4Rec;
  String get slot5Rec;
  String get slotUnassigned;
  String slotAssignedSnackbar(String name, int slot);

  // Add Skill Sheet
  String get addSheetTitle;
  String get fromTemplatesTitle;
  String get allTemplatesAdded;
  String get createCustomButton;
  String get createCustomTitle;
  String get customNameLabel;
  String get customChooseIcon;
  String get customDescLabel;
  String get customCancelAction;
  String get customCreateAction;
  String templateAddedSnackbar(String name);
  String customCreatedSnackbar(String name);
  String customDeletedSnackbar(String name);
  String get customDeleteAction;
  String get customInstructionsTitle;
  String get customNoDesc;

  // Predefined Skill Names & Descriptions
  String skillName(String id);
  String skillDescription(String id);

  // Sensory Stimuli Items & Senses
  String senseTitle(String id);
  String senseDescription(String id);
  String? senseSafetyWarning(String id);
  String senseFilterLabel(String senseKey);
  String get timerStartLabel;
  String get addCustomSubSkillButton;
  String get customSubSkillTitleLabel;
  String get customSubSkillDescLabel;
  String get customSubSkillCategoryLabel;
  String get customSubSkillTimerLabel;

  // Interactive Guidance
  String categoryBadge(SkillCategory category);

  // Paced Breathing
  String get pacedBreathingRhythm;
  String get pacedInhale;
  String get pacedHold;
  String get pacedExhale;
  String get pacedPause;
  String get pacedReady;
  String get pacedStart;
  String get pacedStop;
  String get pacedVagusNote;

  // Wallsits
  String get wallsitsInstructionsTitle;
  String get wallsitsInstructions;
  String wallsitsRemaining(int sec);
  String get wallsitsGoal;
  String get wallsitsStart;
  String get wallsitsStop;

  // Distraction (Ablenkung)
  String get mathNote;
  String get distractionMathModeTitle;
  String distractionMathRule(int sub);
  String get distractionWordsModeTitle;
  String get distractionWordsPrefix;
  String get distractionWordsConnector;
  String distractionWordsPrompt(String letter, String category);
  String get distractionWordLetters;
  List<String> get distractionWordCategories;
  String get distractionGameModeTitle;
  String get distractionGameHint;
  String get distractionGameStart;
  String get distractionGameJump;
  String get distractionGameRestart;
  String distractionGameScore(int score);
  String distractionGameBest(int best);
  String distractionGameOver(int score);

  // STOP
  List<(String, String)> get stopSteps;

  // PMR
  String get pmrTenseTitle;
  String get pmrReleaseTitle;
  String get pmrReadyTitle;
  String pmrTenseDetail(int sec);
  String pmrReleaseDetail(int sec);
  String get pmrReadyDetail;
  String get pmrStartButton;
  String pmrNextGroupHint(String group);
  String get pmrCompletedTitle;

  // Grounding
  String get groundingPrompt;
  List<(String, String)> get groundingItems;

  // IMPROVE
  List<(String, String)> get improveFacets;

  // Opposite Action
  String get oppositePrompt;
  Map<String, (String, String, String)> get oppositeEmotions;

  // Check the Facts
  List<String> get checkFactsSteps;

  // Emotion Wave
  String get emotionWaveNote;
  String emotionWaveRemaining(int sec);
  String get emotionWave90s;
  String get emotionWaveStart;
  String get emotionWaveStop;

  // Radical Acceptance
  String get radicalAcceptanceFormulaTitle;
  String get radicalAcceptanceFormula;
  String get radicalAcceptanceDetail;

  // Willingness & Half-Smile
  String get willingHandsTitle;
  String get willingHandsDetail;
  String get halfSmileTitle;
  String get halfSmileDetail;
  List<(String, String)> get halfSmileSituations;

  // What Makes the Difference (Vorsicht Falle)
  String get whatMakesDifferenceIntro;
  String get whatMakesDifferenceTodayHeader;
  String get whatMakesDifferenceThenHeader;
  List<(String, String)> get whatMakesDifferencePairs;

  // Pros & Cons (Problem Behavior vs. Skills)
  String get prosConsProblemHeader;
  String get prosConsSkillsHeader;
  String get prosConsProsLabel;
  String get prosConsConsLabel;
  String get prosConsShortTermLabel;
  String get prosConsLongTermLabel;
  String get prosConsEmptyHint;

  // Problem & Solution Analysis
  List<(String, String)> get problemSolutionSteps;

  // Four Steps to the New Way
  List<(String, String)> get fourStepsNewWay;

  // Turn the Mind
  String get oldWayTitle;
  String get oldWayDetail;
  String get newWayTitle;
  String get newWayDetail;

  // Positive Events
  String get positiveEventsTitle;
  List<String> get positiveEventsSuggestions;

  // Wise Mind
  String get wiseMindNote;
  String get wiseMindImpulseTitle;
  String get wiseMindImpulse;
  String get wiseMindButton;
  String wiseMindSeconds(int sec);

  // Connection Tether
  String get connectionTetherTitle;
  String get connectionTetherDetail;

  // Just Notice
  String get justNoticeNote;
  String get justNotice2Min;
  String justNoticeSeconds(int sec);
  String get justNoticeStart;
  String get justNoticeStop;

  // Describe Facts
  List<(String, String, String, String)> get describeFactsComparisons;

  // One-Mindfully
  String get oneMindfullyNote;
  String get oneMindfully3Min;
  String oneMindfullySeconds(int sec);
  String get oneMindfullyStart;
  String get oneMindfullyStop;

  // Bodyscan
  List<(String, String)> get bodyscanStations;
  String get bodyscanBack;
  String get bodyscanNext;

  // Breath Awareness
  String get breathAwarenessNote;

  // Leaves on Stream
  String get leavesOnStreamNote;
  String get leavesOnStreamHint;

  // PMR Body Parts Progression
  List<String> get pmrBodyParts;

  // Radical Acceptance Coping Statements
  List<String> get radicalAcceptanceStatements;

  // Opposite Action Second Layer
  String get oppositeActionTitle;
  String get actionUrgeTitle;
  String get backToEmotions;

  // Breath Awareness
  String get breathTapCircleHint;

  // Custom Skill Editing & Predefined Skill Visibility
  String get editCustomTitle;
  String get customSaveAction;
  String customEditedSnackbar(String name);

  // Math Boxes
  String mathStartBoxTitle(int val);
  String get mathStartBoxInstruction;
  String get mathStep1BoxTitle;
  String get mathStep1BoxInstruction;
  String get mathStep2BoxTitle;
  String get mathStep2BoxInstruction;
  String get mathCycleRepeatInstruction;
  String get mathNewStartNumberButton;

  // Leaves on Stream
  String get leavesEmptyPrompt;

  // PMR
  String get pmrNextGroup;
  String get pmrBodyPartsTitle;

  // Radical Acceptance
  String get radicalAcceptanceStatementsTitle;

  // Sensory Stimuli filtering
  String sensoryShowAll(int count);
  String get sensoryShowFavoritesOnly;
  String get sensoryNoFavorites;
}
