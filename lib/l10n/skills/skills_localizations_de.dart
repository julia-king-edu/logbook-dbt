import '../../features/skills/models/skill_models.dart';
import 'skills_localizations.dart';

class SkillsLocalizationsDe extends SkillsLocalizations {
  const SkillsLocalizationsDe();

  @override
  String get chainTitle => 'Skillskette';

  @override
  String get chainSubtitle =>
      'Deine Skillskette. Tippe einen Skill an, um die Anleitung zu öffnen.';

  @override
  String get chainEmergencySubtitle =>
      'Deine Skillskette. Tippe einen Skill an, um die Anleitung zu öffnen:';

  @override
  String get crisisCategoryTitle => 'Hochstress-Skills (> 70%)';

  @override
  String get crisisCategorySubtitle =>
      'Schnelle körperliche & sensorische Regulation bei Hochspannung';

  @override
  String get stressToleranceCategoryTitle => 'Krisenbewältigung';

  @override
  String get stressToleranceCategorySubtitle =>
      'Stresstoleranz, Erdung, Orientierung und Problemlösung';

  @override
  String get emotionCategoryTitle => 'Gefühlsregulation';

  @override
  String get emotionCategorySubtitle =>
      'Emotionen verstehen, versorgen und verändern';

  @override
  String get mindfulnessCategoryTitle => 'Achtsamkeitsübungen';

  @override
  String get mindfulnessCategorySubtitle =>
      'Steigert Präsenz, Konzentration und Selbstwahrnehmung.';

  @override
  String get emptyCategory =>
      'Keine Skills in dieser Kategorie aktiv. Klicke auf [+], um Skills hinzuzufügen.';

  @override
  String get customBadge => 'Eigener Skill';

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
      'Empfehlung: Nutze Slot 1–3 für Stresstoleranz (Spannung > 70%) und Slot 4 für den Umgang mit Gefühlen.';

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
  String get createCustomButton => 'Eigenen Skill erstellen';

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
    'paced_breathing' => 'Atemübung',
    'wallsits' => 'Körperliche Aktivität',
    'distraction_math' => 'Ablenkung',
    'stop_skill' => 'STOP-Skill',
    'pmr' => 'Progressive Muskelentspannung',
    'grounding_54321' => '5-4-3-2-1',
    'improve_moment' => 'Den Augenblick verbessern',
    'what_makes_difference' => 'Vorsicht Falle („Was macht den Unterschied?“)',
    'pros_cons' => 'Pro-Contra-Liste',
    'problem_solution_analysis' => 'Problem- und Lösungsanalyse',
    'opposite_action' => 'Entgegengesetztes Handeln',
    'check_facts' => 'Fakten prüfen',
    'emotion_wave' => 'Emotionssurfen',
    'radical_acceptance' => 'Radikale Akzeptanz',
    'willingness' => 'Innere Bereitschaft',
    'half_smile' => 'Leichtes Lächeln',
    'four_steps_new_way' => 'Vier Schritte zum neuen Weg',
    'positive_events' => 'Positive Erlebnisse aufbauen',
    'wise_mind' => 'Wise Mind',
    'connection_tether' => 'Verbundenheit spüren (Unsichtbares Band)',
    'just_notice' => 'Wahrnehmen ohne Worte',
    'describe_facts' => 'Beschreiben statt Bewerten',
    'one_mindfully' => 'Eins nach dem anderen',
    'bodyscan' => 'Bodyscan / Körperreise',
    'breath_awareness' => 'Atembeobachtung',
    'leaves_on_stream' => 'Gedanken auf Blättern im Fluss',
    _ => id,
  };

  @override
  String skillDescription(String id) => switch (id) {
    'sensory_stimuli' =>
      'Organbezogene Reize (Kälte, Schärfe, Geruch, Taktil, Akustik) zum Abbau von Hochspannung und Dissoziation.',
    'paced_breathing' =>
      '3s Einatmen, 1s Pause, 5s Ausatmen, 1s Pause. Beruhigt das autonome Nervensystem.',
    'wallsits' =>
      'Intensive Bewegung (Heißer Stuhl, Seilspringen, Sprinten, Liegestütze, Kniebeugen) zum raschen Abbau von Hochspannung.',
    'distraction_math' =>
      'Zufällige Ablenkungsübungen (Rechenketten, Wortfindung, Mini-Laufspiel).',
    'stop_skill' =>
      'Folge den folgenden Schritten.',
    'pmr' =>
      'Gezieltes Anspannen einzelner Muskelgruppen (5s) gefolgt von bewussten lockerlassen (15s).',
    'grounding_54321' =>
      'Orientierung im Hier und Jetzt: 5 Dinge sehen, 4 hören, 3 fühlen, 2 riechen, 1 schmecken.',
    'improve_moment' =>
      'Vorstellungskraft, Sinngebung, Entspannung, Auszeit, Ermutigung, Eins nach dem anderen und Gebet/Meditation.',
    'what_makes_difference' =>
      'Gegenwart („Heute“) und Vergangenheit („Damals“) gezielt vergleichen, um alte emotionale Netzwerke zu erkennen.',
    'pros_cons' =>
      'Vor- und Nachteile von Problemverhalten gegenüber Skillsanwendung (kurz- und langfristig) abwägen.',
    'problem_solution_analysis' =>
      'Probleme konkretisieren, Ziele formulieren, Lösungen sammeln und die realistischste umsetzen.',
    'opposite_action' =>
      'Statt dem dysfunktionalen Handlungsimpuls des Gefühls (Angst, Scham, Wut, Trauer) bewusst das genaue Gegenteil tun.',
    'check_facts' =>
      'Tatsächliche Situation von automatischen Interpretationen und Bewertungen trennen.',
    'emotion_wave' =>
      'Ein Gefühl wie eine Meereswelle im Körper spüren, ohne es zu verstärken oder zu bekämpfen, bis es abebbt.',
    'radical_acceptance' =>
      'Die Realität so annehmen, wie sie im Moment ist.',
    'willingness' =>
      'Wach und offen für das Notwendige sein, auf Wise Mind hören und nicht mit dem Kopf durch die Wand gehen (Willing Hands).',
    'half_smile' =>
      'Gesichtsmuskeln entspannen und ein mildes, inneres Lächeln einnehmen.',
    'four_steps_new_way' =>
      'Wise Mind aktivieren, Bestandsaufnahme machen, an den neuen Weg denken und Wise Mind um Rat fragen.',
    'positive_events' =>
      'Täglich kleine, machbare angenehme Aktivitäten zur Stärkung der Resilienz einbauen.',
    'wise_mind' =>
      'Die Schnittmenge aus rationalem Verstandesgeist und emotionalem Gefühlsgeist in der Mitte finden.',
    'connection_tether' =>
      'Ein inneres Band zu geliebten Menschen oder unterstützenden Bezugspersonen visualisieren.',
    'just_notice' =>
      'Sinnesreize registrieren, ohne inneren Kommentar, ohne Sprache und ohne jede Bewertung.',
    'describe_facts' =>
      'Tatsachen sprachlich formulieren, statt zu interpretieren.',
    'one_mindfully' =>
      'Volle Präsenz und Konzentration für eine Handlung nach der Anderen.',
    'bodyscan' =>
      'Achtsames Erkunden des Körpers von den Fußsohlen bis zum Kopf.',
    'breath_awareness' =>
      'Den natürlichen Atemfluss im Körper begleiten und Atemzüge von 1 bis 10 zählen.',
    'leaves_on_stream' =>
      'Belastende Gedanken auf herabfallende Herbstblätter setzen und ruhig im Wasser flussabwärts treiben lassen.',
    _ => '',
  };

  @override
  String senseTitle(String id) => switch (id) {
    'eispack' => 'Eispack',
    'igelball' => 'Igelball',
    'kaltes_wasser' => 'Kaltes Wasser über Unterarme',
    'gummiband' => 'Akupressur-Ring / Gummiband',
    'center_shock' => 'Saures Kaugummi',
    'chillibonbon' => 'Chillibonbon / Scharfe Sauce',
    'zitrone' => 'In frische Zitrone beißen',
    'fishermans' => 'Starkes Minzbonbon',
    'ammoniak' => 'Ammoniak-Riechstäbchen',
    'japanisches_oel' => 'Japanisches Heilpflanzenöl',
    'lavendel' => 'Lavendelöl',
    'knackfolie' => 'Knackfolie / Luftpolsterfolie',
    'signalton' => 'Schriller Ton',
    'meeresrauschen' => 'Naturklänge & Weißes Rauschen',
    'augenbewegung' => 'Rhythmische Augenbewegungen',
    'optische_muster' => 'Kaleidoskop & Kontrastmuster',
    'heisser_stuhl' => 'Heißer Stuhl / Wallsits',
    'seilspringen' => 'Seilspringen',
    'stelle_sprinten' => 'Auf der Stelle sprinten',
    'liegestuetze' => 'Liegestütze',
    'kniebeugen' => 'Kniebeugen',
    'tennisball' => 'Tennisball an der Wand',
    'tanzen' => 'Tanzen zu Musik',
    _ => id,
  };

  @override
  String senseDescription(String id) => switch (id) {
    'eispack' =>
      'Kältepackung auflegen oder Gesicht in kaltes Wasser tauchen.',
    'igelball' =>
      'Einen Igelball mit beiden Händen so fest wie aushaltbar zusammendrücken oder unter den Fußsohlen abrollen.',
    'kaltes_wasser' =>
      'Den Wasserhahn eiskalt aufdrehen und für 30 bis 60 Sekunden beide Unterarme und Handgelenke abwechselnd darunter halten.',
    'gummiband' =>
      'Einen Akupressur-Ring intensiv über die Finger rollen oder ein Gummiband am Handgelenk schnalzen lassen.',
    'center_shock' =>
      'Ein saures Kaugummi oder saure Brausebonbons zerkauen.',
    'chillibonbon' =>
      'Einen Tropfen scharfe Sauce oder ein Chillibonbon auf die Zunge geben.',
    'zitrone' =>
      'In eine frisch aufgeschnittene Zitrone beißen.',
    'fishermans' =>
      'Ein Eukalyptus-Bonbon langsam auflösen und die Kühle beim Einatmen spüren.',
    'ammoniak' =>
      'Ein Riechstäbchen knicken und vorsichtig daran schnuppern. Nicht direkt an die Schleimhäute führen.',
    'japanisches_oel' =>
      'Einen Tropfen Minzöl auf die Handflächen verreiben und mit den Händen vor dem Gesicht tief einatmen.',
    'lavendel' =>
      'Herbes, intensives Lavendelöl einatmen.',
    'knackfolie' =>
      'Luftpolsterfolie mit Daumen und Zeigefinger zerdrücken.',
    'signalton' =>
      'Eine Handglocke, Klangschale oder einen kurzen klaren Weckton anhören und dem Ausklingen der Schwingung bis zur völligen Stille folgen.',
    'meeresrauschen' =>
      'Intensives Meeresrauschen, Gewitter oder weißes Rauschen über Kopfhörer abspielen, um äußere Reizüberflutung abzuschirmen.',
    'augenbewegung' =>
      'Den Blick (ohne den Kopf zu bewegen) rhythmisch von links nach rechts oder von einer Ecke der Zimmerdecke zur anderen lenken.',
    'optische_muster' =>
      'Komplexe geometrische Mandalas oder fließende Kaleidoskop-Muster betrachten und die geometrischen Symmetrien nachverfolgen.',
    'heisser_stuhl' =>
      'Rücken flach an die Wand, Knie im 90-Grad-Winkel beugen und halten. Starker Muskelreiz in den Oberschenkeln baut Hochspannung ab.',
    'seilspringen' =>
      '1–2 Minuten zügig Seil springen (oder ohne Seil auf den Fußballen federn), um Stressenergie sofort körperlich abzubauen.',
    'stelle_sprinten' =>
      '30 Sekunden so schnell wie möglich auf der Stelle sprinten und die Knie hochziehen. Aktiviert große Muskelgruppen.',
    'liegestuetze' =>
      'Klassische Liegestütze oder auf den Knien bzw. gegen die Wand. Spüre bewusst Kraft und Körperspannung.',
    'kniebeugen' =>
      'Zügige oder tief gehaltene Kniebeugen ausführen. Kräftigt die Beinmuskulatur und bringt die Aufmerksamkeit zurück in den Körper.',
    'tennisball' =>
      'Mit dem Rücken an die Wand lehnen, Füße im rechten Winkel, einen Tennisball hinter den Rücken legen und auf und ab rollen.',
    'tanzen' =>
      'Zu rhythmischer, energiegeladener Musik (z. B. Flamenco oder deinem Lieblingssong) intensiv tanzen und dich bewegen.',
    _ => '',
  };

  @override
  String? senseSafetyWarning(String id) => switch (id) {
    'eispack' =>
      'Wichtig: Kältepack nie oder nur vorsichtig ohne Tuch direkt auf die Haut auflegen, um Frostbrand zu vermeiden!',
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
    'aktivität' => 'Bewegung',
    _ => 'Alle Sinne',
  };

  @override
  String get timerStartLabel => 'Timer starten';

  @override
  String get addCustomSubSkillButton => 'Eigene Option hinzufügen';

  @override
  String get customSubSkillTitleLabel => 'Titel';

  @override
  String get customSubSkillDescLabel => 'Kurze Beschreibung';

  @override
  String get customSubSkillCategoryLabel => 'Sinn / Bereich';

  @override
  String get customSubSkillTimerLabel => 'Timer in Sekunden (optional)';

  @override
  String categoryBadge(SkillCategory category) => switch (category) {
    SkillCategory.crisis => 'Hochstress (> 70%)',
    SkillCategory.stressTolerance => 'Krisenbewältigung',
    SkillCategory.emotion => 'Gefühlsregulation',
    SkillCategory.mindfulness => 'Achtsamkeitsübung',
  };

  @override
  String get pacedBreathingRhythm =>
      'Atemrhythmus: 3s Ein - 1s Halten - 5s Aus - 1s Pause';

  @override
  String get pacedInhale => 'Einatmen...\n(3 Sek.)';

  @override
  String get pacedHold => 'Halten...\n(1 Sek.)';

  @override
  String get pacedExhale => 'Ausatmen...\n(5 Sek.)';

  @override
  String get pacedPause => 'Atempause...\n(1 Sek.)';

  @override
  String get pacedReady => 'Bereit\nzum Atmen';

  @override
  String get pacedStart => 'Atemrhythmus starten';

  @override
  String get pacedStop => 'Atemkreis pausieren';

  @override
  String get pacedVagusNote =>
      'Verlängertes Ausatmen senkt Puls und Blutdruck.';

  @override
  String get wallsitsInstructionsTitle => 'Anleitung:';

  @override
  String get wallsitsInstructions =>
      '1. Stelle dich mit dem Rücken flach an eine freie Wand.\n'
      '2. Rutsche nach unten, bis deine Oberschenkel waagerecht sind (Knie im 90°-Winkel).\n'
      '3. Lasse die Arme locker hängen (nicht auf den Oberschenkeln abstützen!).\n'
      '4. Halte die Position und richte deine gesamte Aufmerksamkeit auf das Muskelbrennen in den Oberschenkeln.';

  @override
  String wallsitsRemaining(int sec) => '$sec Sekunden';

  @override
  String get wallsitsGoal => 'Ziel: 60 Sekunden';

  @override
  String get wallsitsStart => 'Timer starten (60s)';

  @override
  String get wallsitsStop => 'Timer stoppen';

  @override
  String get mathNote =>
      'Rechenaufgaben fordern das Arbeitsgedächtnis und lenken von emotionalen Katastrophengedanken ab.';

  @override
  String get distractionMathModeTitle => 'Rechenkette';

  @override
  String distractionMathRule(int sub) => 'Regel: − $sub, dann × 2 (endlos im Kopf fortführen)';

  @override
  String get distractionWordsModeTitle => 'Wortfindung';

  @override
  String distractionWordsPrompt(String letter, String category) =>
      'Finde im Kopf so viele Wörter wie möglich mit „$letter“ aus der Kategorie: $category';

  @override
  String get distractionWordLetters => 'ABDEFGHIJKLMNOPQRSTUVWZ';

  @override
  List<String> get distractionWordCategories => const [
    'Weibliche Vornamen',
    'Tiere',
    'Städte & Länder',
    'Lebensmittel & Früchte',
    'Berufe',
    'Pflanzen & Bäume',
    'Gegenstände im Haushalt',
  ];

  @override
  String get distractionGameModeTitle => 'Mini-Laufspiel';

  @override
  String get distractionGameHint => 'Tippe auf das Spielfeld zum Springen!';

  @override
  String get distractionGameStart => 'Spiel starten';

  @override
  String distractionGameScore(int score) => 'Punkte: $score';

  @override
  String distractionGameBest(int best) => 'Allzeit-Rekord: $best';

  @override
  String distractionGameOver(int score) => 'Vorbei! Punkte: $score. Tippen zum Neustart';

  @override
  List<(String, String)> get stopSteps => const [
    (
      'S = Stop',
      'Sage laut oder innerlich „STOP!“. Tritt innerlich einen Schritt zurück und handle nicht impulsiv.',
    ),
    (
      'T = Teste deine Anspannung',
      'Wie hoch ist deine Anspannung (0–100 %)? Über 70 %: erst rasch wirksame Hochstress-Skills anwenden (starke Sinnesreize, Atmung, Bewegung). Unter 70 %: weiter.',
    ),
    (
      'O = Offen für Wise Mind',
      'Lege deine Hand dorthin, wo du Wise Mind spürst. Entspanne offene Hände und Kiefer, lächle sanft. Atme 10× langsam ein („Wise“) und aus („Mind“).',
    ),
    (
      'P = Prüfe deine Netzwerke',
      'Was fühlst du? Welche Gefühlsnetzwerke sind aktiv (z. B. Trauma-, Verlassenheits- oder Demütigungsnetzwerk)? Falls altes Netzwerk aktiv: „Was macht den Unterschied?“ / Reality Check. Sonst Gefühle & Bedürfnisse benennen („Ja, das ist jetzt gerade so.“).',
    ),
    (
      'Frage Wise Mind',
      '„Was brauche ich gerade? Was ist jetzt ein stimmiger, umsichtiger Schritt?“',
    ),
  ];

  @override
  String get pmrTenseTitle => 'Anspannen!';

  @override
  String get pmrReleaseTitle => 'Entspannen...';

  @override
  String get pmrReadyTitle => 'Bereit machen für PMR';

  @override
  String pmrTenseDetail(int sec) =>
      'Balle beide Hände zu Fäusten und ziehe die Schultern hoch zu den Ohren. Halte die Anspannung noch $sec Sekunden!';

  @override
  String pmrReleaseDetail(int sec) =>
      'Lass schlagartig alles locker und achte auf die Empfindungen. Noch $sec Sekunden nachspüren.';

  @override
  String get pmrReadyDetail =>
      '5 Sekunden maximale Anspannung, gefolgt von 15 Sekunden Entspannung.';

  @override
  String get pmrStartButton => 'Übung starten';

  @override
  String get groundingPrompt =>
      'Tippe jede Stufe an, sobald du sie im Raum bewusst wahrgenommen hast:';

  @override
  List<(String, String)> get groundingItems => const [
    ('5 Dinge, die du siehst', '5 sichtbare Gegenstände.'),
    ('4 Dinge, die du hörst', 'Autos, Vögel, Musik, Stimmen, Wind.'),
    ('3 Dinge, die du spürst', 'Kleidung, Stuhl, Boden, Luftzug.'),
    ('2 Dinge, die du riechst', 'Handcreme, Kaffee, Parfum, frische Luft.'),
    ('1 Ding, das du schmeckst', 'Kaugummi, Wasser oder Speichel.'),
  ];

  @override
  List<(String, String)> get improveFacets => const [
    (
      'Vorstellungskraft',
      'Schöne Erfahrungen vorstellen, Fantasiereisen unternehmen, zu einem sicheren Ort reisen, Reiseführer oder Souvenirfotos ansehen.',
    ),
    (
      'Sinngebung',
      'Auch in unangenehmen Situationen nach dem tieferen Sinn suchen. Jeder gemeisterte Moment macht stärker; konzentriere dich auf positive Aspekte.',
    ),
    (
      'Entspannung',
      'Entspannte und aufrechte Haltung einnehmen, Handflächen nach oben drehen, Gesichtsmuskeln entspannen, leicht lächeln und auf die Atmung achten (auch im Gehen).',
    ),
    (
      'Auszeit',
      'Den Tag für begrenzte Zeit unterbrechen: Wecker auf 10 Minuten stellen, eine Tasse Tee zubereiten und sanfte Musik einschalten.',
    ),
    (
      'Ermutigung',
      'Sich selbst Mut zusprechen: „Ich schaffe das! Ich habe ähnliche oder schlimmere Situationen geschafft, es wird nicht ewig dauern, ich werde mein Bestes geben.“',
    ),
    (
      'Eins nach dem anderen',
      'Die gesamte Aufmerksamkeit auf diesen einen Augenblick fokussieren und ihn mit allen Sinnen wahrnehmen.',
    ),
    (
      'Gebet / Meditation',
      'Das Herz für eine höhere Kraft, größere Weisheit oder Gott öffnen, um Kraft und Stärke bitten und darauf vertrauen.',
    ),
  ];

  @override
  String get oppositePrompt => 'Welche Emotion spürst du gerade?';

  @override
  Map<String, (String, String, String)> get oppositeEmotions => const {
    'angst': (
      'Angst / Panik',
      'Handlungsimpuls: Vermeidung, Flucht, Rückzug.',
      'Entgegengesetzte Handlung:\n• Bleibe in der Situation, bis die Angst sinkt.\n• Kopf hoch, Schultern zurück, offene Körperhaltung.',
    ),
    'wut': (
      'Wut / Ärger',
      'Handlungsimpuls: Angriff, laut werden, Vorwürfe machen, Türen schlagen.',
      'Entgegengesetzte Handlung:\n• Gehe freundlich auf Distanz.\n• Senke bewusst die Stimmlage und sprich leise.\n• Öffne deine Hände, entspanne den Körper.',
    ),
    'scham': (
      'Scham / Schuld',
      'Handlungsimpuls: Verstecken, Blickkontakt meiden, sich unsichtbar machen.',
      'Entgegengesetzte Handlung:\n• Richte den Blick nach oben und halte Blickkontakt.\n• Wenn unberechtigte Scham: Tue das, wofür du dich schämst.',
    ),
    'trauer': (
      'Trauer / Depression',
      'Handlungsimpuls: Im Bett bleiben, Dunkelheit, Isolation.',
      'Entgegengesetzte Handlung:\n• Zieh die Vorhänge auf, mach Licht an.\n• Treff dich mit jemandem oder geh nach draußen spazieren.',
    ),
  };

  @override
  List<String> get checkFactsSteps => const [
    '1. Was ist das auslösende Ereignis? (Nur was eine Kamera aufzeichnen könnte, ohne Interpretationen)',
    '2. Welche Gedanken und Bewertungen füge ich automatisch hinzu? („Er hasst mich“, „Ich versage immer“)',
    '3. Passt die Intensität meines Gefühls zu den objektiven Fakten?',
    '4. Was ist das Schlimmste, was realistisch passieren kann, und wie kann ich damit umgehen?',
  ];

  @override
  String get emotionWaveNote =>
      'Gefühle halten in dieser Intensität nur etwa 60 bis 90 Sekunden an, wenn wir es wie eine Welle durch den Körper rollen lassen, ohne es durch neue Gedanken zu füttern.';

  @override
  String emotionWaveRemaining(int sec) => '$sec Sekunden';

  @override
  String get emotionWave90s => '90 Sekunden';

  @override
  String get emotionWaveStart => 'Welle reiten';

  @override
  String get emotionWaveStop => 'Surfen beenden';

  @override
  String get radicalAcceptanceFormulaTitle => 'Grundhaltung:';

  @override
  String get radicalAcceptanceFormula => '„Und so ist das jetzt gerade.“';

  @override
  String get radicalAcceptanceDetail =>
      'Radikale Akzeptanz beschreibt eine durch und durch annehmende Haltung gegenüber unabänderlichen Dingen, einschließlich der eigenen Emotionen, Gedanken und Wünsche.\n'
      'Sie bedeutet nicht, dass du die Situation gutheißt oder aufgibst, sondern dass du sinnlose Kämpfe gegen unveränderliche Tatsachen beendest, um wieder handlungsfähig zu werden.';

  @override
  String get willingHandsTitle => 'Innere Bereitschaft (Willing Hands)';

  @override
  String get willingHandsDetail =>
      'Annehmende Zugewandtheit zum Leben: wach und offen sein, das tun, was gerade notwendig und möglich ist, und auf Wise Mind hören, statt „mit dem Kopf durch die Wand“.\nKörperanker: Lege die Unterarme locker ab, öffne beide Handflächen nach oben und lass die Schultern sinken.';

  @override
  String get halfSmileTitle => 'Leichtes Lächeln';

  @override
  String get halfSmileDetail =>
      'Entspanne Stirn, Kinn, Nacken und Schultern (kurz anspannen und lockerlassen). Hebe die Mundwinkel leicht an, damit ein mildes Lächeln entsteht, das von außen kaum sichtbar, von innen jedoch deutlich spürbar ist.';

  @override
  List<(String, String)> get halfSmileSituations => const [
    (
      'Beim Erwachen am Morgen',
      'Ein Erinnerungssymbol (z. B. das Wort „Lächeln“) an Wand oder Decke anbringen. Vor dem Aufstehen 3× sanft ein- und ausatmen und leicht lächeln.',
    ),
    (
      'In freien Augenblicken',
      'Wo immer du sitzt oder stehst: Etwas Beruhigendes anschauen (ein Blatt, ein Bild), 3× still ein- und ausatmen und sanft lächeln.',
    ),
    (
      'Bei Gereiztheit',
      'Wenn du Gereiztheit bemerkst: ruhig ein- und ausatmen und das sanfte Lächeln für 3 Atemzüge beibehalten.',
    ),
    (
      'Bei Achtsamkeitsübungen',
      'Versuche, bei allen Achtsamkeitsübungen leicht zu lächeln.',
    ),
  ];

  @override
  String get whatMakesDifferenceIntro =>
      'Prüfe bewusst, was heute anders ist als damals ("Ist ein altes Gefühlsnetzwerk aktiv?"). Welche Unterschiede gibt es in diesen Bereichen?';

  @override
  String get whatMakesDifferenceTodayHeader => 'Bereich';

  @override
  String get whatMakesDifferenceThenHeader => 'Frage zum Unterschied (Heute vs. Damals)';

  @override
  List<(String, String)> get whatMakesDifferencePairs => const [
    (
      'Handlungsspielraum',
      'Welche Unterschiede gibt es heute bei deinen Handlungsmöglichkeiten und Reaktionsweisen (z. B. Grenzen setzen, gehen, Nein sagen)?',
    ),
    (
      'Umgebung',
      'Welche Unterschiede gibt es in deiner heutigen äußeren Umgebung im Vergleich zu damals (Ort, Sicherheit, Rückzugsmöglichkeiten)?',
    ),
    (
      'Soziale Bedingungen',
      'Welche Unterschiede gibt es bei den sozialen Bedingungen und den Menschen um dich herum?',
    ),
    (
      'Mentale Ressourcen',
      'Welche Unterschiede gibt es bei deinen heutigen mentalen Ressourcen, deinem Wissen, deiner Erfahrung und deinen Skills?',
    ),
    (
      'Verfügbare Hilfe',
      'Welche Unterschiede gibt es bei der heute verfügbaren Hilfe und Unterstützung (z. B. Bezugspersonen, Therapie, Notfallkontakte)?',
    ),
  ];

  @override
  String get prosConsProblemHeader => 'Problemverhalten';

  @override
  String get prosConsSkillsHeader => 'Skillsanwendung';

  @override
  String get prosConsProsLabel => 'Vorteile (Pro)';

  @override
  String get prosConsConsLabel => 'Nachteile (Contra)';

  @override
  String get prosConsShortTermLabel => 'Kurzfristig';

  @override
  String get prosConsLongTermLabel => 'Langfristig';

  @override
  String get prosConsEmptyHint => 'Eigene Punkte eintragen …';

  @override
  List<(String, String)> get problemSolutionSteps => const [
    (
      'Schritt 1: Problem konkret beschreiben',
      'Beschreibe das Problem möglichst genau und sachlich (z. B. „Ich schaffe das Arbeitspensum nicht…“ statt pauschaler Bewertungen).',
    ),
    (
      'Schritt 2: Konkretes Ziel formulieren',
      'Wie sähe die Situation aus, wenn das Problem gelöst wäre? Formuliere ein konkretes, beobachtbares Ziel.',
    ),
    (
      'Schritt 3: Reihenfolge festlegen',
      'Entscheide, welches Problem du zuerst angehst: existenzielle Prioritäten zuerst, oder ein einfacheres Problem für schnelle Erleichterung.',
    ),
    (
      'Schritt 4: Lösungsmöglichkeiten sammeln',
      'Sammle zunächst viele Ideen und ergänze realistische Handlungsoptionen.',
    ),
    (
      'Schritt 5: Beste Lösung auswählen',
      'Wähle die realistischste Lösung, die in deiner Hand liegt, zeitnah umsetzbar ist und dich dem Ziel näherbringt.',
    ),
    (
      'Schritt 6: Nächste Schritte planen',
      'Plane mit „Der alte und der neue Weg“: Welche inneren/äußeren Hindernisse könnten auftreten, und wer oder was unterstützt dich?',
    ),
  ];

  @override
  List<(String, String)> get fourStepsNewWay => const [
    (
      'Schritt 1: Wise Mind',
      'Lege deine Hand dorthin, wo du Wise Mind am besten spürst. Entspanne offene Hände und Kiefermuskeln, lächle sanft. Atme 10× langsam ein („Wise“) und aus („Mind“).',
    ),
    (
      'Schritt 2: Kurze Bestandsaufnahme',
      'Beobachte und beschreibe ohne Bewertung: Wie geht es mir gerade? Welche Gefühle und welche Gedanken sind da?',
    ),
    (
      'Schritt 3: An den neuen Weg denken',
      'Wo möchte ich langfristig hin? Was sind meine Ziele? Wie sieht ein sinnerfülltes Leben aus? Öffne dich für einen Ratschlag von Wise Mind.',
    ),
    (
      'Schritt 4: Wise Mind um Rat fragen',
      '„Was brauche ich gerade? Wie kann ich jetzt umsichtig handeln, um einen Schritt auf dem neuen Weg zu gehen?“',
    ),
  ];

  @override
  String get oldWayTitle => 'Alter Weg';

  @override
  String get oldWayDetail =>
      'Selbstschädigung, Suchtmittel, Isolation, Schuldzuweisung.';

  @override
  String get newWayTitle => 'Neuer Weg';

  @override
  String get newWayDetail =>
      'Skills anwenden, Selbstachtung, langfristige Lebensziele.';

  @override
  String get positiveEventsTitle =>
      'Ideen für kleine angenehme Momente:';

  @override
  List<String> get positiveEventsSuggestions => const [
    'Eine heiße Tasse Tee oder Kakao kochen und langsam trinken.',
    'Frische Luft bei einem Spaziergang ins Gesicht wehen lassen.',
    'Drei Lieblingslieder über Kopfhörer anhören.',
    'Hände mit gut duftender Creme eincremen und massieren.',
    'Ein warmes Bad oder eine heiße Dusche genießen.',
    'Eine Comfort-Serie anschauen.',
  ];

  @override
  String get wiseMindNote =>
      'Der Weise Geist ist die innere Mitte: Die Integration aus Verstandesgeist (Logik, Fakten) und Gefühlsgeist (Emotionen, Wünsche).';

  @override
  String get wiseMindImpulseTitle => 'Zentrierungs-Impuls:';

  @override
  String get wiseMindImpulse =>
      '„Atme tief in den Bauchraum. Verweile kurz in der Pause nach dem Ausatmen und frage dich: Was rät mir mein Wise Mind?“';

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
      '2. Denke an einen Menschen (oder ein Haustier), der dir wohlgesonnen ist: Eine Freundin, Haustier, Partner oder ein Familienmitglied.\n'
      '3. Stelle dir ein feines, leuchtendes Band vor, das von deinem Herzen direkt zu dieser Person führt.\n'
      '4. Spüre: Diese Verbindung reißt nicht ab, nur weil ihr gerade räumlich getrennt seid. Du bist nicht allein.';

  @override
  String get justNoticeNote =>
      'Registriere reine Sinneswahrnehmungen, ohne sie mit Wertungen zu versehen. Keine Beschreibungen, keine Urteile.';

  @override
  String get justNotice2Min => '2 Minuten anwesend sein';

  @override
  String justNoticeSeconds(int sec) => '$sec Sekunden';

  @override
  String get justNoticeStart => 'Starten';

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
      '„Er hasst mich.“',
      'Tatsache (beschreibend)',
      '„Er hat heute die Stirn gerunzelt.“',
    ),
  ];

  @override
  String get oneMindfullyNote =>
      'Tue etwas mit ungeteilter Aufmerksamkeit. Wenn deine Gedanken abschweifen: bemerke es freundlich und kehre zum gegenwärtigen Moment zurück.';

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
      '2. Unterschenkel & Waden',
      'Spüre das Gewicht der Beine, den Kontakt zur Unterlage und die Muskeln der Waden.',
    ),
    (
      '3. Oberschenkel & Becken',
      'Lass die Oberschenkel schwer werden. Löse jede Anspannung im Beckenbereich.',
    ),
    (
      '4. Bauchraum & Rücken',
      'Spüre das sanfte Heben und Senken der Bauchdecke und die Auflagefläche des Rückens.',
    ),
    (
      '5. Brust & Herzraum',
      'Den Brustkorb weiten, Raum für jeden Atemzug schaffen.',
    ),
    (
      '6. Hände & Finger',
      'Spüre die Handflächen und die Fingerspitzen. Wärme, Kribbeln oder Ruhe wahrnehmen.',
    ),
    (
      '7. Arme & Schultern',
      'Unterarme und Oberarme schwer werden lassen, die Schultern bewusst sinken lassen.',
    ),
    (
      '8. Nacken, Kiefer & Gesicht',
      'Löse die Zähne voneinander. Lass die Zunge locker am Gaumen ruhen. Glätte die Stirn.',
    ),
  ];

  @override
  String get bodyscanBack => 'Zurück';

  @override
  String get bodyscanNext => 'Weiter zum nächsten Bereich';

  @override
  String get breathAwarenessNote =>
      'Beobachte den Atem. Zähle nach jeder Ausatmung: 1, 2, ... bis 20. Wenn du abgelenkt wirst, beginne wieder bei 1.';

  @override
  String get leavesOnStreamNote =>
      'Stelle dir einen ruhig dahinfließenden Bach im Wald vor. Wann immer ein Gedanke auftaucht, setze ihn auf ein herabfallendes Blatt und schaue zu, wie er flussabwärts treibt.';

  @override
  String get leavesOnStreamHint => 'Belastenden Gedanken eingeben...';

  @override
  List<String> get pmrBodyParts => const [
    '1. Hände & Unterarme (Fäuste fest ballen)',
    '2. Oberarme & Bizeps (anwinkeln & anspannen)',
    '3. Gesicht & Kiefer (Zähne aufeinander, Stirn runzeln)',
    '4. Nacken & Schultern (Schultern zu den Ohren ziehen)',
    '5. Bauchraum (Bauchdecke fest anspannen)',
    '6. Oberschenkel & Gesäß (fest anspannen)',
    '7. Waden & Füße (Zehen ankrallen oder anziehen)',
  ];

  @override
  List<String> get radicalAcceptanceStatements => const [
    '„... und es kann sein, dass sich das nicht ändern lässt.“',
    '„Es ist, wie es ist.“',
    '„Ich kann die Vergangenheit nicht ungeschehen machen.“',
    '„Die Realität ist im Moment genau so.“',
    '„Ich kämpfe jetzt nicht gegen die Wirklichkeit an.“',
    '„Schmerz gehört zum Leben, Leiden entsteht aus Widerstand.“',
  ];

  @override
  String get oppositeActionTitle => 'Entgegengesetzte Handlung';

  @override
  String get actionUrgeTitle => 'Handlungsdrang';

  @override
  String get backToEmotions => 'Zurück zur Übersicht';

  @override
  String get breathTapCircleHint => 'Kreis antippen zum Weiterzählen';

  @override
  String get editCustomTitle => 'Skill bearbeiten';

  @override
  String get customSaveAction => 'Speichern';

  @override
  String customEditedSnackbar(String name) => 'Skill „$name“ gespeichert.';

  @override
  String mathStartBoxTitle(int val) => 'Startzahl: $val';

  @override
  String get mathStartBoxInstruction => 'Merke dir diese Startzahl.';

  @override
  String get mathStep1BoxTitle => '– 3';

  @override
  String get mathStep1BoxInstruction => '3 abziehen';

  @override
  String get mathStep2BoxTitle => '× 2';

  @override
  String get mathStep2BoxInstruction => 'Mit 2 multiplizieren';

  @override
  String get mathCycleRepeatInstruction =>
      'Wiederhole den Kreislauf im Kopf: – 3, dann × 2, dann – 3, dann × 2 ...';

  @override
  String get mathNewStartNumberButton => 'Neue Startzahl';

  @override
  String get leavesEmptyPrompt =>
      'Schreibe einen Gedanken oben hinein,\num ihn auf ein Blatt im Fluss zu setzen.';

  @override
  String get pmrNextGroup => 'Nächste Gruppe';

  @override
  String get pmrBodyPartsTitle => 'Muskelgruppen in Reihenfolge:';

  @override
  String get radicalAcceptanceStatementsTitle =>
      'Beispielsätze zur radikalen Akzeptanz:';

  @override
  String sensoryShowAll(int count) => 'Alle anzeigen ($count)';

  @override
  String get sensoryShowFavoritesOnly => 'Nur Favoriten anzeigen';

  @override
  String get sensoryNoFavorites =>
      'Noch keine favorisierten Sinnesreize in dieser Kategorie.';
}
