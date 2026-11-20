import '../../features/skills/models/skill_models.dart';
import 'skills_localizations.dart';

class SkillsLocalizationsEn extends SkillsLocalizations {
  const SkillsLocalizationsEn();

  @override
  String get chainTitle => 'Skill Chain';

  @override
  String get chainSubtitle =>
      'Your skill chain. Tap a skill to open instructions.';

  @override
  String get chainEmergencySubtitle =>
      'Your skill chain. Tap a skill to open instructions:';

  @override
  String get crisisCategoryTitle => 'High-Stress Skills (> 70%)';

  @override
  String get crisisCategorySubtitle =>
      'Fast physiological & sensory regulation for high tension';

  @override
  String get stressToleranceCategoryTitle => 'Crisis Coping (< 70%)';

  @override
  String get stressToleranceCategorySubtitle =>
      'Distress tolerance, grounding, orientation, and problem solving';

  @override
  String get emotionCategoryTitle => 'Emotion Regulation Skills';

  @override
  String get emotionCategorySubtitle =>
      'Understand, care for, and change emotions';

  @override
  String get mindfulnessCategoryTitle => 'Mindfulness Exercises';

  @override
  String get mindfulnessCategorySubtitle =>
      'Increases presence, concentration, and self-awareness.';

  @override
  String get emptyCategory =>
      'No active skills in this category. Click [+] to add skills.';

  @override
  String get customBadge => 'Custom skill';

  @override
  String get addSkillTooltip => 'Add skill';

  @override
  String get assignToChainTooltip => 'Assign to skill chain';

  @override
  String get assignSheetTitle => 'Assign to Skill Chain';

  @override
  String get assignSelectedPrefix => 'Selected:';

  @override
  String get assignRecommendation =>
      'Recommendation: Use slots 1–3 for distress tolerance (tension > 70%) and slot 4 for emotion regulation.';

  @override
  String get slot1Rec =>
      'Slot 1: Distress tolerance (e.g. sensory emergency stop)';

  @override
  String get slot2Rec => 'Slot 2: Distress tolerance (e.g. calm body / breathing)';

  @override
  String get slot3Rec =>
      'Slot 3: Distress tolerance (e.g. cognitive distraction / pausing)';

  @override
  String get slot4Rec => 'Slot 4: Emotion regulation / mindfulness';

  @override
  String get slotUnassigned => 'Not yet assigned';

  @override
  String slotAssignedSnackbar(String name, int slot) =>
      '“$name” was assigned to slot $slot of the skill chain.';

  @override
  String get addSheetTitle => 'Add Skill';

  @override
  String get fromTemplatesTitle => 'Choose from templates:';

  @override
  String get allTemplatesAdded =>
      'All predefined skills of this category are already active.';

  @override
  String get createCustomButton => 'Create custom skill';

  @override
  String get createCustomTitle => 'Create Custom Skill';

  @override
  String get customNameLabel => 'Skill name';

  @override
  String get customChooseIcon => 'Choose icon:';

  @override
  String get customDescLabel => 'Description / Instructions';

  @override
  String get customCancelAction => 'Cancel';

  @override
  String get customCreateAction => 'Create';

  @override
  String templateAddedSnackbar(String name) => '“$name” added.';

  @override
  String customCreatedSnackbar(String name) =>
      'Custom skill “$name” created.';

  @override
  String customDeletedSnackbar(String name) => '“$name” removed.';

  @override
  String get customDeleteAction => 'Delete skill';

  @override
  String get customInstructionsTitle => 'Your personal instructions:';

  @override
  String get customNoDesc => 'No additional description provided.';

  @override
  String skillName(String id) => switch (id) {
    'sensory_stimuli' => 'Intense Sensory Stimuli',
    'paced_breathing' => 'Breathing Exercise',
    'wallsits' => 'Physical Activity',
    'distraction_math' => 'Distraction',
    'stop_skill' => 'STOP Skill',
    'pmr' => 'Progressive Muscle Relaxation',
    'grounding_54321' => '5-4-3-2-1',
    'improve_moment' => 'Improve the Moment',
    'what_makes_difference' => 'Watch Out: Trap (“What Makes the Difference?”)',
    'pros_cons' => 'Pros & Cons',
    'problem_solution_analysis' => 'Problem & Solution Analysis',
    'opposite_action' => 'Opposite Action',
    'check_facts' => 'Check the Facts',
    'emotion_wave' => 'Emotion Surfing',
    'radical_acceptance' => 'Radical Acceptance',
    'willingness' => 'Willingness',
    'half_smile' => 'Half-Smile',
    'four_steps_new_way' => 'Four Steps to the New Way',
    'positive_events' => 'Building Positive Experiences',
    'wise_mind' => 'Wise Mind',
    'connection_tether' => 'Feeling Connected (Invisible Tether)',
    'just_notice' => 'Noticing Without Words',
    'describe_facts' => 'Describe Instead of Judge',
    'one_mindfully' => 'One Thing at a Time',
    'bodyscan' => 'Body Scan',
    'breath_awareness' => 'Breath Awareness',
    'leaves_on_stream' => 'Leaves on a Stream',
    _ => id,
  };

  @override
  String skillDescription(String id) => switch (id) {
    'sensory_stimuli' =>
      'Sensory stimuli (cold, spicy, scent, tactile, sound) to reduce high tension and dissociation.',
    'paced_breathing' =>
      '3s inhale, 1s pause, 5s exhale, 1s pause. Calms the autonomic nervous system.',
    'wallsits' =>
      'Intense movement (wall sits, jump rope, sprinting in place, push-ups, squats) to rapidly reduce high tension.',
    'distraction_math' =>
      'Randomly selected distraction exercises (math chains, word finding, mini runner game).',
    'stop_skill' =>
      'Follow the steps below.',
    'pmr' =>
      'Targeted tensing of muscle groups (5s) followed by conscious release (15s).',
    'grounding_54321' =>
      'Orientation in the here and now: 5 things you see, 4 hear, 3 feel, 2 smell, 1 taste.',
    'improve_moment' =>
      'Imagery, Meaning, Relaxation, Time-out, Encouragement, One thing at a time, and Prayer/Meditation.',
    'what_makes_difference' =>
      'Compare present (“Today”) and past (“Then”) to spot and weaken old emotional networks.',
    'pros_cons' =>
      'Weigh short- and long-term pros and cons of problem behavior vs. using skills.',
    'problem_solution_analysis' =>
      'Clarify problems, define concrete goals, gather solutions, and pick the most realistic step.',
    'opposite_action' =>
      'Instead of following the dysfunctional impulse (fear, shame, anger, sadness), consciously do the exact opposite.',
    'check_facts' =>
      'Separate the actual situation from automatic interpretations and judgments.',
    'emotion_wave' =>
      'Feel an emotion like a wave in your body without fueling or fighting it until it ebbs.',
    'radical_acceptance' =>
      'Accept reality as it is in the present moment.',
    'willingness' =>
      'Stay awake and open to what is needed, listen to Wise Mind, and avoid forcing your head through a wall (Willing Hands).',
    'half_smile' =>
      'Relax facial muscles and adopt a mild, inner smile.',
    'four_steps_new_way' =>
      'Activate Wise Mind, take stock, think of the new way, and ask Wise Mind for advice.',
    'positive_events' =>
      'Incorporate small, manageable pleasant activities daily to build resilience.',
    'wise_mind' =>
      'Find the center where rational mind and emotional mind meet.',
    'connection_tether' =>
      'Visualize an inner tether to loved ones or supportive people.',
    'just_notice' =>
      'Register sensory input without commentary, words, or judgment.',
    'describe_facts' =>
      'State facts in words instead of interpreting.',
    'one_mindfully' =>
      'Full focus and presence for one action after another.',
    'bodyscan' =>
      'Mindful exploration of the body from the soles of your feet to your head.',
    'breath_awareness' =>
      'Follow the natural breath flow in your body and count breaths from 1 to 20.',
    'leaves_on_stream' =>
      'Place distressing thoughts onto falling autumn leaves and let them float downstream.',
    _ => '',
  };

  @override
  String senseTitle(String id) => switch (id) {
    'eispack' => 'Ice pack',
    'igelball' => 'Spiky massage ball',
    'kaltes_wasser' => 'Cold water over forearms',
    'gummiband' => 'Acupressure ring / rubber band',
    'center_shock' => 'Sour candy / gum',
    'chillibonbon' => 'Chili candy / hot sauce',
    'zitrone' => 'Bite into a fresh lemon',
    'fishermans' => 'Strong mint candy',
    'ammoniak' => 'Ammonia inhalant',
    'japanisches_oel' => 'Japanese mint oil',
    'lavendel' => 'Lavender oil',
    'knackfolie' => 'Bubble wrap',
    'signalton' => 'Sharp chime / tone',
    'meeresrauschen' => 'Nature sounds & white noise',
    'augenbewegung' => 'Rhythmic Eye Movements',
    'optische_muster' => 'Kaleidoscope & contrast patterns',
    'heisser_stuhl' => 'Wall Sits',
    'seilspringen' => 'Jump rope',
    'stelle_sprinten' => 'Sprinting in place',
    'liegestuetze' => 'Push-ups',
    'kniebeugen' => 'Squats',
    'tennisball' => 'Tennis ball against the wall',
    'tanzen' => 'Dance to music',
    _ => id,
  };

  @override
  String senseDescription(String id) => switch (id) {
    'eispack' =>
      'Apply a cold pack or immerse face in cold water.',
    'igelball' =>
      'Squeeze a spiky ball with both hands as firmly as tolerable, or roll it under the soles of your feet.',
    'kaltes_wasser' =>
      'Turn the tap to ice cold and hold both forearms and wrists under running water for 30 to 60 seconds.',
    'gummiband' =>
      'Roll an acupressure ring firmly over your fingers or snap a rubber band on your wrist.',
    'center_shock' =>
      'Chew sour gum or sour candy.',
    'chillibonbon' =>
      'Place a drop of hot sauce or chili candy on your tongue.',
    'zitrone' =>
      'Bite into a freshly sliced lemon.',
    'fishermans' =>
      'Slowly dissolve a eucalyptus candy and feel the cooling sensation when inhaling.',
    'ammoniak' =>
      'Snap an inhalant ampoule and sniff cautiously. Do not apply directly to mucous membranes.',
    'japanisches_oel' =>
      'Rub a drop of mint oil onto your palms and breathe in deeply with hands in front of your face.',
    'lavendel' =>
      'Inhale strong, herbaceous lavender oil.',
    'knackfolie' =>
      'Pop bubble wrap with thumb and index finger.',
    'signalton' =>
      'Listen to a bell, singing bowl, or clear chime and follow the fading vibration to complete silence.',
    'meeresrauschen' =>
      'Play ocean waves, thunderstorm, or white noise through headphones to block out external sensory overload.',
    'augenbewegung' =>
      'Without moving your head, move your eyes rhythmically from left to right or from one corner of the ceiling to the opposite one.',
    'optische_muster' =>
      'Look at complex geometric mandalas or kaleidoscope patterns and trace the geometric symmetries.',
    'heisser_stuhl' =>
      'Back flat against the wall, knees bent at 90 degrees and hold. Intense muscle sensation in thighs releases high tension.',
    'seilspringen' =>
      'Jump rope briskly for 1–2 minutes (or bounce on the balls of your feet without a rope) to discharge excess stress energy.',
    'stelle_sprinten' =>
      'Sprint in place as fast as you can for 30 seconds, lifting your knees high. Engages large muscle groups.',
    'liegestuetze' =>
      'Classic push-ups, or on your knees / against a wall. Feel your strength and bodily tension.',
    'kniebeugen' =>
      'Perform brisk or held squats. Strengthens leg muscles and brings your attention back into your body.',
    'tennisball' =>
      'Lean your back against the wall, feet at a right angle, place a tennis ball behind your back, and roll it up and down.',
    'tanzen' =>
      'Dance energetically to rhythmic music (e.g. flamenco or your favorite upbeat song).',
    _ => '',
  };

  @override
  String? senseSafetyWarning(String id) => switch (id) {
    'eispack' =>
      'Important: Never apply a cold pack directly to bare skin without a cloth (or only with great care) to prevent frostbite!',
    'ammoniak' =>
      'Use only while seated or standing with a secure footing. Do not apply directly to mucous membranes.',
    _ => null,
  };

  @override
  String senseFilterLabel(String senseKey) => switch (senseKey) {
    'spüren' => 'Touch',
    'schmecken' => 'Taste',
    'riechen' => 'Smell',
    'hören' => 'Hearing',
    'sehen' => 'Vision',
    'aktivität' => 'Movement',
    _ => 'All Senses',
  };

  @override
  String get timerStartLabel => 'Start timer';

  @override
  String get addCustomSubSkillButton => 'Add custom option';

  @override
  String get customSubSkillTitleLabel => 'Title';

  @override
  String get customSubSkillDescLabel => 'Short description';

  @override
  String get customSubSkillCategoryLabel => 'Sense / Area';

  @override
  String get customSubSkillTimerLabel => 'Timer in seconds (optional)';

  @override
  String categoryBadge(SkillCategory category) => switch (category) {
    SkillCategory.crisis => 'High Stress (> 70%)',
    SkillCategory.stressTolerance => 'Crisis Coping (< 70%)',
    SkillCategory.emotion => 'Emotion Regulation',
    SkillCategory.mindfulness => 'Mindfulness Exercise',
  };

  @override
  String get pacedBreathingRhythm =>
      'Breathing rhythm: 3s Inhale - 1s Hold - 5s Exhale - 1s Pause';

  @override
  String get pacedInhale => 'Inhale...\n(3 sec.)';

  @override
  String get pacedHold => 'Hold...\n(1 sec.)';

  @override
  String get pacedExhale => 'Exhale...\n(5 sec.)';

  @override
  String get pacedPause => 'Pause...\n(1 sec.)';

  @override
  String get pacedReady => 'Ready to\nBreathe';

  @override
  String get pacedStart => 'Start breathing rhythm';

  @override
  String get pacedStop => 'Pause breathing cycle';

  @override
  String get pacedVagusNote =>
      'Prolonged exhalation lowers pulse and blood pressure.';

  @override
  String get wallsitsInstructionsTitle => 'Instructions:';

  @override
  String get wallsitsInstructions =>
      '1. Stand with your back flat against an open wall.\n'
      '2. Slide down until your thighs are parallel to the floor (knees at 90°).\n'
      '3. Let your arms hang loose (do not rest hands on thighs!).\n'
      '4. Hold this posture and focus all attention on the burning sensation in your quadriceps.';

  @override
  String wallsitsRemaining(int sec) => '$sec seconds';

  @override
  String get wallsitsGoal => 'Goal: 60 seconds';

  @override
  String get wallsitsStart => 'Start timer (60s)';

  @override
  String get wallsitsStop => 'Stop timer';

  @override
  String get mathNote =>
      'Math problems engage working memory and distract from emotional catastrophic thoughts.';

  @override
  String get distractionMathModeTitle => 'Math Chain';

  @override
  String distractionMathRule(int sub) => 'Rule: − $sub, then × 2 (continue endlessly in your head)';

  @override
  String get distractionWordsModeTitle => 'Word Finding';

  @override
  String distractionWordsPrompt(String letter, String category) =>
      'Find as many words as possible in your head starting with “$letter” in: $category';

  @override
  String get distractionWordLetters => 'ABCDEFGHIJKLMNOPQRSTUVWZ';

  @override
  List<String> get distractionWordCategories => const [
    'Female first names',
    'Animals',
    'Cities & Countries',
    'Foods & Fruits',
    'Professions',
    'Plants & Trees',
    'Household items',
  ];

  @override
  String get distractionGameModeTitle => 'Mini Runner Game';

  @override
  String get distractionGameHint => 'Tap the play area to jump!';

  @override
  String get distractionGameStart => 'Start game';

  @override
  String distractionGameScore(int score) => 'Score: $score';

  @override
  String distractionGameBest(int best) => 'All-time best: $best';

  @override
  String distractionGameOver(int score) => 'Game over! Score: $score. Tap to restart';

  @override
  List<(String, String)> get stopSteps => const [
    (
      'S = Stop',
      'Say “STOP!” out loud or silently. Take a mental step back and do not act impulsively.',
    ),
    (
      'T = Test your tension',
      'How high is your inner tension (0–100%)? Above 70%: use fast-acting high-stress skills first (intense sensory stimuli, breathing, movement). Below 70%: continue.',
    ),
    (
      'O = Open to Wise Mind',
      'Place your hand where you feel Wise Mind. Relax open hands and jaw, smile gently. Breathe in slowly 10× (“Wise”) and out (“Mind”).',
    ),
    (
      'P = Probe your networks',
      'What are you feeling? Which emotional networks are active (e.g. trauma, abandonment, or humiliation network)? If an old network is active: use “What Makes the Difference?” / Reality Check. Otherwise name feelings & needs equally (“Yes, this is how it is right now.”).',
    ),
    (
      'Ask Wise Mind',
      '“What do I need right now? What is a wise, mindful step in this moment?”',
    ),
  ];

  @override
  String get pmrTenseTitle => 'Tense!';

  @override
  String get pmrReleaseTitle => 'Relax...';

  @override
  String get pmrReadyTitle => 'Get ready for PMR';

  @override
  String pmrTenseDetail(int sec) =>
      'Clench both hands into tight fists and pull shoulders up to your ears. Hold the tension for $sec more seconds!';

  @override
  String pmrReleaseDetail(int sec) =>
      'Instantly release all tension. Feel the tingling, warmth, and heaviness in your hands and shoulders. Notice for $sec more seconds.';

  @override
  String get pmrReadyDetail =>
      '5 seconds of maximum tension, followed by 15 seconds of relaxation.';

  @override
  String get pmrStartButton => 'Start exercise';

  @override
  String get groundingPrompt =>
      'Tap each step as soon as you have consciously noticed it in the room:';

  @override
  List<(String, String)> get groundingItems => const [
    ('5 things you see', '5 visible objects.'),
    ('4 things you hear', 'Cars, birds, music, voices, wind.'),
    ('3 things you feel', 'Clothes, chair, floor, breeze.'),
    ('2 things you smell', 'Hand cream, coffee, perfume, fresh air.'),
    ('1 thing you taste', 'Gum, water, or saliva.'),
  ];

  @override
  List<(String, String)> get improveFacets => const [
    (
      'Imagery',
      'Imagine pleasant experiences, take an inner journey to a safe place, or look at travel guides or souvenir photos.',
    ),
    (
      'Meaning',
      'Look for deeper meaning even in unpleasant situations. Every frightening moment you master makes you stronger; focus on positive aspects.',
    ),
    (
      'Relaxation',
      'Adopt a relaxed, upright posture, turn your palms upward, relax your facial muscles, smile slightly, and notice your breathing (even while walking).',
    ),
    (
      'Time-out',
      'Interrupt a demanding day for a limited time: set a 10-minute timer, make a cup of tea, and put on gentle music.',
    ),
    (
      'Encouragement',
      'Speak encouragingly to yourself: “I can do this! I have overcome similar or worse situations, it will not last forever, I will do my best.”',
    ),
    (
      'One thing at a time',
      'Focus all of your attention on this single present moment and perceive it with all your senses.',
    ),
    (
      'Prayer / Meditation',
      'Open your heart to a higher power, greater wisdom, or God, ask for strength, and trust.',
    ),
  ];

  @override
  String get oppositePrompt => 'Which emotion are you feeling right now?';

  @override
  Map<String, (String, String, String)> get oppositeEmotions => const {
    'angst': (
      'Fear / Panic',
      'Action impulse: Avoidance, flight, withdrawal.',
      'Opposite action:\n• Stay in the situation until fear decreases.\n• Head up, shoulders back, open body posture.',
    ),
    'wut': (
      'Anger / Rage',
      'Action impulse: Attack, yell, blame, slam doors.',
      'Opposite action:\n• Calmly step away to take space.\n• Consciously lower your voice and speak quietly.\n• Open your hands, relax your body.',
    ),
    'scham': (
      'Shame / Guilt',
      'Action impulse: Hide, avoid eye contact, make yourself invisible.',
      'Opposite action:\n• Look up and hold eye contact.\n• If unjustified shame: Do what you feel ashamed of.',
    ),
    'trauer': (
      'Sadness / Depression',
      'Action impulse: Stay in bed, darkness, isolation.',
      'Opposite action:\n• Open the curtains, turn on lights.\n• Meet with someone or go for a walk outside.',
    ),
  };

  @override
  List<String> get checkFactsSteps => const [
    '1. What is the triggering event? (Only what a camera could record, without interpretations)',
    '2. What automatic thoughts and judgments do I add? (“They hate me”, “I always fail”)',
    '3. Does the intensity of my emotion fit the objective facts?',
    '4. What is the worst realistic outcome, and how can I handle it?',
  ];

  @override
  String get emotionWaveNote =>
      'Emotions only last at this intensity for about 60 to 90 seconds if allowed to roll through the body like a wave without being fueled by new thoughts.';

  @override
  String emotionWaveRemaining(int sec) => '$sec seconds';

  @override
  String get emotionWave90s => '90 seconds';

  @override
  String get emotionWaveStart => 'Ride the wave';

  @override
  String get emotionWaveStop => 'Stop surfing';

  @override
  String get radicalAcceptanceFormulaTitle => 'Core stance:';

  @override
  String get radicalAcceptanceFormula => '“And this is how it is right now.”';

  @override
  String get radicalAcceptanceDetail =>
      'Radical acceptance means adopting a thoroughly accepting stance toward unchangeable realities, including your own emotions, thoughts, and wishes.\n\n'
      'It does not mean approving of the situation or giving up, but ending pointless fights against immutable facts so you regain agency.';

  @override
  String get willingHandsTitle => '1. Willingness (Willing Hands)';

  @override
  String get willingHandsDetail =>
      'An accepting turn toward life: stay awake and open, do what is necessary and possible right now, and listen to Wise Mind instead of “forcing your head through a wall”.\nBody anchor: Rest forearms loosely, turn both palms upward, and let your shoulders drop.';

  @override
  String get halfSmileTitle => '2. Half-Smile';

  @override
  String get halfSmileDetail =>
      'Relax your forehead, chin, neck, and shoulders (briefly tense them and then let them go). Lift the corners of your mouth slightly to form a gentle smile that is barely visible from the outside but clearly felt on the inside.';

  @override
  List<(String, String)> get halfSmileSituations => const [
    (
      'Waking up in the morning',
      'Place a reminder symbol (e.g. the word “Smile”) on the wall or ceiling. Before getting up, breathe in and out gently 3× while holding a slight smile.',
    ),
    (
      'In free moments',
      'Wherever you are sitting or standing: look at something calming (a leaf, a painting), breathe quietly 3×, and smile gently.',
    ),
    (
      'When irritable',
      'When you notice irritability: breathe calmly in and out and hold the gentle smile for 3 breaths.',
    ),
    (
      'During mindfulness exercises',
      'Try to maintain a slight smile during all mindfulness exercises.',
    ),
  ];

  @override
  String get whatMakesDifferenceIntro =>
      'Consciously check what is different today compared to back then ("Is an old emotional network active?"). What differences exist in these areas?';

  @override
  String get whatMakesDifferenceTodayHeader => 'Area';

  @override
  String get whatMakesDifferenceThenHeader => 'Difference Question (Today vs. Then)';

  @override
  List<(String, String)> get whatMakesDifferencePairs => const [
    (
      'Agency & Reactions',
      'Are there differences in your agency and possibilities for reacting today (e.g. setting boundaries, leaving, saying no)?',
    ),
    (
      'Environment',
      'Are there differences in your current physical environment compared to then (place, safety, ways to retreat)?',
    ),
    (
      'Social Conditions',
      'Are there differences in the social conditions and the people around you today?',
    ),
    (
      'Mental Resources',
      'Are there differences in your mental resources, knowledge, experience, and skills today?',
    ),
    (
      'Available Help',
      'Are there differences in the help and support available to you today (e.g. trusted people, therapy, crisis contacts)?',
    ),
  ];

  @override
  String get prosConsProblemHeader => 'Problem Behavior';

  @override
  String get prosConsSkillsHeader => 'Using Skills';

  @override
  String get prosConsProsLabel => 'Pros';

  @override
  String get prosConsConsLabel => 'Cons';

  @override
  String get prosConsShortTermLabel => 'Short-term';

  @override
  String get prosConsLongTermLabel => 'Long-term';

  @override
  String get prosConsEmptyHint => 'Add your own points …';

  @override
  List<(String, String)> get problemSolutionSteps => const [
    (
      'Step 1: Describe the problem concretely',
      'Describe the problem as accurately and objectively as possible instead of global judgments.',
    ),
    (
      'Step 2: Formulate a concrete goal',
      'What would things look like if the problem were solved? Define a concrete, observable goal.',
    ),
    (
      'Step 3: Prioritize',
      'Decide which problem to tackle first: existential priorities first, or an easier problem for quick relief and confidence.',
    ),
    (
      'Step 4: Brainstorm solutions',
      'Gather many possible solutions and add realistic options.',
    ),
    (
      'Step 5: Choose the best solution',
      'Pick the most realistic solution that is within your control, feasible soon, and likely to move you toward your goal.',
    ),
    (
      'Step 6: Plan the next steps',
      'Use “Old Way & New Way”: anticipate inner/outer obstacles and note who or what can support you.',
    ),
  ];

  @override
  List<(String, String)> get fourStepsNewWay => const [
    (
      'Step 1: Wise Mind',
      'Place your hand where you feel Wise Mind best. Relax open hands and jaw muscles, smile gently. Breathe in slowly 10× (“Wise”) and out (“Mind”).',
    ),
    (
      'Step 2: Brief stocktaking',
      'Observe and describe without judging: How am I doing right now? What feelings and thoughts are present?',
    ),
    (
      'Step 3: Think of the new way',
      'Where do I want to go long-term? What are my goals? What does a meaningful life look like? Open yourself to advice from Wise Mind.',
    ),
    (
      'Step 4: Ask Wise Mind for advice',
      '“What do I need right now? How can I act wisely to take a step on the new path?”',
    ),
  ];

  @override
  String get oldWayTitle => 'Old Way';

  @override
  String get oldWayDetail =>
      'Self-harm, substances, isolation, blame.';

  @override
  String get newWayTitle => 'New Way';

  @override
  String get newWayDetail =>
      'Use skills, self-respect, long-term life goals.';

  @override
  String get positiveEventsTitle =>
      'Ideas for small pleasant moments:';

  @override
  List<String> get positiveEventsSuggestions => const [
    'Make a hot cup of tea or cocoa and drink it slowly.',
    'Feel fresh air on your face during a walk.',
    'Listen to three favorite songs on headphones.',
    'Apply nice-smelling hand cream and massage your hands.',
    'Enjoy a warm bath or a hot shower.',
    'Watch a comfort show.',
  ];

  @override
  String get wiseMindNote =>
      'Wise Mind is the inner center: The integration of Rational Mind (logic, facts) and Emotion Mind (feelings, urges).';

  @override
  String get wiseMindImpulseTitle => 'Centering impulse:';

  @override
  String get wiseMindImpulse =>
      '“Breathe deeply into your abdomen. In the pause after exhaling, ask yourself: What does my Wise Mind advise me?”';

  @override
  String get wiseMindButton => '60s Stillness & Reflection';

  @override
  String wiseMindSeconds(int sec) => '$sec s';

  @override
  String get connectionTetherTitle =>
      'The Invisible Tether (Relationship Anchor):';

  @override
  String get connectionTetherDetail =>
      '1. Close your eyes for a moment.\n'
      '2. Think of someone (or a pet) who cares about you: A friend, pet, partner, or family member.\n'
      '3. Imagine a fine, glowing cord leading from your heart directly to this person.\n'
      '4. Notice: This connection does not break just because you are physically apart. You are not alone.';

  @override
  String get justNoticeNote =>
      'Register pure sensory input without attaching judgments. No descriptions, no judgments.';

  @override
  String get justNotice2Min => '2 minutes of presence';

  @override
  String justNoticeSeconds(int sec) => '$sec seconds';

  @override
  String get justNoticeStart => 'Start';

  @override
  String get justNoticeStop => 'Stop';

  @override
  List<(String, String, String, String)> get describeFactsComparisons => const [
    (
      'Judgment (harmful)',
      '“The food is disgusting.”',
      'Fact (descriptive)',
      '“The food tastes too salty to me.”',
    ),
    (
      'Judgment (harmful)',
      '“I failed.”',
      'Fact (descriptive)',
      '“I did not finish this task today.”',
    ),
    (
      'Judgment (harmful)',
      '“He hates me.”',
      'Fact (descriptive)',
      '“He frowned today.”',
    ),
  ];

  @override
  String get oneMindfullyNote =>
      'Do something with undivided attention. If your mind wanders: notice it gently and return to the present moment.';

  @override
  String get oneMindfully3Min => '3 Minutes Focus';

  @override
  String oneMindfullySeconds(int sec) => '$sec seconds';

  @override
  String get oneMindfullyStart => 'Start 3-minute focus';

  @override
  String get oneMindfullyStop => 'End focus';

  @override
  List<(String, String)> get bodyscanStations => const [
    (
      '1. Soles & toes',
      'Feel the contact of your soles with the floor. Notice pressure, warmth, or coolness.',
    ),
    (
      '2. Lower legs & calves',
      'Feel the weight of your legs, the contact with the surface, and the muscles of your calves.',
    ),
    (
      '3. Thighs & pelvis',
      'Let your thighs become heavy. Release any tension in the pelvic area.',
    ),
    (
      '4. Abdomen & back',
      'Notice the gentle rising and falling of your belly and the contact points along your back.',
    ),
    (
      '5. Chest & heart space',
      'Expand your chest, making room for each breath.',
    ),
    (
      '6. Hands & fingers',
      'Feel your palms and fingertips. Notice warmth, tingling, or stillness.',
    ),
    (
      '7. Arms & shoulders',
      'Let forearms and upper arms rest heavily, consciously dropping your shoulders.',
    ),
    (
      '8. Neck, jaw & face',
      'Unclench your jaw. Rest your tongue gently against your palate. Smooth your forehead.',
    ),
  ];

  @override
  String get bodyscanBack => 'Back';

  @override
  String get bodyscanNext => 'Next area';

  @override
  String get breathAwarenessNote =>
      'Observe your breath. Count after each exhalation: 1, 2, ... up to 20. If distracted, start again at 1.';

  @override
  String get leavesOnStreamNote =>
      'Imagine a gently flowing woodland stream. Whenever a thought appears, place it on a falling leaf and watch it float downstream.';

  @override
  String get leavesOnStreamHint => 'Enter a distressing thought...';

  @override
  List<String> get pmrBodyParts => const [
    '1. Hands & forearms (clench fists tightly)',
    '2. Upper arms & biceps (bend and tense)',
    '3. Face & jaw (clench jaw, wrinkle forehead)',
    '4. Neck & shoulders (shrug shoulders toward ears)',
    '5. Abdomen (tense abdominal wall firmly)',
    '6. Thighs & buttocks (tense firmly)',
    '7. Calves & feet (curl toes or pull toes upwards)',
  ];

  @override
  List<String> get radicalAcceptanceStatements => const [
    '"... and it may be that this cannot be changed."',
    '"It is what it is."',
    '"I cannot undo what has happened."',
    '"Reality is exactly like this in this moment."',
    '"I am not fighting against reality right now."',
    '"Pain is a part of life, suffering comes from resistance."',
  ];

  @override
  String get oppositeActionTitle => 'Opposite action';

  @override
  String get actionUrgeTitle => 'Action urge';

  @override
  String get backToEmotions => 'Back to overview';

  @override
  String get breathTapCircleHint => 'Tap circle to count breaths';

  @override
  String get editCustomTitle => 'Edit skill';

  @override
  String get customSaveAction => 'Save';

  @override
  String customEditedSnackbar(String name) => 'Skill "$name" saved.';

  @override
  String mathStartBoxTitle(int val) => 'Start number: $val';

  @override
  String get mathStartBoxInstruction => 'Keep this starting number in mind.';

  @override
  String get mathStep1BoxTitle => '– 3';

  @override
  String get mathStep1BoxInstruction => 'Subtract 3';

  @override
  String get mathStep2BoxTitle => '× 2';

  @override
  String get mathStep2BoxInstruction => 'Multiply by 2';

  @override
  String get mathCycleRepeatInstruction =>
      'Repeat the cycle mentally: – 3, then × 2, then – 3, then × 2 ...';

  @override
  String get mathNewStartNumberButton => 'New start number';

  @override
  String get leavesEmptyPrompt =>
      'Type a thought above\nto place it on a leaf in the stream.';

  @override
  String get pmrNextGroup => 'Next group';

  @override
  String get pmrBodyPartsTitle => 'Muscle groups in order:';

  @override
  String get radicalAcceptanceStatementsTitle =>
      'Example statements for radical acceptance:';

  @override
  String sensoryShowAll(int count) => 'Show all ($count)';

  @override
  String get sensoryShowFavoritesOnly => 'Show favorites only';

  @override
  String get sensoryNoFavorites =>
      'No favorite sensory stimuli in this category yet.';
}
