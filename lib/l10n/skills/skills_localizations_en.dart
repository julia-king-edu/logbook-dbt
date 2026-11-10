import '../../features/skills/models/skill_models.dart';
import 'skills_localizations.dart';

class SkillsLocalizationsEn extends SkillsLocalizations {
  const SkillsLocalizationsEn();

  @override
  String get chainTitle => 'Skill Chain';

  @override
  String get chainSubtitle =>
      'Your 4 crisis emergency stages. Tap a skill to launch the interactive guide directly:';

  @override
  String get chainEmergencySubtitle =>
      'Your 4 emergency stages of the skill chain. Tap a stage to start the interactive exercise:';

  @override
  String get crisisCategoryTitle => 'Crisis Survival Skills';

  @override
  String get crisisCategorySubtitle =>
      'Distress tolerance & emergency stop for high tension (> 70%)';

  @override
  String get emotionCategoryTitle => 'Emotion Regulation Skills';

  @override
  String get emotionCategorySubtitle =>
      'Understand, modulate, and change emotions';

  @override
  String get mindfulnessCategoryTitle => 'Mindfulness Exercises';

  @override
  String get mindfulnessCategorySubtitle =>
      'Presence in the here and now, non-judgmental and effective';

  @override
  String get emptyCategory =>
      'No active skills in this category. Click [+] to add skills.';

  @override
  String get customBadge => 'Custom';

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
      'Recommendation according to Bohus: Use slots 1–3 for distress tolerance (tension > 70%) and slot 4 for emotion regulation.';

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
  String get createCustomButton => '+ Create custom skill';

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
    'paced_breathing' => 'Paced Breathing',
    'wallsits' => 'Wall Sits',
    'distraction_math' => 'Distraction & Brain Flick-Flacks',
    'stop_skill' => 'STOP Skill',
    'pmr' => 'Progressive Muscle Relaxation',
    'grounding_54321' => '5-4-3-2-1 Sensory Grounding',
    'improve_moment' => 'IMPROVE the Moment',
    'opposite_action' => 'Opposite Action',
    'check_facts' => 'Check the Facts',
    'emotion_wave' => 'Emotion Surfing',
    'radical_acceptance' => 'Radical Acceptance',
    'willingness_smile' => 'Willing Hands & Half-Smile',
    'turn_the_mind' => 'Turning the Mind',
    'positive_events' => 'Accumulating Positive Emotions',
    'wise_mind' => 'Wise Mind',
    'connection_tether' => 'Sense of Connection (Invisible Tether)',
    'just_notice' => 'Just Notice (Without Words)',
    'describe_facts' => 'Describe Without Judging',
    'one_mindfully' => 'One-Mindfully',
    'bodyscan' => 'Body Scan',
    'breath_awareness' => 'Breath Awareness',
    'leaves_on_stream' => 'Leaves on a Stream',
    _ => id,
  };

  @override
  String skillDescription(String id) => switch (id) {
    'sensory_stimuli' =>
      'Sense-organ stimuli (cold, spicy, scent, tactile, acoustic) for rapid de-escalation of high tension and dissociation.',
    'paced_breathing' =>
      '3s inhale, 1s pause, 5s exhale, 1s pause. Prolonged exhalation activates the parasympathetic nervous system.',
    'wallsits' =>
      'Back flat against the wall, knees at 90 degrees. Intense muscle burn in thighs draws attention away from thoughts.',
    'distraction_math' =>
      'Cognitive calculation chains that demand working memory and block spiraling catastrophic thoughts.',
    'stop_skill' =>
      'S = Stop, T = Take a step back, O = Observe, P = Proceed mindfully. Prevents impulsive crisis behaviors.',
    'pmr' =>
      'Targeted muscle tension (5s) followed by deep, noticeable release (15s).',
    'grounding_54321' =>
      'Orient in the here and now: 5 things you see, 4 feel, 3 hear, 2 smell, 1 taste.',
    'improve_moment' =>
      'Imagery, Meaning, Prayer, Relaxation, One thing in the moment, Vacation, and Encouragement.',
    'opposite_action' =>
      'Actively counter the dysfunctional behavioral impulse of the emotion (fear, shame, anger, sadness).',
    'check_facts' =>
      'Separate the factual situation from automatic interpretations, assumptions, and disaster scenarios.',
    'emotion_wave' =>
      'Feel an emotion like an ocean wave in your body without fueling or fighting it until it ebbs after 90s.',
    'radical_acceptance' =>
      'Accept reality as it is in the present moment: Suffering = Pain times Non-Acceptance.',
    'willingness_smile' =>
      'Body posture anchor: Willing Hands and a half-smile soothe the brain’s alarm system.',
    'turn_the_mind' =>
      'At the fork in the road, choose deliberately: away from automatic habits, towards dignity and values.',
    'positive_events' =>
      'Build daily, achievable pleasant activities to strengthen your emotional cushion.',
    'wise_mind' =>
      'Find the center where the rational mind and emotional mind meet in harmony.',
    'connection_tether' =>
      'Visualize an inner golden tether connecting your heart to supportive, caring people as an anchor.',
    'just_notice' =>
      'Register sensory input without internal commentary, without words, and without evaluation.',
    'describe_facts' =>
      'State pure facts in words (“My heart is beating fast”) instead of condemning judgments.',
    'one_mindfully' =>
      'Full presence and single-minded focus on exactly one activity at a time.',
    'bodyscan' =>
      'Mindfully travel through your body from the soles of your feet to your head, noticing and releasing tension.',
    'breath_awareness' =>
      'Observe your natural breath and count breath cycles from 1 to 10.',
    'leaves_on_stream' =>
      'Place distressing thoughts onto falling autumn leaves and watch them gently float downstream.',
    _ => '',
  };

  @override
  String senseTitle(String id) => switch (id) {
    'eispack' => 'Ice Pack / Cold Water Face Immersion',
    'igelball' => 'Spiky Massage Ball',
    'kaltes_wasser' => 'Cold Water on Forearms',
    'gummiband' => 'Acupressure Ring / Rubber Band',
    'center_shock' => 'Super Sour Candy',
    'chillibonbon' => 'Chili Candy / Hot Sauce',
    'zitrone' => 'Bite a Fresh Lemon',
    'fishermans' => 'Extra Strong Mint Candy',
    'ammoniak' => 'Ammonia Inhalant Ampoule',
    'japanisches_oel' => 'Japanese Mint Oil',
    'lavendel' => 'Pure Lavender Essential Oil',
    'knackfolie' => 'Bubble Wrap Popping',
    'signalton' => 'Chime / Bell Sound',
    'meeresrauschen' => 'Ocean Waves & White Noise',
    'suchbild' => '3D Stereogram / Detailed Search Puzzle',
    'optische_muster' => 'Kaleidoscope & High-Contrast Patterns',
    _ => id,
  };

  @override
  String senseDescription(String id) => switch (id) {
    'eispack' =>
      'Place an ice pack over cheeks and eyes or immerse face in cold water. Triggers the mammalian dive reflex to slow heart rate.',
    'igelball' =>
      'Squeeze a spiky massage ball as hard as possible with both hands or roll firmly under the soles of your feet.',
    'kaltes_wasser' =>
      'Run ice-cold tap water over both forearms and wrists for 30 to 60 seconds.',
    'gummiband' =>
      'Roll an acupressure ring firmly over fingers or gently snap a rubber band on your wrist.',
    'center_shock' =>
      'Chew intensely sour gum or candy. The shock sensation immediately forces sensory attention into the mouth.',
    'chillibonbon' =>
      'Place a drop of hot sauce or chili candy on the tongue. The heat releases endorphins and cuts through dissociation.',
    'zitrone' =>
      'Bite into a freshly cut lemon. Intense acidity stimulates saliva and sensory alertness.',
    'fishermans' =>
      'Slowly dissolve a strong eucalyptus or mint lozenge, feeling the cooling sensation upon inhaling.',
    'ammoniak' =>
      'Snap an inhalant ampoule and cautiously sniff from 10 cm away. Strongest olfactory stimulus for acute dissociation.',
    'japanisches_oel' =>
      'Rub a drop of mint oil onto your palms and breathe deeply with hands cupped over your face.',
    'lavendel' =>
      'Inhale aromatic lavender oil. Calms the limbic system once acute crisis tension begins to ease.',
    'knackfolie' =>
      'Firmly and rhythmically pop bubble wrap bubble by bubble. Provides acoustic and tactile feedback.',
    'signalton' =>
      'Strike a chime or bell and follow the fading vibration into complete silence.',
    'meeresrauschen' =>
      'Play ocean surf, rain, or white noise through headphones to block out overwhelming external stimuli.',
    'suchbild' =>
      'Focus on a complex hidden-picture puzzle or 3D stereogram. Forces the visual cortex into active detail processing.',
    'optische_muster' =>
      'Watch intricate mandalas or flowing kaleidoscope patterns and trace the symmetry.',
    _ => '',
  };

  @override
  String? senseSafetyWarning(String id) => switch (id) {
    'eispack' =>
      'Important: Never apply an ice pack directly to bare skin without a cloth to prevent frostburn! Consult a physician first if you have heart conditions.',
    'ammoniak' =>
      'Use only while seated or in a stable standing posture. Do not touch directly to mucous membranes.',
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
  String get pacedInhale => 'Inhale... (3 sec.)';

  @override
  String get pacedHold => 'Hold... (1 sec.)';

  @override
  String get pacedExhale => 'Slow Exhale... (5 sec.)';

  @override
  String get pacedPause => 'Pause... (1 sec.)';

  @override
  String get pacedReady => 'Ready to\nBreathe';

  @override
  String get pacedStart => 'Start breathing rhythm';

  @override
  String get pacedStop => 'Pause breathing cycle';

  @override
  String get pacedVagusNote =>
      'Prolonged exhalation stimulates the vagus nerve and lowers your heart rate and blood pressure.';

  @override
  String get wallsitsInstructionsTitle => 'Instructions according to Martin Bohus:';

  @override
  String get wallsitsInstructions =>
      '1. Stand with your back flat against an open wall.\n'
      '2. Slide down until your thighs are parallel to the floor (knees at 90°).\n'
      '3. Let your arms hang loose (do not rest hands on thighs!).\n'
      '4. Hold this posture and focus all attention on the burning sensation in your quadriceps.';

  @override
  String wallsitsRemaining(int sec) => '$sec seconds';

  @override
  String get wallsitsGoal => '60 seconds goal';

  @override
  String get wallsitsStart => 'Start timer (60s)';

  @override
  String get wallsitsStop => 'Stop timer';

  @override
  String get mathNote =>
      'Brain flick-flacks demand working memory so heavily that catastrophic emotional thoughts find no neurological bandwidth.';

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
      'Freeze movement immediately. Put hands in pockets. Do not act on the impulse. Pause.',
    ),
    (
      'T = Take a step back',
      'Step back physically and mentally. Take a deep breath. Leave the room briefly or sit down.',
    ),
    (
      'O = Observe',
      'Observe objectively: What is happening inside you (thoughts, feelings, bodily signals) and around you? What are the pure facts?',
    ),
    (
      'P = Proceed mindfully',
      'Ask yourself: What is effective right now in this moment? What action improves the situation rather than making it worse?',
    ),
  ];

  @override
  String get pmrTenseTitle => 'Tense firmly!';

  @override
  String get pmrReleaseTitle => 'Release completely...';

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
      '5 seconds of maximum tension, followed by 15 seconds of noticeable release.';

  @override
  String get pmrStartButton => 'Start exercise (5s / 15s)';

  @override
  String get groundingPrompt =>
      'Tap each step as soon as you have consciously noticed it in the room:';

  @override
  List<(String, String)> get groundingItems => const [
    ('5 things you see', 'Look around and name 5 visible objects in the room.'),
    ('4 things you feel', 'Notice your feet on the floor, your clothes, the chair, the cool table surface.'),
    ('3 things you hear', 'Listen closely: clock ticking, distant traffic, your breath, the wind.'),
    ('2 things you smell', 'Notice 2 scents: hand cream, coffee, wood, fresh air.'),
    ('1 thing you taste', 'Notice the taste in your mouth (gum, water, or clean palate).'),
  ];

  @override
  List<(String, String)> get improveFacets => const [
    ('I = Imagery', 'Visualize your safe place where you feel completely secure and grounded.'),
    ('M = Meaning', 'Find meaning in withstanding this crisis: Every crisis endured strengthens self-efficacy.'),
    ('P = Prayer', 'Connect with your inner wisdom or ask for serenity in this moment.'),
    ('R = Relaxation', 'Warm foot bath, drop shoulders away from ears, drink a warm cup of herbal tea.'),
    ('O = One thing', 'Do only one single, tiny action in the present moment.'),
    ('V = Vacation', 'Pull the blanket over your head for 10 minutes, turn off your phone, rest without guilt.'),
    ('E = Encouragement', '“I can endure this. This minute will pass. I have survived worse.”'),
  ];

  @override
  String get oppositePrompt => 'Which emotion are you feeling right now?';

  @override
  Map<String, (String, String, String)> get oppositeEmotions => const {
    'angst': (
      'Fear / Panic',
      'Action impulse: Avoidance, flight, withdrawal.',
      'Opposite action according to Bohus:\n• Deliberately approach the situation.\n• Stay in the situation until fear subsides.\n• Head high, shoulders back, open body posture.',
    ),
    'wut': (
      'Anger / Rage',
      'Action impulse: Attack, shout, blame, slam doors.',
      'Opposite action according to Bohus:\n• Gently step away to take space.\n• Consciously lower your voice and speak quietly.\n• Open hands (Willing Hands), relax jaw.',
    ),
    'scham': (
      'Shame / Guilt',
      'Action impulse: Hide, avoid eye contact, become invisible.',
      'Opposite action according to Bohus:\n• Lift your gaze and hold eye contact.\n• If shame is unjustified: Do what you feel ashamed of openly.',
    ),
    'trauer': (
      'Sadness / Depression',
      'Action impulse: Stay in bed, darkness, isolation.',
      'Opposite action according to Bohus:\n• Open the curtains, turn on lights.\n• Go outside for a walk, meet someone, move your body.',
    ),
  };

  @override
  List<String> get checkFactsSteps => const [
    '1. What is the triggering event? (Only what a video camera could record, without interpretations)',
    '2. What automatic thoughts and judgments do I add? (“They hate me”, “I always fail”)',
    '3. Does the intensity of my emotion fit the objective facts?',
    '4. What is the worst realistic outcome, and how can I handle it?',
  ];

  @override
  String get emotionWaveNote =>
      'Neurochemically, an emotion physiologically lasts only about 60 to 90 seconds if allowed to roll through the body like a wave without fueling it with new thoughts.';

  @override
  String emotionWaveRemaining(int sec) => '$sec seconds';

  @override
  String get emotionWave90s => '90 seconds';

  @override
  String get emotionWaveStart => 'Ride the wave (90s)';

  @override
  String get emotionWaveStop => 'Stop surfing';

  @override
  String get radicalAcceptanceFormulaTitle => 'Formula according to Martin Bohus:';

  @override
  String get radicalAcceptanceFormula => 'Suffering = Pain × Non-Acceptance';

  @override
  String get radicalAcceptanceDetail =>
      'Pain is an inevitable part of life. Suffering arises when we refuse to accept reality as it is.\n\n'
      'Radical acceptance does not mean approval or giving up. It simply means ending the futile fight against reality so you become empowered to act effectively.';

  @override
  String get willingHandsTitle => '1. Willing Hands';

  @override
  String get willingHandsDetail =>
      'Rest your hands on your thighs, open palms facing upward, and relax your fingers. An open posture signals safety directly to the amygdala.';

  @override
  String get halfSmileTitle => '2. Half-Smile';

  @override
  String get halfSmileDetail =>
      'Relax your forehead, temples, and tongue. Lift the corners of your mouth by half a millimeter. This facial feedback soothes the brain’s alarm center.';

  @override
  String get oldWayTitle => 'Old Way';

  @override
  String get oldWayDetail =>
      'Self-harm, substances, isolation, blame, relapse.';

  @override
  String get newWayTitle => 'New Way';

  @override
  String get newWayDetail =>
      'Use skills, self-respect, preserve dignity, long-term goals.';

  @override
  String get chooseNewWayButton => 'I choose the new path';

  @override
  String get choseNewWaySnackbar =>
      'Decision made: You are choosing the new path!';

  @override
  String get positiveEventsTitle =>
      'Instant ideas for small pleasant moments:';

  @override
  List<String> get positiveEventsSuggestions => const [
    'Brew a hot cup of favorite tea or cocoa and drink it very slowly.',
    'Feel fresh air on your face during a 15-minute walk outside.',
    'Listen to three favorite songs on headphones at full volume.',
    'Mindfully apply fragrant hand cream and massage your hands.',
    'Enjoy a warm bath or a hot shower with comforting soap.',
    'Watch a funny video or cute animal clip.',
  ];

  @override
  String get wiseMindNote =>
      'Wise Mind is the inner center: The integration of Rational Mind (logic, facts) and Emotion Mind (feelings, urges).';

  @override
  String get wiseMindImpulseTitle => 'Centering impulse according to Bohus:';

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
      '2. Think of someone (or a pet) who cares about you – a friend, therapist, partner, or family member.\n'
      '3. Imagine a glowing golden cord connecting your heart directly to that person.\n'
      '4. Feel that this bond remains intact even when you are physically apart. You are not alone.';

  @override
  String get justNoticeNote =>
      'Register pure sensory input without putting words to it. No descriptions, no judgments.';

  @override
  String get justNotice2Min => '2 Minutes Presence';

  @override
  String justNoticeSeconds(int sec) => '$sec seconds';

  @override
  String get justNoticeStart => 'Start 2-minute chime';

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
      '“They are angry with me.”',
      'Fact (descriptive)',
      '“They frowned today.”',
    ),
  ];

  @override
  String get oneMindfullyNote =>
      'Do exactly one thing with undivided attention. If your mind wanders, notice it gently and return to the present activity.';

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
      '1. Soles of feet & toes',
      'Feel the contact of your soles with the floor. Notice pressure, warmth, or coolness.',
    ),
    (
      '2. Calves & thighs',
      'Notice the muscles in your legs. Hold no tension, let your legs feel heavy.',
    ),
    (
      '3. Abdomen & breath',
      'Notice the gentle rise and fall of your abdomen with each breath cycle.',
    ),
    (
      '4. Chest & heart space',
      'Allow your chest to open, letting your shoulders drop down away from your ears.',
    ),
    (
      '5. Neck, jaw & face',
      'Unclench your teeth. Let your tongue rest loosely on the palate. Smooth your brow.',
    ),
  ];

  @override
  String get bodyscanBack => 'Back';

  @override
  String get bodyscanNext => 'Next zone';

  @override
  String get breathAwarenessNote =>
      'Observe the breath. Count after each exhalation: 1, 2, ... up to 10. If distracted, gently start again at 1.';

  @override
  String get breathCountButton => 'Counted a breath';

  @override
  String get leavesOnStreamNote =>
      'Imagine a gently flowing woodland stream. Whenever a thought appears, place it on a falling leaf and watch it float downstream.';

  @override
  String get leavesOnStreamHint => 'Enter a distressing thought...';

  @override
  String get leavesOnStreamTitle => 'Leaves on the stream:';
}
