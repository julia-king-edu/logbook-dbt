import '../../features/skills/models/skill_models.dart';
import 'skills_localizations.dart';

class SkillsLocalizationsDe extends SkillsLocalizations {
  const SkillsLocalizationsDe();

  @override
  String get chainTitle => 'Skillskette';

  @override
  String get chainSubtitle =>
      'Deine 4 Notfall-Stufen für den Krisenkoffer. Tippe einen Skill an, um die Anleitung direkt zu öffnen:';

  @override
  String get chainEmergencySubtitle =>
      'Deine 4 Notfall-Stufen der Skillskette. Tippe eine Stufe an, um die interaktive Übung zu starten:';

  @override
  String get crisisCategoryTitle => 'Skills zur Krisenbewältigung';

  @override
  String get crisisCategorySubtitle =>
      'Stresstoleranz & Notstopp bei Hochspannung (> 70%)';

  @override
  String get emotionCategoryTitle => 'Skills zur Gefühlsregulation';

  @override
  String get emotionCategorySubtitle =>
      'Emotionen verstehen, modulieren und verändern';

  @override
  String get mindfulnessCategoryTitle => 'Achtsamkeitsübungen';

  @override
  String get mindfulnessCategorySubtitle =>
      'Präsenz im Hier und Jetzt, nicht-bewertend und wirksam';

  @override
  String get emptyCategory =>
      'Keine Skills in dieser Kategorie aktiv. Klicke auf [+], um Skills hinzuzufügen.';

  @override
  String get customBadge => 'Eigen';

  @override
  String get addSkillTooltip => 'Skill hinzufügen';

  @override
  String get assignToChainTooltip => 'In Skillskette einordnen';

  @override
  String get assignSheetTitle => 'In Skillskette einordnen';

  @override
  String get assignSelectedPrefix => 'Ausgewählt:';

  @override
  String get assignRecommendation =>
      'Empfehlung nach Bohus: Nutze Slot 1–3 für Stresstoleranz (Spannung > 70%) und Slot 4 für den Umgang mit Gefühlen.';

  @override
  String get slot1Rec => 'Slot 1: Stresstoleranz (z. B. Sensorischer Notstopp)';

  @override
  String get slot2Rec => 'Slot 2: Stresstoleranz (z. B. Körper beruhigen / Atem)';

  @override
  String get slot3Rec =>
      'Slot 3: Stresstoleranz (z. B. Kognitive Ablenkung / Innehalten)';

  @override
  String get slot4Rec => 'Slot 4: Umgang mit Gefühlen / Achtsamkeit';

  @override
  String get slotUnassigned => 'Noch nicht belegt';

  @override
  String slotAssignedSnackbar(String name, int slot) =>
      '„$name“ wurde Slot $slot der Skillskette zugewiesen.';

  @override
  String get addSheetTitle => 'Skill hinzufügen';

  @override
  String get fromTemplatesTitle => 'Aus Vorlagen wählen:';

  @override
  String get allTemplatesAdded =>
      'Alle vordefinierten Skills dieser Kategorie sind bereits aktiv.';

  @override
  String get createCustomButton => '+ Eigenen Skill erstellen';

  @override
  String get createCustomTitle => 'Eigenen Skill erstellen';

  @override
  String get customNameLabel => 'Name des Skills';

  @override
  String get customChooseIcon => 'Symbol wählen:';

  @override
  String get customDescLabel => 'Beschreibung / Anleitung';

  @override
  String get customCancelAction => 'Abbrechen';

  @override
  String get customCreateAction => 'Erstellen';

  @override
  String templateAddedSnackbar(String name) => '„$name“ hinzugefügt.';

  @override
  String customCreatedSnackbar(String name) =>
      'Eigener Skill „$name“ erstellt.';

  @override
  String customDeletedSnackbar(String name) => '„$name“ entfernt.';

  @override
  String get customDeleteAction => 'Skill löschen';

  @override
  String get customInstructionsTitle => 'Deine persönliche Anleitung:';

  @override
  String get customNoDesc => 'Keine zusätzliche Beschreibung hinterlegt.';

  @override
  String skillName(String id) => switch (id) {
    'sensory_stimuli' => 'Starke Sinnesreize',
    'paced_breathing' => 'Beruhigende Atmung (Paced Breathing)',
    'wallsits' => '„Heißer Stuhl“ / Wallsits',
    'distraction_math' => 'Ablenkung & „Hirn-Flick-Flacks“',
    'stop_skill' => 'STOPP-Skill',
    'pmr' => 'Progressive Muskelentspannung',
    'grounding_54321' => '5-4-3-2-1 Sinnes-Erdung',
    'improve_moment' => 'Den Augenblick verändern (IMPROVE)',
    'opposite_action' => 'Entgegengesetztes Handeln',
    'check_facts' => 'Fakten prüfen (Check the Facts)',
    'emotion_wave' => 'Gefühlswellen reiten (Emotion Surfing)',
    'radical_acceptance' => 'Radikale Akzeptanz',
    'willingness_smile' => 'Innere Bereitschaft & Leichtes Lächeln',
    'turn_the_mind' => 'Entscheidung für den neuen Weg',
    'positive_events' => 'Positive Erlebnisse aufbauen',
    'wise_mind' => 'Der Weise Geist (Wise Mind)',
    'connection_tether' => 'Verbundenheit spüren (Unsichtbares Band)',
    'just_notice' => 'Wahrnehmen ohne Worte',
    'describe_facts' => 'Beschreiben statt Bewerten',
    'one_mindfully' => 'Eins nach dem anderen (One-Mindfully)',
    'bodyscan' => 'Bodyscan / Körperreise',
    'breath_awareness' => 'Atembeobachtung',
    'leaves_on_stream' => 'Gedanken auf Blättern im Fluss',
    _ => id,
  };

  @override
  String skillDescription(String id) => switch (id) {
    'sensory_stimuli' =>
      'Organbezogene Reize (Kälte, Schärfe, Geruch, Taktil, Akustik) zum raschen Abbau von Hochspannung und Dissoziation.',
    'paced_breathing' =>
      '3s Einatmen, 1s Pause, 5s Ausatmen, 1s Pause. Verlängertes Ausatmen aktiviert gezielt den Parasympathikus.',
    'wallsits' =>
      'Rücken an die Wand, Knie 90 Grad gebeugt halten. Starker Muskelreiz in den Oberschenkeln bindet die Aufmerksamkeit.',
    'distraction_math' =>
      'Kognitive Rechen- und Denkketten, die das Arbeitsgedächtnis fordern und quälendes Gedankenkreisen blockieren.',
    'stop_skill' =>
      'S = Stop, T = Take a step back, O = Observe, P = Proceed mindfully. Verhindert impulsive Handlungen in Krisen.',
    'pmr' =>
      'Gezieltes Anspannen einzelner Muskelgruppen (5s) gefolgt von tiefem bewussten Loslassen (15s).',
    'grounding_54321' =>
      'Orientierung im Hier und Jetzt: 5 Dinge sehen, 4 fühlen, 3 hören, 2 riechen, 1 schmecken.',
    'improve_moment' =>
      'Fantasie, Sinngebung, Entspannung, Ein Ding im Augenblick, Urlaub von sich selbst und Selbstermutigung nach Bohus.',
    'opposite_action' =>
      'Dem dysfunktionalen Handlungsimpuls des Gefühls (Angst, Scham, Wut, Trauer) bewusst das genaue Gegenteil entgegensetzen.',
    'check_facts' =>
      'Tatsächliche Situation von automatischen Interpretationen, Bewertungen und Katastrophenannahmen trennen.',
    'emotion_wave' =>
      'Ein Gefühl wie eine Meereswelle im Körper spüren, ohne es zu verstärken oder zu bekämpfen, bis es nach 90s abebbt.',
    'radical_acceptance' =>
      'Die Realität so annehmen, wie sie im gegenwärtigen Moment ist: Leiden = Schmerz mal Nicht-Akzeptanz.',
    'willingness_smile' =>
      'Körperanker: Willing Hands (geöffnete Hände nach oben) und halbes Lächeln entspannen das neuronale Alarmsystem.',
    'turn_the_mind' =>
      'An der Weggabelung bewusst die Entscheidung treffen: Weg von alten Automatismen, hin zu Würde und Werten.',
    'positive_events' =>
      'Täglich kleine, machbare angenehme Aktivitäten zur Stärkung des emotionalen Schutzpolsters einbauen.',
    'wise_mind' =>
      'Die Schnittmenge aus rationalem Verstandesgeist und emotionalem Gefühlsgeist in der Mitte finden.',
    'connection_tether' =>
      'Ein inneres Band zu geliebten Menschen oder unterstützenden Bezugspersonen als heilsamen Anker visualisieren.',
    'just_notice' =>
      'Reine Sinnesreize registrieren, ohne inneren Kommentar, ohne Sprache und ohne jede Bewertung.',
    'describe_facts' =>
      'Reine Tatsachen sprachlich formulieren („Mein Puls schlägt schnell“) statt verurteilender Zuschreibungen.',
    'one_mindfully' =>
      'Volle Präsenz und Konzentration auf genau eine Handlung zur Zeit. Anti-Multitasking für den Geist.',
    'bodyscan' =>
      'Achtsames Erkunden des Körpers von den Fußsohlen bis zum Scheitel, Spannungen wahrnehmen und loslassen.',
    'breath_awareness' =>
      'Den natürlichen Atemfluss im Körper begleiten und Atemzüge von 1 bis 10 zählen.',
    'leaves_on_stream' =>
      'Belastende Gedanken auf herabfallende Herbstblätter setzen und ruhig im Wasser flussabwärts treiben lassen.',
    _ => '',
  };

  @override
  String senseTitle(String id) => switch (id) {
    'eispack' => 'Eispack / Kälte-Tauchbad',
    'igelball' => 'Igelball / Noppenball',
    'kaltes_wasser' => 'Kaltes Wasser über Unterarme',
    'gummiband' => 'Akupressur-Ring / Gummiband',
    'center_shock' => 'Center Shock / Saure Brause',
    'chillibonbon' => 'Chillibonbon / Scharfe Sauce',
    'zitrone' => 'Frische Zitrone beißen',
    'fishermans' => 'Extra starkes Minzbonbon',
    'ammoniak' => 'Ammoniak-Riechstäbchen',
    'japanisches_oel' => 'Japanisches Heilpflanzenöl',
    'lavendel' => 'Echtes Lavendelöl',
    'knackfolie' => 'Knackfolie / Luftpolsterfolie',
    'signalton' => 'Schriller Ton / Akustischer Reiz',
    'meeresrauschen' => 'Naturklänge & Weißes Rauschen',
    'suchbild' => '3D-Suchbild / Wimmelbild',
    'optische_muster' => 'Kaleidoskop & Kontrastmuster',
    _ => id,
  };

  @override
  String senseDescription(String id) => switch (id) {
    'eispack' =>
      'Kältepackung auf Wangen und Augenpartie legen oder Gesicht in kaltes Wasser tauchen. Löst den physiologischen Tauchreflex aus und bremst den Herzschlag.',
    'igelball' =>
      'Einen Igelball mit beiden Händen so fest wie möglich zusammendrücken oder unter den Fußsohlen abrollen.',
    'kaltes_wasser' =>
      'Den Wasserhahn eiskalt aufdrehen und für 30 bis 60 Sekunden beide Unterarme und Handgelenke darunter halten.',
    'gummiband' =>
      'Einen Akupressur-Ring intensiv über die Finger rollen oder ein breites Gummiband am Handgelenk sanft schnalzen lassen.',
    'center_shock' =>
      'Ein extrem saures Kaugummi oder saure Brausebonbons zerkauen. Der schockartige Geschmack zwingt die Aufmerksamkeit sofort in den Mundraum.',
    'chillibonbon' =>
      'Einen Tropfen scharfe Sauce oder ein Chillibonbon auf die Zunge geben. Der Schärfereiz löst Endorphine aus und unterbricht dissoziative Zustände.',
    'zitrone' =>
      'In eine frisch aufgeschnittene Zitrone beißen. Intensive Säure aktiviert sofort Speichelfluss und sensorische Präsenz.',
    'fishermans' =>
      'Ein starkes Fishermans Friend oder Eukalyptus-Bonbon langsam auflösen und die Kühle beim Einatmen spüren.',
    'ammoniak' =>
      'Ein Riechstäbchen knicken und aus ca. 10 cm Entfernung vorsichtig daran schnuppern. Stärkster sensorischer Geruchsreiz bei drohender Dissoziation.',
    'japanisches_oel' =>
      'Einen Tropfen Minzöl auf die Handflächen verreiben und mit den Händen vor dem Gesicht tief einatmen.',
    'lavendel' =>
      'Herbes, intensives Lavendelöl einatmen. Wirkt beruhigend auf das limbische System, sobald die Hochspannung nachlässt.',
    'knackfolie' =>
      'Luftpolsterfolie Noppe für Noppe kräftig und rhythmisch mit Daumen und Zeigefinger zerdrücken. Akustisches und taktiles Feedback.',
    'signalton' =>
      'Eine Handglocke, Klangschale oder einen kurzen klaren Weckton anhören und dem Ausklingen der Schwingung bis zur völligen Stille folgen.',
    'meeresrauschen' =>
      'Intensives Meeresrauschen, Gewitter oder weißes Rauschen über Kopfhörer abspielen, um äußere Reizüberflutung abzuschirmen.',
    'suchbild' =>
      'Ein Wimmelbild oder stereoskopisches 3D-Bild fokussieren. Zwingt das visuelle Zentrum des Gehirns zur präzisen Detailanalyse.',
    'optische_muster' =>
      'Komplexe geometrische Mandalas oder fließende Kaleidoskop-Muster betrachten und die geometrischen Symmetrien nachverfolgen.',
    _ => '',
  };

  @override
  String? senseSafetyWarning(String id) => switch (id) {
    'eispack' =>
      'Wichtig: Kältepack nie ohne Tuch direkt auf die Haut auflegen, um Frostbrand/Erfrierungen zu vermeiden! Bei Herzerkrankungen vorab ärztlich abklären.',
    'ammoniak' =>
      'Nur im Sitzen oder Stehen mit sicherem Stand anwenden. Nicht direkt an die Schleimhäute führen.',
    _ => null,
  };

  @override
  String senseFilterLabel(String senseKey) => switch (senseKey) {
    'spüren' => 'Spüren',
    'schmecken' => 'Schmecken',
    'riechen' => 'Riechen',
    'hören' => 'Hören',
    'sehen' => 'Sehen',
    _ => 'Alle Sinne',
  };

  @override
  String get timerStartLabel => 'Timer starten';

  @override
  String get timerStopLabel => 'Timer stoppen';

  @override
  String categoryBadge(SkillCategory category) => switch (category) {
    SkillCategory.crisis => 'Krisenbewältigung (Spannung > 70%)',
    SkillCategory.emotion => 'Gefühlsregulation',
    SkillCategory.mindfulness => 'Achtsamkeitsübung',
  };

  @override
  String get pacedBreathingRhythm =>
      'Atemrhythmus: 3s Ein – 1s Halten – 5s Aus – 1s Pause';

  @override
  String get pacedInhale => 'Einatmen... (3 Sek.)';

  @override
  String get pacedHold => 'Halten... (1 Sek.)';

  @override
  String get pacedExhale => 'Lange Ausatmen... (5 Sek.)';

  @override
  String get pacedPause => 'Atempause... (1 Sek.)';

  @override
  String get pacedReady => 'Bereit\nzum Atmen';

  @override
  String get pacedStart => 'Atemrhythmus starten';

  @override
  String get pacedStop => 'Atemkreis pausieren';

  @override
  String get pacedVagusNote =>
      'Das verlängerte Ausatmen stimuliert den Vagusnerv und senkt physiologisch deinen Puls und Blutdruck.';

  @override
  String get wallsitsInstructionsTitle => 'Anleitung nach Martin Bohus:';

  @override
  String get wallsitsInstructions =>
      '1. Stelle dich mit dem Rücken flach an eine freie Wand.\n'
      '2. Rutsche nach unten, bis deine Oberschenkel waagerecht sind (Knie im 90°-Winkel).\n'
      '3. Lasse die Arme locker hängen (nicht auf den Oberschenkeln abstützen!).\n'
      '4. Halte die Position und richte deine gesamte Aufmerksamkeit auf das Muskelbrennen in den Oberschenkeln.';

  @override
  String wallsitsRemaining(int sec) => '$sec Sekunden';

  @override
  String get wallsitsGoal => '60 Sekunden Ziel';

  @override
  String get wallsitsStart => 'Timer starten (60s)';

  @override
  String get wallsitsStop => 'Timer stoppen';

  @override
  String get mathNote =>
      'Hirn-Flick-Flacks fordern das Arbeitsgedächtnis so intensiv, dass für emotionale Katastrophengedanken neurologisch kein Platz bleibt.';

  @override
  String mathStepTitle(int step) => 'Schritt $step';

  @override
  String mathStart(int val) => 'Starte bei $val';

  @override
  String mathSubtract3(int val) => 'Ziehe 3 ab! ( = $val)';

  @override
  String mathMultiply2(int val) => 'Verdopple die Zahl! ( = $val)';

  @override
  String mathCurrent(int val) => 'Aktueller Wert: $val';

  @override
  String get mathNextStep => 'Nächster Rechenschritt';

  @override
  List<(String, String)> get stopSteps => const [
    (
      'S = Stop!',
      'Friere deine Bewegung sofort ein. Nimm die Hände in die Hosentaschen. Reagiere nicht auf den Impuls. Halte inne.',
    ),
    (
      'T = Take a step back',
      'Tritt physisch und mental einen Schritt zurück. Atme tief durch. Verlasse kurz den Raum oder setze dich hin.',
    ),
    (
      'O = Observe',
      'Beobachte sachlich: Was passiert gerade in mir (Gedanken, Gefühle, Körpersignale) und um mich herum? Was sind die reinen Fakten?',
    ),
    (
      'P = Proceed mindfully',
      'Frage dich: Was ist jetzt in diesem Augenblick wirksam? Welche Handlung macht die Situation besser und nicht schlimmer?',
    ),
  ];

  @override
  String get pmrTenseTitle => 'Feste anspannen!';

  @override
  String get pmrReleaseTitle => 'Vollständig loslassen...';

  @override
  String get pmrReadyTitle => 'Bereit machen für PMR';

  @override
  String pmrTenseDetail(int sec) =>
      'Balle beide Hände zu festen Fäusten und ziehe die Schultern hoch zu den Ohren. Halte die Anspannung noch $sec Sekunden!';

  @override
  String pmrReleaseDetail(int sec) =>
      'Lass schlagartig alles locker. Spüre das Pulsieren, die Wärme und die Schwere in deinen Händen und Schultern. Noch $sec Sekunden nachspüren.';

  @override
  String get pmrReadyDetail =>
      '5 Sekunden maximale Anspannung, gefolgt von 15 Sekunden spürbarem Loslassen.';

  @override
  String get pmrStartButton => 'Übung starten (5s / 15s)';

  @override
  String get groundingPrompt =>
      'Tippe jede Stufe an, sobald du sie im Raum bewusst wahrgenommen hast:';

  @override
  List<(String, String)> get groundingItems => const [
    ('5 Dinge, die du siehst', 'Blicke dich um und benenne 5 sichtbare Gegenstände im Raum.'),
    ('4 Dinge, die du spürst', 'Spüre deine Fußsohlen auf dem Boden, deine Kleidung, den Stuhl, den kühlen Tisch.'),
    ('3 Dinge, die du hörst', 'Lausche genau: Uhr-Ticken, Autogeräusche, Atemgeräusch, Wind.'),
    ('2 Dinge, die du riechst', 'Nimm 2 Gerüche wahr: Handcreme, Kaffee, Holz, frische Luft.'),
    ('1 Ding, das du schmeckst', 'Achte auf den Geschmack im Mund (Kaugummi, Wasser oder reiner Speichel).'),
  ];

  @override
  List<(String, String)> get improveFacets => const [
    ('I = Imagery (Fantasie)', 'Visualisiere deinen persönlichen sicheren Ort (Safe Place), an dem du vollkommen geborgen bist.'),
    ('M = Meaning (Sinngebung)', 'Finde einen Sinn im Aushalten dieser Krise: Jedes Überstehen stärkt deine Selbstwirksamkeit.'),
    ('P = Prayer (Besinnung)', 'Verbinde dich mit deiner inneren Weisheit oder bitte um innere Gelassenheit.'),
    ('R = Relaxation (Entspannung)', 'Warmes Fußbad, Schultern sinken lassen, eine heiße Tasse Tee trinken.'),
    ('O = One thing (Ein Ding)', 'Tue nur eine einzige winzige Handlung im gegenwärtigen Augenblick.'),
    ('V = Vacation (Urlaub von sich selbst)', 'Decke über den Kopf für 10 Minuten, Handy aus, Rückzug ohne Bewertung.'),
    ('E = Encouragement (Selbstermutigung)', '„Ich kann das aushalten. Diese Minute geht vorüber. Ich habe schon Schlimmeres geschafft.“'),
  ];

  @override
  String get oppositePrompt => 'Welche Emotion spürst du gerade?';

  @override
  Map<String, (String, String, String)> get oppositeEmotions => const {
    'angst': (
      'Angst / Panik',
      'Handlungsimpuls: Vermeidung, Flucht, Rückzug.',
      'Entgegengesetzte Handlung nach Bohus:\n• Suche die Situation bewusst auf (Annäherung).\n• Bleibe in der Situation, bis die Angst sinkt.\n• Kopf hoch, Schultern zurück, offene Körperhaltung.',
    ),
    'wut': (
      'Wut / Ärger',
      'Handlungsimpuls: Angriff, laut werden, Vorwürfe machen, Türen schlagen.',
      'Entgegengesetzte Handlung nach Bohus:\n• Gehe freundlich auf Distanz.\n• Senke bewusst die Stimmlage und sprich leise.\n• Öffne deine Hände (Willing Hands), entspanne die Kiefer.',
    ),
    'scham': (
      'Scham / Schuld',
      'Handlungsimpuls: Verstecken, Blickkontakt meiden, sich unsichtbar machen.',
      'Entgegengesetzte Handlung nach Bohus:\n• Richte den Blick nach oben und halte Blickkontakt.\n• Wenn unberechtigte Scham: Tue das, wofür du dich schämst, erst recht offen.',
    ),
    'trauer': (
      'Trauer / Depression',
      'Handlungsimpuls: Im Bett bleiben, Dunkelheit, Isolation.',
      'Entgegengesetzte Handlung nach Bohus:\n• Zieh die Vorhänge auf, mach Licht an.\n• Geh nach draußen spazieren, triff dich mit jemandem, bewege dich.',
    ),
  };

  @override
  List<String> get checkFactsSteps => const [
    '1. Was ist das auslösende Ereignis? (Nur was eine Videokamera aufzeichnen könnte, ohne Interpretationen)',
    '2. Welche Gedanken und Bewertungen füge ich automatisch hinzu? („Er hasst mich“, „Ich versage immer“)',
    '3. Passt die Intensität meines Gefühls zu den objektiven Fakten?',
    '4. Was ist das Schlimmste, was realistisch passieren kann, und wie kann ich damit umgehen?',
  ];

  @override
  String get emotionWaveNote =>
      'Neurochemisch hält ein Gefühl physiologisch nur etwa 60 bis 90 Sekunden an, wenn wir es wie eine Welle durch den Körper rollen lassen, ohne es durch neue Gedanken zu füttern.';

  @override
  String emotionWaveRemaining(int sec) => '$sec Sekunden';

  @override
  String get emotionWave90s => '90 Sekunden';

  @override
  String get emotionWaveStart => 'Welle reiten (90s)';

  @override
  String get emotionWaveStop => 'Surfen beenden';

  @override
  String get radicalAcceptanceFormulaTitle => 'Formel nach Martin Bohus:';

  @override
  String get radicalAcceptanceFormula => 'Leiden = Schmerz × Nicht-Akzeptanz';

  @override
  String get radicalAcceptanceDetail =>
      'Schmerz gehört zum Leben. Leiden entsteht erst, wenn wir uns weigern, die Realität als gegeben anzuerkennen.\n\n'
      'Radikale Akzeptanz bedeutet nicht, dass du die Situation gutheißt oder aufgibst. Es bedeutet lediglich, den sinnlosen Kampf gegen Tatsachen zu beenden, um handlungsfähig zu werden.';

  @override
  String get willingHandsTitle => '1. Willing Hands (Bereite Hände)';

  @override
  String get willingHandsDetail =>
      'Lege deine Hände auf die Oberschenkel, öffne die Handflächen nach oben und entspanne die Finger. Ein offener Körper signalisiert dem Mandelkern im Gehirn Sicherheit.';

  @override
  String get halfSmileTitle => '2. Leichtes Lächeln (Half-Smile)';

  @override
  String get halfSmileDetail =>
      'Entspanne Stirn, Schläfen und Zunge. Ziehe die Mundwinkel um einen halben Millimeter nach oben. Das sendet über die Gesichtsnerven beruhigende Rückkopplungen ans Gehirn.';

  @override
  String get oldWayTitle => 'Alter Weg';

  @override
  String get oldWayDetail =>
      'Selbstschädigung, Suchtmittel, Isolation, Schuldzuweisung, Rückfall.';

  @override
  String get newWayTitle => 'Neuer Weg';

  @override
  String get newWayDetail =>
      'Skills anwenden, Selbstachtung, Würde wahren, langfristige Lebensziele.';

  @override
  String get chooseNewWayButton => 'Ich wähle den neuen Weg';

  @override
  String get choseNewWaySnackbar =>
      'Entschluss gefasst: Du gehst den neuen Weg!';

  @override
  String get positiveEventsTitle =>
      'Sofort-Ideen für kleine angenehme Momente:';

  @override
  List<String> get positiveEventsSuggestions => const [
    'Eine heiße Tasse Lieblingstee oder Kakao kochen und ganz langsam trinken.',
    'Frische Luft ins Gesicht wehen lassen bei einem 15-minütigen Spaziergang.',
    'Drei Lieblingslieder über Kopfhörer in voller Lautstärke anhören.',
    'Hände mit gut duftender Creme achtsam eincremen und massieren.',
    'Ein warmes Bad oder eine heiße Dusche mit Duschgel genießen.',
    'Eine lustige Serie oder ein Tiervideo anschauen.',
  ];

  @override
  String get wiseMindNote =>
      'Der Weise Geist ist die innere Mitte: Die Integration aus Verstandesgeist (Logik, Fakten) und Gefühlsgeist (Emotionen, Wünsche).';

  @override
  String get wiseMindImpulseTitle => 'Zentrierungs-Impuls nach Bohus:';

  @override
  String get wiseMindImpulse =>
      '„Atme tief in den Bauchraum. Verweile kurz in der Pause nach dem Ausatmen und frage dich: Was rät mir mein Weiser Geist?“';

  @override
  String get wiseMindButton => '60s Stille & Reflexion';

  @override
  String wiseMindSeconds(int sec) => '$sec s';

  @override
  String get connectionTetherTitle =>
      'Das unsichtbare Band (Beziehungsanker):';

  @override
  String get connectionTetherDetail =>
      '1. Schließe für einen Moment die Augen.\n'
      '2. Denke an einen Menschen (oder ein Haustier), der dir wohlgesonnen ist – eine Freundin, deinen Therapeuten, Partner oder ein Familienmitglied.\n'
      '3. Stelle dir ein feines, leuchtendes Band vor, das von deinem Herzen direkt zu dieser Person führt.\n'
      '4. Spüre: Diese Verbindung reißt nicht ab, nur weil ihr gerade räumlich getrennt seid. Du bist nicht allein.';

  @override
  String get justNoticeNote =>
      'Registriere reine Sinneswahrnehmungen, ohne sie mit Worten zu versehen. Keine Beschreibungen, keine Urteile.';

  @override
  String get justNotice2Min => '2 Minuten Präsenz';

  @override
  String justNoticeSeconds(int sec) => '$sec Sekunden';

  @override
  String get justNoticeStart => '2-Minuten-Gong starten';

  @override
  String get justNoticeStop => 'Stoppen';

  @override
  List<(String, String, String, String)> get describeFactsComparisons => const [
    (
      'Bewertung (schädlich)',
      '„Das Essen ist widerlich.“',
      'Tatsache (beschreibend)',
      '„Das Essen schmeckt mir zu salzig.“',
    ),
    (
      'Bewertung (schädlich)',
      '„Ich habe versagt.“',
      'Tatsache (beschreibend)',
      '„Ich habe diese Aufgabe heute nicht beendet.“',
    ),
    (
      'Bewertung (schädlich)',
      '„Er ist böse auf mich.“',
      'Tatsache (beschreibend)',
      '„Er hat heute die Stirn gerunzelt.“',
    ),
  ];

  @override
  String get oneMindfullyNote =>
      'Tue genau eine Sache mit ungeteilter Aufmerksamkeit. Wenn deine Gedanken abschweifen: bemerke es freundlich und kehre zum gegenwärtigen Moment zurück.';

  @override
  String get oneMindfully3Min => '3 Minuten Fokus';

  @override
  String oneMindfullySeconds(int sec) => '$sec Sekunden';

  @override
  String get oneMindfullyStart => '3-Minuten-Fokus starten';

  @override
  String get oneMindfullyStop => 'Fokus beenden';

  @override
  List<(String, String)> get bodyscanStations => const [
    (
      '1. Fußsohlen & Zehen',
      'Spüre den Kontakt der Sohlen mit dem Boden. Druck, Wärme oder Kälte wahrnehmen.',
    ),
    (
      '2. Waden & Oberschenkel',
      'Spüre die Muskeln der Beine. Halte keine Spannung, lass die Beine schwer werden.',
    ),
    (
      '3. Bauchraum & Atem',
      'Spüre das sanfte Heben und Senken der Bauchdecke bei jedem Atemzug.',
    ),
    (
      '4. Brust & Herzraum',
      'Den Brustkorb weiten, Schultern bewusst nach hinten-unten sinken lassen.',
    ),
    (
      '5. Nacken, Kiefer & Gesicht',
      'Löse die Zähne voneinander. Lass die Zunge locker am Gaumen ruhen. Glätte die Stirn.',
    ),
  ];

  @override
  String get bodyscanBack => 'Zurück';

  @override
  String get bodyscanNext => 'Weiter zur nächsten Zone';

  @override
  String get breathAwarenessNote =>
      'Beobachte den Atem. Zähle nach jeder Ausatmung: 1, 2, ... bis 10. Wenn du abgelenkt wirst, beginne freundlich wieder bei 1.';

  @override
  String get breathCountButton => 'Atemzug gezählt';

  @override
  String get leavesOnStreamNote =>
      'Stelle dir einen ruhig dahinfließenden Bach im Wald vor. Wann immer ein Gedanke auftaucht, setze ihn auf ein herabfallendes Blatt und schaue zu, wie er flussabwärts treibt.';

  @override
  String get leavesOnStreamHint => 'Belastenden Gedanken eingeben...';

  @override
  String get leavesOnStreamTitle => 'Blätter im Fluss:';
}
