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
  String get crisisCategoryTitle => 'Crisis Survival Skills';

  @override
  String get crisisCategorySubtitle =>
      'Distress tolerance & emergency stop for high tension (> 70%)';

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
    'wallsits' => 'Wall Sits',
    'distraction_math' => 'Distraction',
    'stop_skill' => 'STOP Skill',
    'pmr' => 'Progressive Muscle Relaxation',
    'grounding_54321' => '5-4-3-2-1',
    'improve_moment' => 'Improve the Moment',
    'opposite_action' => 'Opposite Action',
    'check_facts' => 'Check the Facts',
    'emotion_wave' => 'Emotion Surfing',
    'radical_acceptance' => 'Radical Acceptance',
    'willingness_smile' => 'Willing Hands & Half-Smile',
    'turn_the_mind' => 'Choosing the New Path',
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
      'Back flat against the wall, knees at 90 degrees. Intense muscle sensation in thighs holds your attention.',
    'distraction_math' =>
      'Calculation chains that engage working memory and interrupt spiraling thoughts.',
    'stop_skill' =>
      'S = Stop, T = Take a step back, O = Observe, P = Proceed mindfully. Prevents impulsive crisis actions.',
    'pmr' =>
      'Targeted tensing of muscle groups (5s) followed by conscious release (15s).',
    'grounding_54321' =>
      'Orientation in the here and now: 5 things you see, 4 hear, 3 feel, 2 smell, 1 taste.',
    'improve_moment' =>
      'Imagery, Meaning, Relaxation, One thing in the moment, Vacation, and Encouragement.',
    'opposite_action' =>
      'Instead of following the dysfunctional impulse (fear, shame, anger, sadness), consciously do the exact opposite.',
    'check_facts' =>
      'Separate the actual situation from automatic interpretations and judgments.',
    'emotion_wave' =>
      'Feel an emotion like a wave in your body without fueling or fighting it until it ebbs.',
    'radical_acceptance' =>
      'Accept reality as it is in the present moment.',
    'willingness_smile' =>
      'Open hands facing upward and a half-smile.',
    'turn_the_mind' =>
      'Consciously make the decision: away from old habits, toward functional behavior.',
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
    'suchbild' => 'Hidden object puzzle',
    'optische_muster' => 'Kaleidoscope & contrast patterns',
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
    'suchbild' =>
      'Focus on a hidden-object picture or 3D stereogram.',
    'optische_muster' =>
      'Look at complex geometric mandalas or kaleidoscope patterns and trace the geometric symmetries.',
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
    _ => 'All Senses',
  };

  @override
  String get timerStartLabel => 'Start timer';

  @override
  String get timerStopLabel => 'Stop timer';

  @override
  String categoryBadge(SkillCategory category) => switch (category) {
    SkillCategory.crisis => 'Crisis Survival (Tension > 70%)',
    SkillCategory.emotion => 'Emotion Regulation',
    SkillCategory.mindfulness => 'Mindfulness Exercise',
  };

  @override
  String get pacedBreathingRhythm =>
      'Breathing rhythm: 3s Inhale – 1s Hold – 5s Exhale – 1s Pause';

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
  String mathStepTitle(int step) => 'Step $step';

  @override
  String mathStart(int val) => 'Start at $val';

  @override
  String mathSubtract3(int val) => 'Subtract 3! ( = $val)';

  @override
  String mathMultiply2(int val) => 'Double the number! ( = $val)';

  @override
  String mathCurrent(int val) => 'Current value: $val';

  @override
  String get mathNextStep => 'Next calculation step';

  @override
  List<(String, String)> get stopSteps => const [
    (
      'S = Stop!',
      'Pause. Put your hands in your pockets. Do not react to the impulse.',
    ),
    (
      'T = Take a step back',
      'Take a mental step back. Take a deep breath. Leave the room briefly or sit down.',
    ),
    (
      'O = Observe',
      'Observe objectively: What is happening inside me (thoughts, feelings, bodily signals) and around me? What are the facts, and what is my interpretation?',
    ),
    (
      'P = Proceed mindfully',
      'Ask yourself: What is effective right now in this moment? What action could make the situation better?',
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
    ('I = Imagery', 'Visualize your safe place where you feel completely secure and grounded.'),
    ('M = Meaning', 'Find meaning in withstanding this crisis: Every crisis endured strengthens self-efficacy.'),
    ('P = Prayer', 'Connect with your inner wisdom or ask for serenity in this moment.'),
    ('R = Relaxation', 'Warm foot bath, drop shoulders away from ears, drink a warm cup of herbal tea.'),
    ('O = One thing', 'Do only one single action in the present moment.'),
    ('V = Vacation', 'Pull the blanket over your head for 10 minutes, turn off your phone, rest without judgment.'),
    ('E = Encouragement', '“I can endure this. This minute will pass. I have survived worse.”'),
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
  String get radicalAcceptanceFormulaTitle => 'Idea:';

  @override
  String get radicalAcceptanceFormula => 'Suffering = Pain × Non-Acceptance';

  @override
  String get radicalAcceptanceDetail =>
      'Pain is part of life. Suffering arises when we refuse to accept what cannot be changed.\n\n'
      'Radical acceptance does not mean you approve of the situation or give up. It means ending the pointless fight against facts so you can become capable of action.';

  @override
  String get willingHandsTitle => '1. Open hands';

  @override
  String get willingHandsDetail =>
      'Rest your hands on your thighs, open palms facing upward, and relax your fingers.';

  @override
  String get halfSmileTitle => '2. Slight smile';

  @override
  String get halfSmileDetail =>
      'Relax forehead, temples, and tongue. Lift the corners of your mouth by half a millimeter.';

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
  String get chooseNewWayButton => 'I choose the new path';

  @override
  String get choseNewWaySnackbar =>
      'Decision made: You are choosing the new path!';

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
  String get breathCountButton => 'Counted a breath';

  @override
  String get leavesOnStreamNote =>
      'Imagine a gently flowing woodland stream. Whenever a thought appears, place it on a falling leaf and watch it float downstream.';

  @override
  String get leavesOnStreamHint => 'Enter a distressing thought...';

  @override
  String get leavesOnStreamTitle => 'Leaves on the stream:';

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
    '"Pain is a part of life – suffering comes from resistance."',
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
  String get hidePredefinedSkillsLabel => 'Hide pre-defined';

  @override
  String get showPredefinedSkillsLabel => 'Show pre-defined';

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
}
