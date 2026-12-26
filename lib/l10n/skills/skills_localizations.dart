import '../../features/skills/models/skill_models.dart';
import '../app_localizations.dart';

/// Structured wrapper around skills translations generated from
/// `lib/l10n/app_en.arb` and `lib/l10n/app_de.arb` via `flutter gen-l10n`.
class SkillsLocalizations {
  const SkillsLocalizations(this._l10n);

  final AppLocalizations _l10n;

  String get chainTitle => _l10n.skillsChainTitle;
  String get chainHighStressTitle => _l10n.skillsChainHighStressTitle;
  String get chainDissociationTitle => _l10n.skillsChainDissociationTitle;
  String get tabHighTension => _l10n.skillsTabHighTension;
  String get tabDissociation => _l10n.skillsTabDissociation;
  String get customDeleteBlockedInOtherChain =>
      _l10n.skillsCustomDeleteBlockedInOtherChain;
  String customDeleteOtherTabWarning(String name) =>
      _l10n.skillsCustomDeleteOtherTabWarning(name);
  String get chainSubtitle => _l10n.skillsChainSubtitle;
  String get chainEmergencySubtitle => _l10n.skillsChainEmergencySubtitle;
  String get swipeToSwitchChainHint => _l10n.skillsSwipeToSwitchChainHint;
  String get crisisCategoryTitle => _l10n.skillsCrisisCategoryTitle;
  String get crisisCategorySubtitle => _l10n.skillsCrisisCategorySubtitle;
  String get stressToleranceCategoryTitle => _l10n.skillsStressToleranceCategoryTitle;
  String get stressToleranceCategorySubtitle => _l10n.skillsStressToleranceCategorySubtitle;
  String get emotionCategoryTitle => _l10n.skillsEmotionCategoryTitle;
  String get emotionCategorySubtitle => _l10n.skillsEmotionCategorySubtitle;
  String get mindfulnessCategoryTitle => _l10n.skillsMindfulnessCategoryTitle;
  String get mindfulnessCategorySubtitle => _l10n.skillsMindfulnessCategorySubtitle;
  String get emptyCategory => _l10n.skillsEmptyCategory;
  String get customBadge => _l10n.skillsCustomBadge;
  String get addSkillTooltip => _l10n.skillsAddSkillTooltip;
  String get assignToChainTooltip => _l10n.skillsAssignToChainTooltip;
  String get assignToHighStressTooltip =>
      _l10n.skillsAssignToHighStressTooltip;
  String get assignToDissociationTooltip =>
      _l10n.skillsAssignToDissociationTooltip;
  String get assignSheetTitle => _l10n.skillsAssignSheetTitle;
  String get assignHighStressSheetTitle =>
      _l10n.skillsAssignHighStressSheetTitle;
  String get assignDissociationSheetTitle =>
      _l10n.skillsAssignDissociationSheetTitle;
  String get assignSelectedPrefix => _l10n.skillsAssignSelectedPrefix;
  String get assignRecommendation => _l10n.skillsAssignRecommendation;
  String get assignDissociationRecommendation =>
      _l10n.skillsAssignDissociationRecommendation;
  String get slot1Rec => _l10n.skillsSlot1Rec;
  String get slot2Rec => _l10n.skillsSlot2Rec;
  String get slot3Rec => _l10n.skillsSlot3Rec;
  String get slot4Rec => _l10n.skillsSlot4Rec;
  String get slot5Rec => _l10n.skillsSlot5Rec;
  String get slotUnassigned => _l10n.skillsSlotUnassigned;
  String get addSheetTitle => _l10n.skillsAddSheetTitle;
  String get fromTemplatesTitle => _l10n.skillsFromTemplatesTitle;
  String get allTemplatesAdded => _l10n.skillsAllTemplatesAdded;
  String get createCustomButton => _l10n.skillsCreateCustomButton;
  String get createCustomTitle => _l10n.skillsCreateCustomTitle;
  String get customNameLabel => _l10n.skillsCustomNameLabel;
  String get customChooseIcon => _l10n.skillsCustomChooseIcon;
  String get customDescLabel => _l10n.skillsCustomDescLabel;
  String get customCancelAction => _l10n.skillsCustomCancelAction;
  String get customCreateAction => _l10n.skillsCustomCreateAction;
  String get customDeleteAction => _l10n.skillsCustomDeleteAction;
  String get customInstructionsTitle => _l10n.skillsCustomInstructionsTitle;
  String get customNoDesc => _l10n.skillsCustomNoDesc;
  String get timerStartLabel => _l10n.skillsTimerStartLabel;
  String get addCustomSubSkillButton => _l10n.skillsAddCustomSubSkillButton;
  String get customSubSkillTitleLabel => _l10n.skillsCustomSubSkillTitleLabel;
  String get customSubSkillDescLabel => _l10n.skillsCustomSubSkillDescLabel;
  String get customSubSkillCategoryLabel => _l10n.skillsCustomSubSkillCategoryLabel;
  String get customSubSkillTimerLabel => _l10n.skillsCustomSubSkillTimerLabel;
  String get pacedBreathingRhythm => _l10n.skillsPacedBreathingRhythm;
  String get pacedInhale => _l10n.skillsPacedInhale;
  String get pacedHold => _l10n.skillsPacedHold;
  String get pacedExhale => _l10n.skillsPacedExhale;
  String get pacedPause => _l10n.skillsPacedPause;
  String get pacedReady => _l10n.skillsPacedReady;
  String get pacedStart => _l10n.skillsPacedStart;
  String get pacedStop => _l10n.skillsPacedStop;
  String get pacedVagusNote => _l10n.skillsPacedVagusNote;
  String get wallsitsInstructionsTitle => _l10n.skillsWallsitsInstructionsTitle;
  String get wallsitsInstructions => _l10n.skillsWallsitsInstructions;
  String get wallsitsGoal => _l10n.skillsWallsitsGoal;
  String get wallsitsStart => _l10n.skillsWallsitsStart;
  String get wallsitsStop => _l10n.skillsWallsitsStop;
  String get mathNote => _l10n.skillsMathNote;
  String get distractionMathModeTitle => _l10n.skillsDistractionMathModeTitle;
  String get distractionWordsModeTitle => _l10n.skillsDistractionWordsModeTitle;
  String get distractionWordsPrefix => _l10n.skillsDistractionWordsPrefix;
  String get distractionWordsConnector => _l10n.skillsDistractionWordsConnector;
  String get distractionWordLetters => _l10n.skillsDistractionWordLetters;
  String get distractionGameModeTitle => _l10n.skillsDistractionGameModeTitle;
  String get distractionGameHint => _l10n.skillsDistractionGameHint;
  String get distractionGameStart => _l10n.skillsDistractionGameStart;
  String get distractionGameJump => _l10n.skillsDistractionGameJump;
  String get distractionGameRestart => _l10n.skillsDistractionGameRestart;
  String get pmrTenseTitle => _l10n.skillsPmrTenseTitle;
  String get pmrReleaseTitle => _l10n.skillsPmrReleaseTitle;
  String get pmrReadyTitle => _l10n.skillsPmrReadyTitle;
  String get pmrReadyDetail => _l10n.skillsPmrReadyDetail;
  String get pmrStartButton => _l10n.skillsPmrStartButton;
  String get pmrCompletedTitle => _l10n.skillsPmrCompletedTitle;
  String get groundingPrompt => _l10n.skillsGroundingPrompt;
  String get oppositePrompt => _l10n.skillsOppositePrompt;
  String get emotionWaveNote => _l10n.skillsEmotionWaveNote;
  String get emotionWave90s => _l10n.skillsEmotionWave90s;
  String get emotionWaveStart => _l10n.skillsEmotionWaveStart;
  String get emotionWaveStop => _l10n.skillsEmotionWaveStop;
  String get radicalAcceptanceFormulaTitle => _l10n.skillsRadicalAcceptanceFormulaTitle;
  String get radicalAcceptanceFormula => _l10n.skillsRadicalAcceptanceFormula;
  String get radicalAcceptanceDetail => _l10n.skillsRadicalAcceptanceDetail;
  String get willingHandsTitle => _l10n.skillsWillingHandsTitle;
  String get willingHandsDetail => _l10n.skillsWillingHandsDetail;
  String get halfSmileTitle => _l10n.skillsHalfSmileTitle;
  String get halfSmileDetail => _l10n.skillsHalfSmileDetail;
  String get whatMakesDifferenceIntro => _l10n.skillsWhatMakesDifferenceIntro;
  String get whatMakesDifferenceTodayHeader => _l10n.skillsWhatMakesDifferenceTodayHeader;
  String get whatMakesDifferenceThenHeader => _l10n.skillsWhatMakesDifferenceThenHeader;
  String get prosConsProblemHeader => _l10n.skillsProsConsProblemHeader;
  String get prosConsSkillsHeader => _l10n.skillsProsConsSkillsHeader;
  String get prosConsProsLabel => _l10n.skillsProsConsProsLabel;
  String get prosConsConsLabel => _l10n.skillsProsConsConsLabel;
  String get prosConsShortTermLabel => _l10n.skillsProsConsShortTermLabel;
  String get prosConsLongTermLabel => _l10n.skillsProsConsLongTermLabel;
  String get prosConsEmptyHint => _l10n.skillsProsConsEmptyHint;
  String get oldWayTitle => _l10n.skillsOldWayTitle;
  String get oldWayDetail => _l10n.skillsOldWayDetail;
  String get newWayTitle => _l10n.skillsNewWayTitle;
  String get newWayDetail => _l10n.skillsNewWayDetail;
  String get positiveEventsTitle => _l10n.skillsPositiveEventsTitle;
  String get wiseMindNote => _l10n.skillsWiseMindNote;
  String get wiseMindImpulseTitle => _l10n.skillsWiseMindImpulseTitle;
  String get wiseMindImpulse => _l10n.skillsWiseMindImpulse;
  String get wiseMindButton => _l10n.skillsWiseMindButton;
  String get connectionTetherTitle => _l10n.skillsConnectionTetherTitle;
  String get connectionTetherDetail => _l10n.skillsConnectionTetherDetail;
  String get justNoticeNote => _l10n.skillsJustNoticeNote;
  String get justNotice2Min => _l10n.skillsJustNotice2Min;
  String get justNoticeStart => _l10n.skillsJustNoticeStart;
  String get justNoticeStop => _l10n.skillsJustNoticeStop;
  String get oneMindfullyNote => _l10n.skillsOneMindfullyNote;
  String get oneMindfully3Min => _l10n.skillsOneMindfully3Min;
  String get oneMindfullyStart => _l10n.skillsOneMindfullyStart;
  String get oneMindfullyStop => _l10n.skillsOneMindfullyStop;
  String get bodyscanBack => _l10n.skillsBodyscanBack;
  String get bodyscanNext => _l10n.skillsBodyscanNext;
  String get breathAwarenessNote => _l10n.skillsBreathAwarenessNote;
  String get leavesOnStreamNote => _l10n.skillsLeavesOnStreamNote;
  String get leavesOnStreamHint => _l10n.skillsLeavesOnStreamHint;
  String get oppositeActionTitle => _l10n.skillsOppositeActionTitle;
  String get actionUrgeTitle => _l10n.skillsActionUrgeTitle;
  String get backToEmotions => _l10n.skillsBackToEmotions;
  String get breathTapCircleHint => _l10n.skillsBreathTapCircleHint;
  String get editCustomTitle => _l10n.skillsEditCustomTitle;
  String get customSaveAction => _l10n.skillsCustomSaveAction;
  String get mathStartBoxInstruction => _l10n.skillsMathStartBoxInstruction;
  String get mathStep1BoxTitle => _l10n.skillsMathStep1BoxTitle;
  String get mathStep1BoxInstruction => _l10n.skillsMathStep1BoxInstruction;
  String get mathStep2BoxTitle => _l10n.skillsMathStep2BoxTitle;
  String get mathStep2BoxInstruction => _l10n.skillsMathStep2BoxInstruction;
  String get mathCycleRepeatInstruction => _l10n.skillsMathCycleRepeatInstruction;
  String get mathNewStartNumberButton => _l10n.skillsMathNewStartNumberButton;
  String get leavesEmptyPrompt => _l10n.skillsLeavesEmptyPrompt;
  String get pmrNextGroup => _l10n.skillsPmrNextGroup;
  String get pmrBodyPartsTitle => _l10n.skillsPmrBodyPartsTitle;
  String get radicalAcceptanceStatementsTitle => _l10n.skillsRadicalAcceptanceStatementsTitle;
  String get sensoryShowFavoritesOnly => _l10n.skillsSensoryShowFavoritesOnly;
  String get sensoryNoFavorites => _l10n.skillsSensoryNoFavorites;
  String get wiseMindAudioReadError => _l10n.skillsWiseMindAudioReadError;
  String get wiseMindAudioLoadError => _l10n.skillsWiseMindAudioLoadError;
  String get wiseMindAudioNotFound => _l10n.skillsWiseMindAudioNotFound;
  String get wiseMindAudioPlayError => _l10n.skillsWiseMindAudioPlayError;
  String get wiseMindNoAudioSelected => _l10n.skillsWiseMindNoAudioSelected;
  String get wiseMindChooseAudio => _l10n.skillsWiseMindChooseAudio;
  String get wiseMindPlay => _l10n.skillsWiseMindPlay;
  String get wiseMindPause => _l10n.skillsWiseMindPause;
  String get wiseMindChangeAudio => _l10n.skillsWiseMindChangeAudio;
  String get wiseMindRemoveAudio => _l10n.skillsWiseMindRemoveAudio;
  String get distractionWordsRefreshTooltip => _l10n.skillsDistractionWordsRefreshTooltip;
  String get distractionMathRefreshTooltip => _l10n.skillsDistractionMathRefreshTooltip;
  String customDeleteConfirm(String name) => _l10n.skillsCustomDeleteConfirm(name);

  String slotAssignedSnackbar(String name, int slot) => _l10n.skillsSlotAssignedSnackbar(name, slot);
  String templateAddedSnackbar(String name) => _l10n.skillsTemplateAddedSnackbar(name);
  String customCreatedSnackbar(String name) => _l10n.skillsCustomCreatedSnackbar(name);
  String customDeletedSnackbar(String name) => _l10n.skillsCustomDeletedSnackbar(name);
  String wallsitsRemaining(int sec) => _l10n.skillsWallsitsRemaining(sec);
  String distractionMathRule(int sub) => _l10n.skillsDistractionMathRule(sub);
  String distractionWordsPrompt(String letter, String category) => _l10n.skillsDistractionWordsPrompt(letter, category);
  String distractionGameScore(int score) => _l10n.skillsDistractionGameScore(score);
  String distractionGameBest(int best) => _l10n.skillsDistractionGameBest(best);
  String distractionGameOver(int score) => _l10n.skillsDistractionGameOver(score);
  String pmrTenseDetail(int sec) => _l10n.skillsPmrTenseDetail(sec);
  String pmrReleaseDetail(int sec) => _l10n.skillsPmrReleaseDetail(sec);
  String pmrNextGroupHint(String group) => _l10n.skillsPmrNextGroupHint(group);
  String emotionWaveRemaining(int sec) => _l10n.skillsEmotionWaveRemaining(sec);
  String wiseMindSeconds(int sec) => _l10n.skillsWiseMindSeconds(sec);
  String justNoticeSeconds(int sec) => _l10n.skillsJustNoticeSeconds(sec);
  String oneMindfullySeconds(int sec) => _l10n.skillsOneMindfullySeconds(sec);
  String customEditedSnackbar(String name) => _l10n.skillsCustomEditedSnackbar(name);
  String mathStartBoxTitle(int val) => _l10n.skillsMathStartBoxTitle(val);
  String sensoryShowAll(int count) => _l10n.skillsSensoryShowAll(count);

  String skillName(String id) => switch (id) {
    'sensory_stimuli' => _l10n.skillsSkillNameSensoryStimuli,
    'paced_breathing' => _l10n.skillsSkillNamePacedBreathing,
    'wallsits' => _l10n.skillsSkillNameWallsits,
    'distraction_math' => _l10n.skillsSkillNameDistractionMath,
    'distraction_words' => _l10n.skillsSkillNameDistractionWords,
    'distraction_game' => _l10n.skillsSkillNameDistractionGame,
    'stop_skill' => _l10n.skillsSkillNameStopSkill,
    'pmr' => _l10n.skillsSkillNamePmr,
    'grounding_54321' => _l10n.skillsSkillNameGrounding54321,
    'improve_moment' => _l10n.skillsSkillNameImproveMoment,
    'what_makes_difference' => _l10n.skillsSkillNameWhatMakesDifference,
    'pros_cons' => _l10n.skillsSkillNameProsCons,
    'problem_solution_analysis' => _l10n.skillsSkillNameProblemSolutionAnalysis,
    'opposite_action' => _l10n.skillsSkillNameOppositeAction,
    'check_facts' => _l10n.skillsSkillNameCheckFacts,
    'emotion_wave' => _l10n.skillsSkillNameEmotionWave,
    'radical_acceptance' => _l10n.skillsSkillNameRadicalAcceptance,
    'willingness' => _l10n.skillsSkillNameWillingness,
    'half_smile' => _l10n.skillsSkillNameHalfSmile,
    'four_steps_new_way' => _l10n.skillsSkillNameFourStepsNewWay,
    'positive_events' => _l10n.skillsSkillNamePositiveEvents,
    'wise_mind' => _l10n.skillsSkillNameWiseMind,
    'connection_tether' => _l10n.skillsSkillNameConnectionTether,
    'just_notice' => _l10n.skillsSkillNameJustNotice,
    'describe_facts' => _l10n.skillsSkillNameDescribeFacts,
    'one_mindfully' => _l10n.skillsSkillNameOneMindfully,
    'bodyscan' => _l10n.skillsSkillNameBodyscan,
    'breath_awareness' => _l10n.skillsSkillNameBreathAwareness,
    'leaves_on_stream' => _l10n.skillsSkillNameLeavesOnStream,
    _ => id,
  };

  String skillDescription(String id) => switch (id) {
    'sensory_stimuli' => _l10n.skillsSkillDescriptionSensoryStimuli,
    'paced_breathing' => _l10n.skillsSkillDescriptionPacedBreathing,
    'wallsits' => _l10n.skillsSkillDescriptionWallsits,
    'distraction_math' => _l10n.skillsSkillDescriptionDistractionMath,
    'distraction_words' => _l10n.skillsSkillDescriptionDistractionWords,
    'distraction_game' => _l10n.skillsSkillDescriptionDistractionGame,
    'stop_skill' => _l10n.skillsSkillDescriptionStopSkill,
    'pmr' => _l10n.skillsSkillDescriptionPmr,
    'grounding_54321' => _l10n.skillsSkillDescriptionGrounding54321,
    'improve_moment' => _l10n.skillsSkillDescriptionImproveMoment,
    'what_makes_difference' => _l10n.skillsSkillDescriptionWhatMakesDifference,
    'pros_cons' => _l10n.skillsSkillDescriptionProsCons,
    'problem_solution_analysis' => _l10n.skillsSkillDescriptionProblemSolutionAnalysis,
    'opposite_action' => _l10n.skillsSkillDescriptionOppositeAction,
    'check_facts' => _l10n.skillsSkillDescriptionCheckFacts,
    'emotion_wave' => _l10n.skillsSkillDescriptionEmotionWave,
    'radical_acceptance' => _l10n.skillsSkillDescriptionRadicalAcceptance,
    'willingness' => _l10n.skillsSkillDescriptionWillingness,
    'half_smile' => _l10n.skillsSkillDescriptionHalfSmile,
    'four_steps_new_way' => _l10n.skillsSkillDescriptionFourStepsNewWay,
    'positive_events' => _l10n.skillsSkillDescriptionPositiveEvents,
    'wise_mind' => _l10n.skillsSkillDescriptionWiseMind,
    'connection_tether' => _l10n.skillsSkillDescriptionConnectionTether,
    'just_notice' => _l10n.skillsSkillDescriptionJustNotice,
    'describe_facts' => _l10n.skillsSkillDescriptionDescribeFacts,
    'one_mindfully' => _l10n.skillsSkillDescriptionOneMindfully,
    'bodyscan' => _l10n.skillsSkillDescriptionBodyscan,
    'breath_awareness' => _l10n.skillsSkillDescriptionBreathAwareness,
    'leaves_on_stream' => _l10n.skillsSkillDescriptionLeavesOnStream,
    '_' => _l10n.skillsSkillDescriptionDefault,
    _ => '',
  };

  String senseTitle(String id) => switch (id) {
    'eispack' => _l10n.skillsSenseTitleEispack,
    'igelball' => _l10n.skillsSenseTitleIgelball,
    'kaltes_wasser' => _l10n.skillsSenseTitleKaltesWasser,
    'gummiband' => _l10n.skillsSenseTitleGummiband,
    'center_shock' => _l10n.skillsSenseTitleCenterShock,
    'chillibonbon' => _l10n.skillsSenseTitleChillibonbon,
    'zitrone' => _l10n.skillsSenseTitleZitrone,
    'fishermans' => _l10n.skillsSenseTitleFishermans,
    'ammoniak' => _l10n.skillsSenseTitleAmmoniak,
    'japanisches_oel' => _l10n.skillsSenseTitleJapanischesOel,
    'lavendel' => _l10n.skillsSenseTitleLavendel,
    'knackfolie' => _l10n.skillsSenseTitleKnackfolie,
    'signalton' => _l10n.skillsSenseTitleSignalton,
    'meeresrauschen' => _l10n.skillsSenseTitleMeeresrauschen,
    'augenbewegung' => _l10n.skillsSenseTitleAugenbewegung,
    'optische_muster' => _l10n.skillsSenseTitleOptischeMuster,
    'heisser_stuhl' => _l10n.skillsSenseTitleHeisserStuhl,
    'treppenlaufen' => _l10n.skillsSenseTitleTreppenlaufen,
    'seilspringen' => _l10n.skillsSenseTitleSeilspringen,
    'stelle_sprinten' => _l10n.skillsSenseTitleStelleSprinten,
    'liegestuetze' => _l10n.skillsSenseTitleLiegestuetze,
    'kniebeugen' => _l10n.skillsSenseTitleKniebeugen,
    'tennisball' => _l10n.skillsSenseTitleTennisball,
    'tanzen' => _l10n.skillsSenseTitleTanzen,
    _ => id,
  };

  String senseDescription(String id) => switch (id) {
    'eispack' => _l10n.skillsSenseDescriptionEispack,
    'igelball' => _l10n.skillsSenseDescriptionIgelball,
    'kaltes_wasser' => _l10n.skillsSenseDescriptionKaltesWasser,
    'gummiband' => _l10n.skillsSenseDescriptionGummiband,
    'center_shock' => _l10n.skillsSenseDescriptionCenterShock,
    'chillibonbon' => _l10n.skillsSenseDescriptionChillibonbon,
    'zitrone' => _l10n.skillsSenseDescriptionZitrone,
    'fishermans' => _l10n.skillsSenseDescriptionFishermans,
    'ammoniak' => _l10n.skillsSenseDescriptionAmmoniak,
    'japanisches_oel' => _l10n.skillsSenseDescriptionJapanischesOel,
    'lavendel' => _l10n.skillsSenseDescriptionLavendel,
    'knackfolie' => _l10n.skillsSenseDescriptionKnackfolie,
    'signalton' => _l10n.skillsSenseDescriptionSignalton,
    'meeresrauschen' => _l10n.skillsSenseDescriptionMeeresrauschen,
    'augenbewegung' => _l10n.skillsSenseDescriptionAugenbewegung,
    'optische_muster' => _l10n.skillsSenseDescriptionOptischeMuster,
    'heisser_stuhl' => _l10n.skillsSenseDescriptionHeisserStuhl,
    'treppenlaufen' => _l10n.skillsSenseDescriptionTreppenlaufen,
    'seilspringen' => _l10n.skillsSenseDescriptionSeilspringen,
    'stelle_sprinten' => _l10n.skillsSenseDescriptionStelleSprinten,
    'liegestuetze' => _l10n.skillsSenseDescriptionLiegestuetze,
    'kniebeugen' => _l10n.skillsSenseDescriptionKniebeugen,
    'tennisball' => _l10n.skillsSenseDescriptionTennisball,
    'tanzen' => _l10n.skillsSenseDescriptionTanzen,
    '_' => _l10n.skillsSenseDescriptionDefault,
    _ => '',
  };

  String? senseSafetyWarning(String id) => switch (id) {
    'eispack' => _l10n.skillsSenseSafetyWarningEispack,
    'ammoniak' => _l10n.skillsSenseSafetyWarningAmmoniak,
    _ => null,
  };

  String senseFilterLabel(String senseKey) => switch (senseKey) {
    'spüren' => _l10n.skillsSenseFilterLabelSpueren,
    'schmecken' => _l10n.skillsSenseFilterLabelSchmecken,
    'riechen' => _l10n.skillsSenseFilterLabelRiechen,
    'hören' => _l10n.skillsSenseFilterLabelHoeren,
    'sehen' => _l10n.skillsSenseFilterLabelSehen,
    'aktivität' => _l10n.skillsSenseFilterLabelAktivitaet,
    _ => _l10n.skillsSenseFilterLabelDefault,
  };

  String categoryBadge(SkillCategory category) => switch (category) {
    SkillCategory.crisis => _l10n.skillsCategoryBadgeCrisis,
    SkillCategory.stressTolerance => _l10n.skillsCategoryBadgeStressTolerance,
    SkillCategory.emotion => _l10n.skillsCategoryBadgeEmotion,
    SkillCategory.mindfulness => _l10n.skillsCategoryBadgeMindfulness,
  };

  List<String> get distractionWordCategories => [
    _l10n.skillsDistractionWordCategoriesItem0,
    _l10n.skillsDistractionWordCategoriesItem1,
    _l10n.skillsDistractionWordCategoriesItem2,
    _l10n.skillsDistractionWordCategoriesItem3,
    _l10n.skillsDistractionWordCategoriesItem4,
    _l10n.skillsDistractionWordCategoriesItem5,
    _l10n.skillsDistractionWordCategoriesItem6,
  ];

  List<String> get checkFactsSteps => [
    _l10n.skillsCheckFactsStepsItem0,
    _l10n.skillsCheckFactsStepsItem1,
    _l10n.skillsCheckFactsStepsItem2,
    _l10n.skillsCheckFactsStepsItem3,
  ];

  List<String> get positiveEventsSuggestions => [
    _l10n.skillsPositiveEventsSuggestionsItem0,
    _l10n.skillsPositiveEventsSuggestionsItem1,
    _l10n.skillsPositiveEventsSuggestionsItem2,
    _l10n.skillsPositiveEventsSuggestionsItem3,
    _l10n.skillsPositiveEventsSuggestionsItem4,
    _l10n.skillsPositiveEventsSuggestionsItem5,
  ];

  List<String> get pmrBodyParts => [
    _l10n.skillsPmrBodyPartsItem0,
    _l10n.skillsPmrBodyPartsItem1,
    _l10n.skillsPmrBodyPartsItem2,
    _l10n.skillsPmrBodyPartsItem3,
    _l10n.skillsPmrBodyPartsItem4,
    _l10n.skillsPmrBodyPartsItem5,
  ];

  List<String> get radicalAcceptanceStatements => [
    _l10n.skillsRadicalAcceptanceStatementsItem0,
    _l10n.skillsRadicalAcceptanceStatementsItem1,
    _l10n.skillsRadicalAcceptanceStatementsItem2,
    _l10n.skillsRadicalAcceptanceStatementsItem3,
    _l10n.skillsRadicalAcceptanceStatementsItem4,
    _l10n.skillsRadicalAcceptanceStatementsItem5,
  ];

  List<(String, String)> get stopSteps => [
    (_l10n.skillsStopStepsItem0A, _l10n.skillsStopStepsItem0B),
    (_l10n.skillsStopStepsItem1A, _l10n.skillsStopStepsItem1B),
    (_l10n.skillsStopStepsItem2A, _l10n.skillsStopStepsItem2B),
    (_l10n.skillsStopStepsItem3A, _l10n.skillsStopStepsItem3B),
    (_l10n.skillsStopStepsItem4A, _l10n.skillsStopStepsItem4B),
  ];

  List<(String, String)> get groundingItems => [
    (_l10n.skillsGroundingItemsItem0A, _l10n.skillsGroundingItemsItem0B),
    (_l10n.skillsGroundingItemsItem1A, _l10n.skillsGroundingItemsItem1B),
    (_l10n.skillsGroundingItemsItem2A, _l10n.skillsGroundingItemsItem2B),
    (_l10n.skillsGroundingItemsItem3A, _l10n.skillsGroundingItemsItem3B),
    (_l10n.skillsGroundingItemsItem4A, _l10n.skillsGroundingItemsItem4B),
  ];

  List<(String, String)> get improveFacets => [
    (_l10n.skillsImproveFacetsItem0A, _l10n.skillsImproveFacetsItem0B),
    (_l10n.skillsImproveFacetsItem1A, _l10n.skillsImproveFacetsItem1B),
    (_l10n.skillsImproveFacetsItem2A, _l10n.skillsImproveFacetsItem2B),
    (_l10n.skillsImproveFacetsItem3A, _l10n.skillsImproveFacetsItem3B),
    (_l10n.skillsImproveFacetsItem4A, _l10n.skillsImproveFacetsItem4B),
  ];

  List<(String, String)> get halfSmileSituations => [
    (_l10n.skillsHalfSmileSituationsItem0A, _l10n.skillsHalfSmileSituationsItem0B),
    (_l10n.skillsHalfSmileSituationsItem1A, _l10n.skillsHalfSmileSituationsItem1B),
    (_l10n.skillsHalfSmileSituationsItem2A, _l10n.skillsHalfSmileSituationsItem2B),
    (_l10n.skillsHalfSmileSituationsItem3A, _l10n.skillsHalfSmileSituationsItem3B),
  ];

  List<(String, String)> get whatMakesDifferencePairs => [
    (_l10n.skillsWhatMakesDifferencePairsItem0A, _l10n.skillsWhatMakesDifferencePairsItem0B),
    (_l10n.skillsWhatMakesDifferencePairsItem1A, _l10n.skillsWhatMakesDifferencePairsItem1B),
    (_l10n.skillsWhatMakesDifferencePairsItem2A, _l10n.skillsWhatMakesDifferencePairsItem2B),
    (_l10n.skillsWhatMakesDifferencePairsItem3A, _l10n.skillsWhatMakesDifferencePairsItem3B),
    (_l10n.skillsWhatMakesDifferencePairsItem4A, _l10n.skillsWhatMakesDifferencePairsItem4B),
  ];

  List<(String, String)> get problemSolutionSteps => [
    (_l10n.skillsProblemSolutionStepsItem0A, _l10n.skillsProblemSolutionStepsItem0B),
    (_l10n.skillsProblemSolutionStepsItem1A, _l10n.skillsProblemSolutionStepsItem1B),
    (_l10n.skillsProblemSolutionStepsItem2A, _l10n.skillsProblemSolutionStepsItem2B),
    (_l10n.skillsProblemSolutionStepsItem3A, _l10n.skillsProblemSolutionStepsItem3B),
    (_l10n.skillsProblemSolutionStepsItem4A, _l10n.skillsProblemSolutionStepsItem4B),
    (_l10n.skillsProblemSolutionStepsItem5A, _l10n.skillsProblemSolutionStepsItem5B),
  ];

  List<(String, String)> get fourStepsNewWay => [
    (_l10n.skillsFourStepsNewWayItem0A, _l10n.skillsFourStepsNewWayItem0B),
    (_l10n.skillsFourStepsNewWayItem1A, _l10n.skillsFourStepsNewWayItem1B),
    (_l10n.skillsFourStepsNewWayItem2A, _l10n.skillsFourStepsNewWayItem2B),
    (_l10n.skillsFourStepsNewWayItem3A, _l10n.skillsFourStepsNewWayItem3B),
  ];

  List<(String, String)> get bodyscanStations => [
    (_l10n.skillsBodyscanStationsItem0A, _l10n.skillsBodyscanStationsItem0B),
    (_l10n.skillsBodyscanStationsItem1A, _l10n.skillsBodyscanStationsItem1B),
    (_l10n.skillsBodyscanStationsItem2A, _l10n.skillsBodyscanStationsItem2B),
    (_l10n.skillsBodyscanStationsItem3A, _l10n.skillsBodyscanStationsItem3B),
    (_l10n.skillsBodyscanStationsItem4A, _l10n.skillsBodyscanStationsItem4B),
    (_l10n.skillsBodyscanStationsItem5A, _l10n.skillsBodyscanStationsItem5B),
    (_l10n.skillsBodyscanStationsItem6A, _l10n.skillsBodyscanStationsItem6B),
    (_l10n.skillsBodyscanStationsItem7A, _l10n.skillsBodyscanStationsItem7B),
  ];

  List<(String, String, String, String)> get describeFactsComparisons => [
    (_l10n.skillsDescribeFactsComparisonsItem0A, _l10n.skillsDescribeFactsComparisonsItem0B, _l10n.skillsDescribeFactsComparisonsItem0C, _l10n.skillsDescribeFactsComparisonsItem0D),
    (_l10n.skillsDescribeFactsComparisonsItem1A, _l10n.skillsDescribeFactsComparisonsItem1B, _l10n.skillsDescribeFactsComparisonsItem1C, _l10n.skillsDescribeFactsComparisonsItem1D),
    (_l10n.skillsDescribeFactsComparisonsItem2A, _l10n.skillsDescribeFactsComparisonsItem2B, _l10n.skillsDescribeFactsComparisonsItem2C, _l10n.skillsDescribeFactsComparisonsItem2D),
  ];

  Map<String, (String, String, String)> get oppositeEmotions => {
    'angst': (_l10n.skillsOppositeEmotionsAngstA, _l10n.skillsOppositeEmotionsAngstB, _l10n.skillsOppositeEmotionsAngstC),
    'wut': (_l10n.skillsOppositeEmotionsWutA, _l10n.skillsOppositeEmotionsWutB, _l10n.skillsOppositeEmotionsWutC),
    'scham': (_l10n.skillsOppositeEmotionsSchamA, _l10n.skillsOppositeEmotionsSchamB, _l10n.skillsOppositeEmotionsSchamC),
    'trauer': (_l10n.skillsOppositeEmotionsTrauerA, _l10n.skillsOppositeEmotionsTrauerB, _l10n.skillsOppositeEmotionsTrauerC),
  };

}
