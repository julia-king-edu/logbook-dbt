import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import '../models/skill_models.dart';

class SenseItem {
  const SenseItem({
    required this.id,
    required this.sense,
    required this.title,
    required this.description,
    required this.icon,
    this.safetyWarning,
    this.timerSeconds,
  });

  final String id;
  final String sense; // 'spüren', 'schmecken', 'riechen', 'hören', 'sehen'
  final String title;
  final String description;
  final IconData icon;
  final String? safetyWarning;
  final int? timerSeconds;

  String localizedTitle(AppLocalizations l10n) => l10n.skills.senseTitle(id);
  String localizedDescription(AppLocalizations l10n) =>
      l10n.skills.senseDescription(id);
  String? localizedSafetyWarning(AppLocalizations l10n) =>
      l10n.skills.senseSafetyWarning(id);
}

class PredefinedSkills {
  static const List<SenseItem> sensoryStimuliItems = [
    // Spüren
    SenseItem(
      id: 'eispack',
      sense: 'spüren',
      title: 'Eispack / Kälte-Tauchbad',
      description:
          'Kältepackung auf Wangen und Augenpartie legen oder Gesicht in kaltes Wasser tauchen. Löst den physiologischen Tauchreflex aus und bremst den Herzschlag.',
      icon: Icons.ac_unit_rounded,
      safetyWarning:
          'Wichtig: Kältepack nie ohne Tuch direkt auf die Haut auflegen, um Frostbrand/Erfrierungen zu vermeiden! Bei Herzerkrankungen vorab ärztlich abklären.',
      timerSeconds: 45,
    ),
    SenseItem(
      id: 'igelball',
      sense: 'spüren',
      title: 'Igelball / Noppenball',
      description:
          'Einen Igelball mit beiden Händen so fest wie möglich zusammendrücken oder unter den Fußsohlen abrollen.',
      icon: Icons.radio_button_checked_rounded,
    ),
    SenseItem(
      id: 'kaltes_wasser',
      sense: 'spüren',
      title: 'Kaltes Wasser über Unterarme',
      description:
          'Den Wasserhahn eiskalt aufdrehen und für 30 bis 60 Sekunden beide Unterarme und Handgelenke darunter halten.',
      icon: Icons.water_drop_rounded,
      timerSeconds: 60,
    ),
    SenseItem(
      id: 'gummiband',
      sense: 'spüren',
      title: 'Akupressur-Ring / Gummiband',
      description:
          'Einen Akupressur-Ring intensiv über die Finger rollen oder ein breites Gummiband am Handgelenk sanft schnalzen lassen.',
      icon: Icons.change_circle_outlined,
    ),

    // Schmecken
    SenseItem(
      id: 'center_shock',
      sense: 'schmecken',
      title: 'Center Shock / Saure Brause',
      description:
          'Ein extrem saures Kaugummi oder saure Brausebonbons zerkauen. Der schockartige Geschmack zwingt die Aufmerksamkeit sofort in den Mundraum.',
      icon: Icons.sentiment_very_dissatisfied_rounded,
    ),
    SenseItem(
      id: 'chillibonbon',
      sense: 'schmecken',
      title: 'Chillibonbon / Scharfe Sauce',
      description:
          'Einen Tropfen scharfe Sauce oder ein Chillibonbon auf die Zunge geben. Der Schärfereiz löst Endorphine aus und unterbricht dissoziative Zustände.',
      icon: Icons.local_fire_department_rounded,
    ),
    SenseItem(
      id: 'zitrone',
      sense: 'schmecken',
      title: 'Frische Zitrone beißen',
      description:
          'In eine frisch aufgeschnittene Zitrone beißen. Intensive Säure aktiviert sofort Speichelfluss und sensorische Präsenz.',
      icon: Icons.egg_alt_rounded,
    ),
    SenseItem(
      id: 'fishermans',
      sense: 'schmecken',
      title: 'Extra starkes Minzbonbon',
      description:
          'Ein starkes Fishermans Friend oder Eukalyptus-Bonbon langsam auflösen und die Kühle beim Einatmen spüren.',
      icon: Icons.eco_rounded,
    ),

    // Riechen
    SenseItem(
      id: 'ammoniak',
      sense: 'riechen',
      title: 'Ammoniak-Riechstäbchen',
      description:
          'Ein Riechstäbchen knicken und aus ca. 10 cm Entfernung vorsichtig daran schnuppern. Stärkster sensorischer Geruchsreiz bei drohender Dissoziation.',
      icon: Icons.science_rounded,
      safetyWarning:
          'Nur im Sitzen oder Stehen mit sicherem Stand anwenden. Nicht direkt an die Schleimhäute führen.',
    ),
    SenseItem(
      id: 'japanisches_oel',
      sense: 'riechen',
      title: 'Japanisches Heilpflanzenöl',
      description:
          'Einen Tropfen Minzöl auf die Handflächen verreiben und mit den Händen vor dem Gesicht tief einatmen.',
      icon: Icons.spa_rounded,
    ),
    SenseItem(
      id: 'lavendel',
      sense: 'riechen',
      title: 'Echtes Lavendelöl',
      description:
          'Herbes, intensives Lavendelöl einatmen. Wirkt beruhigend auf das limbische System, sobald die Hochspannung nachlässt.',
      icon: Icons.filter_vintage_rounded,
    ),

    // Hören
    SenseItem(
      id: 'knackfolie',
      sense: 'hören',
      title: 'Knackfolie / Luftpolsterfolie',
      description:
          'Luftpolsterfolie Noppe für Noppe kräftig und rhythmisch mit Daumen und Zeigefinger zerdrücken. Akustisches und taktiles Feedback.',
      icon: Icons.bubble_chart_rounded,
    ),
    SenseItem(
      id: 'signalton',
      sense: 'hören',
      title: 'Schriller Ton / Akustischer Reiz',
      description:
          'Eine Handglocke, Klangschale oder einen kurzen klaren Weckton anhören und dem Ausklingen der Schwingung bis zur völligen Stille folgen.',
      icon: Icons.notifications_active_rounded,
    ),
    SenseItem(
      id: 'meeresrauschen',
      sense: 'hören',
      title: 'Naturklänge & Weißes Rauschen',
      description:
          'Intensives Meeresrauschen, Gewitter oder weißes Rauschen über Kopfhörer abspielen, um äußere Reizüberflutung abzuschirmen.',
      icon: Icons.graphic_eq_rounded,
    ),

    // Sehen
    SenseItem(
      id: 'augenbewegung',
      sense: 'sehen',
      title: 'Rhythmische Augenbewegungen',
      description:
          'Den Blick (ohne den Kopf zu bewegen) rhythmisch von links nach rechts oder von einer Ecke der Zimmerdecke zur anderen lenken.',
      icon: Icons.remove_red_eye_rounded,
      timerSeconds: 30,
    ),
    SenseItem(
      id: 'optische_muster',
      sense: 'sehen',
      title: 'Kaleidoskop & Kontrastmuster',
      description:
          'Komplexe geometrische Mandalas oder fließende Kaleidoskop-Muster betrachten und die geometrischen Symmetrien nachverfolgen.',
      icon: Icons.palette_rounded,
    ),
  ];

  static const List<SenseItem> physicalActivityItems = [
    SenseItem(
      id: 'heisser_stuhl',
      sense: 'aktivität',
      title: 'Heißer Stuhl / Wallsits',
      description:
          'Rücken flach an die Wand, Knie im 90-Grad-Winkel beugen und halten. Starker Muskelreiz in den Oberschenkeln baut Hochspannung ab.',
      icon: Icons.airline_seat_recline_normal_rounded,
      timerSeconds: 60,
    ),
    SenseItem(
      id: 'seilspringen',
      sense: 'aktivität',
      title: 'Seilspringen',
      description:
          '1–2 Minuten zügig Seil springen (oder ohne Seil auf den Fußballen federn), um überschüssige Stressenergie sofort körperlich abzubauen.',
      icon: Icons.sports_gymnastics_rounded,
      timerSeconds: 60,
    ),
    SenseItem(
      id: 'stelle_sprinten',
      sense: 'aktivität',
      title: 'Auf der Stelle sprinten',
      description:
          '30 Sekunden so schnell wie möglich auf der Stelle sprinten und die Knie hochziehen. Aktiviert große Muskelgruppen und unterbricht Grübeln.',
      icon: Icons.directions_run_rounded,
      timerSeconds: 30,
    ),
    SenseItem(
      id: 'liegestuetze',
      sense: 'aktivität',
      title: 'Liegestütze',
      description:
          'Klassische Liegestütze oder auf den Knien bzw. gegen die Wand. Spüre bewusst Kraft und Körperspannung in Armen und Rumpf.',
      icon: Icons.fitness_center_rounded,
      timerSeconds: 45,
    ),
    SenseItem(
      id: 'kniebeugen',
      sense: 'aktivität',
      title: 'Kniebeugen',
      description:
          'Zügige oder tief gehaltene Kniebeugen ausführen. Kräftigt die Beinmuskulatur und bringt die Aufmerksamkeit zurück in den Körper.',
      icon: Icons.accessibility_new_rounded,
      timerSeconds: 45,
    ),
    SenseItem(
      id: 'tennisball',
      sense: 'aktivität',
      title: 'Tennisball an der Wand',
      description:
          'Mit dem Rücken an die Wand lehnen, Füße im rechten Winkel, einen Tennisball hinter den Rücken legen und auf und ab rollen.',
      icon: Icons.sports_baseball_rounded,
      timerSeconds: 60,
    ),
    SenseItem(
      id: 'tanzen',
      sense: 'aktivität',
      title: 'Tanzen zu Musik',
      description:
          'Zu rhythmischer, energiegeladener Musik (z. B. Flamenco oder deinem Lieblingssong) intensiv tanzen und dich bewegen.',
      icon: Icons.music_note_rounded,
      timerSeconds: 60,
    ),
  ];

  static const List<DbtSkill> allPredefined = [
    // -------------------------------------------------------------------------
    // CATEGORY 1: Krisenbewältigung (8 Skills)
    // -------------------------------------------------------------------------
    DbtSkill(
      id: 'sensory_stimuli',
      category: SkillCategory.crisis,
      name: 'Starke Sinnesreize',
      description:
          'Organbezogene Reize (Kälte, Schärfe, Geruch, Taktil, Akustik) zum raschen Abbau von Hochspannung und Dissoziation.',
      iconData: Icons.flash_on_rounded,
    ),
    DbtSkill(
      id: 'paced_breathing',
      category: SkillCategory.crisis,
      name: 'Beruhigende Atmung (Paced Breathing)',
      description:
          '3s Einatmen, 1s Pause, 5s Ausatmen, 1s Pause. Verlängertes Ausatmen aktiviert gezielt den Parasympathikus.',
      iconData: Icons.air_rounded,
    ),
    DbtSkill(
      id: 'wallsits',
      category: SkillCategory.crisis,
      name: 'Körperliche Aktivität',
      description:
          'Intensive Bewegung (Heißer Stuhl, Seilspringen, Sprinten, Liegestütze, Kniebeugen) zum raschen Abbau von Hochspannung.',
      iconData: Icons.directions_run_rounded,
    ),
    DbtSkill(
      id: 'distraction_math',
      category: SkillCategory.crisis,
      name: 'Ablenkung',
      description:
          'Zufällig ausgewählte Ablenkungsübungen (Rechenketten, Wortfindung mit Buchstaben & Kategorien, Mini-Laufspiel).',
      iconData: Icons.psychology_rounded,
    ),
    // -------------------------------------------------------------------------
    // CATEGORY 2: Krisenbewältigung (7 Skills)
    // -------------------------------------------------------------------------
    DbtSkill(
      id: 'stop_skill',
      category: SkillCategory.stressTolerance,
      name: 'STOPP-Skill',
      description:
          'S = Stop, T = Take a step back, O = Observe, P = Proceed mindfully. Verhindert impulsive Handlungen in Krisen.',
      iconData: Icons.front_hand_rounded,
    ),
    DbtSkill(
      id: 'pmr',
      category: SkillCategory.stressTolerance,
      name: 'Progressive Muskelentspannung',
      description:
          'Gezieltes Anspannen einzelner Muskelgruppen (5s) gefolgt von tiefem bewussten Loslassen (15s).',
      iconData: Icons.fitness_center_rounded,
    ),
    DbtSkill(
      id: 'grounding_54321',
      category: SkillCategory.stressTolerance,
      name: '5-4-3-2-1 Sinnes-Erdung',
      description:
          'Orientierung im Hier und Jetzt: 5 Dinge sehen, 4 fühlen, 3 hören, 2 riechen, 1 schmecken.',
      iconData: Icons.visibility_rounded,
    ),
    DbtSkill(
      id: 'improve_moment',
      category: SkillCategory.stressTolerance,
      name: 'Den Augenblick verbessern',
      description:
          'Vorstellungskraft, Sinngebung, Entspannung, Auszeit, Ermutigung, Eins nach dem anderen und Gebet/Meditation.',
      iconData: Icons.auto_fix_high_rounded,
    ),
    DbtSkill(
      id: 'what_makes_difference',
      category: SkillCategory.stressTolerance,
      name: 'Vorsicht Falle („Was macht den Unterschied?“)',
      description:
          'Gegenwart („Heute“) und Vergangenheit („Damals“) gezielt vergleichen, um alte emotionale Netzwerke zu entlarven.',
      iconData: Icons.compare_arrows_rounded,
    ),
    DbtSkill(
      id: 'pros_cons',
      category: SkillCategory.stressTolerance,
      name: 'Pro-Contra-Liste',
      description:
          'Vor- und Nachteile von Problemverhalten gegenüber Skillsanwendung (kurz- und langfristig) abwägen.',
      iconData: Icons.balance_rounded,
    ),
    DbtSkill(
      id: 'problem_solution_analysis',
      category: SkillCategory.stressTolerance,
      name: 'Problem- und Lösungsanalyse',
      description:
          'Probleme schrittweise konkretisieren, Ziele formulieren, Lösungen sammeln und die realistischste umsetzen.',
      iconData: Icons.account_tree_rounded,
    ),

    // -------------------------------------------------------------------------
    // CATEGORY 2: Gefühlsregulation (7 Skills)
    // -------------------------------------------------------------------------
    DbtSkill(
      id: 'opposite_action',
      category: SkillCategory.emotion,
      name: 'Entgegengesetztes Handeln',
      description:
          'Dem dysfunktionalen Handlungsimpuls des Gefühls (Angst, Scham, Wut, Trauer) bewusst das genaue Gegenteil entgegensetzen.',
      iconData: Icons.swap_horiz_rounded,
    ),
    DbtSkill(
      id: 'check_facts',
      category: SkillCategory.emotion,
      name: 'Fakten prüfen',
      description:
          'Tatsächliche Situation von automatischen Interpretationen, Bewertungen und Katastrophenannahmen trennen.',
      iconData: Icons.fact_check_outlined,
    ),
    DbtSkill(
      id: 'emotion_wave',
      category: SkillCategory.emotion,
      name: 'Gefühlswellen reiten (Emotion Surfing)',
      description:
          'Ein Gefühl wie eine Meereswelle im Körper spüren, ohne es zu verstärken oder zu bekämpfen, bis es nach 90s abebbt.',
      iconData: Icons.tsunami_rounded,
    ),
    DbtSkill(
      id: 'radical_acceptance',
      category: SkillCategory.emotion,
      name: 'Radikale Akzeptanz',
      description:
          'Die Realität so annehmen, wie sie im gegenwärtigen Moment ist: Leiden = Schmerz mal Nicht-Akzeptanz.',
      iconData: Icons.volunteer_activism_rounded,
    ),
    DbtSkill(
      id: 'willingness',
      category: SkillCategory.emotion,
      name: 'Innere Bereitschaft',
      description:
          'Wach und offen für das Notwendige sein, auf Wise Mind hören und nicht mit dem Kopf durch die Wand gehen (Willing Hands).',
      iconData: Icons.pan_tool_alt_rounded,
    ),
    DbtSkill(
      id: 'half_smile',
      category: SkillCategory.emotion,
      name: 'Leichtes Lächeln',
      description:
          'Gesichtsmuskeln entspannen und ein mildes, inneres Lächeln einnehmen.',
      iconData: Icons.sentiment_satisfied_alt_rounded,
    ),
    DbtSkill(
      id: 'four_steps_new_way',
      category: SkillCategory.emotion,
      name: 'Vier Schritte zum neuen Weg',
      description:
          'Wise Mind aktivieren, Bestandsaufnahme machen, an den neuen Weg denken und Wise Mind um Rat fragen.',
      iconData: Icons.route_rounded,
    ),
    DbtSkill(
      id: 'positive_events',
      category: SkillCategory.emotion,
      name: 'Positive Erlebnisse aufbauen',
      description:
          'Täglich kleine, machbare angenehme Aktivitäten zur Stärkung des emotionalen Schutzpolsters einbauen.',
      iconData: Icons.wb_sunny_rounded,
    ),

    // -------------------------------------------------------------------------
    // CATEGORY 3: Achtsamkeitsübungen (8 Skills)
    // -------------------------------------------------------------------------
    DbtSkill(
      id: 'wise_mind',
      category: SkillCategory.mindfulness,
      name: 'Der Weise Geist (Wise Mind)',
      description:
          'Die Schnittmenge aus rationalem Verstandesgeist und emotionalem Gefühlsgeist in der Mitte finden.',
      iconData: Icons.psychology_alt_rounded,
    ),
    DbtSkill(
      id: 'connection_tether',
      category: SkillCategory.mindfulness,
      name: 'Verbundenheit spüren (Unsichtbares Band)',
      description:
          'Ein inneres Band zu geliebten Menschen oder unterstützenden Bezugspersonen als heilsamen Anker visualisieren.',
      iconData: Icons.hub_rounded,
    ),
    DbtSkill(
      id: 'just_notice',
      category: SkillCategory.mindfulness,
      name: 'Wahrnehmen ohne Worte',
      description:
          'Reine Sinnesreize registrieren, ohne inneren Kommentar, ohne Sprache und ohne jede Bewertung.',
      iconData: Icons.visibility_outlined,
    ),
    DbtSkill(
      id: 'describe_facts',
      category: SkillCategory.mindfulness,
      name: 'Beschreiben statt Bewerten',
      description:
          'Reine Tatsachen sprachlich formulieren („Mein Puls schlägt schnell“) statt verurteilender Zuschreibungen.',
      iconData: Icons.edit_note_rounded,
    ),
    DbtSkill(
      id: 'one_mindfully',
      category: SkillCategory.mindfulness,
      name: 'Eins nach dem anderen (One-Mindfully)',
      description:
          'Volle Präsenz und Konzentration auf genau eine Handlung zur Zeit. Anti-Multitasking für den Geist.',
      iconData: Icons.filter_1_rounded,
    ),
    DbtSkill(
      id: 'bodyscan',
      category: SkillCategory.mindfulness,
      name: 'Bodyscan / Körperreise',
      description:
          'Achtsames Erkunden des Körpers von den Fußsohlen bis zum Scheitel, Spannungen wahrnehmen und loslassen.',
      iconData: Icons.accessibility_new_rounded,
    ),
    DbtSkill(
      id: 'breath_awareness',
      category: SkillCategory.mindfulness,
      name: 'Atembeobachtung',
      description:
          'Den natürlichen Atemfluss im Körper begleiten und Atemzüge von 1 bis 10 zählen.',
      iconData: Icons.waves_rounded,
    ),
    DbtSkill(
      id: 'leaves_on_stream',
      category: SkillCategory.mindfulness,
      name: 'Gedanken auf Blättern im Fluss',
      description:
          'Belastende Gedanken auf herabfallende Herbstblätter setzen und ruhig im Wasser flussabwärts treiben lassen.',
      iconData: Icons.nature_people_rounded,
    ),
  ];

  static List<DbtSkill> forCategory(SkillCategory category) {
    return allPredefined.where((s) => s.category == category).toList();
  }

  static DbtSkill? findById(String id, {List<DbtSkill>? customSkills}) {
    if (customSkills != null) {
      for (final s in customSkills) {
        if (s.id == id) return s;
      }
    }
    for (final s in allPredefined) {
      if (s.id == id) return s;
    }
    return null;
  }
}
