import 'app_localizations.dart';
import 'skills/skills_localizations.dart';
import 'skills/skills_localizations_de.dart';

class AppLocalizationsDe extends AppLocalizations {
  const AppLocalizationsDe();

  @override
  String get appTitle => 'Logbook';

  @override
  String get navLog => 'Tagebuch';

  @override
  String get navCurve => 'Kurve';

  @override
  String get navSkills => 'Skills';

  @override
  String get navReview => 'Rückblick';

  @override
  String get navSetup => 'Einstellungen';

  @override
  String get openEmergencyKit => 'Notfall-Skillkit öffnen';

  @override
  String get add => 'Hinzufügen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get continueAction => 'Weiter';

  @override
  String get finish => 'Fertigstellen';

  @override
  String get back => 'Zurück';

  @override
  String get export => 'Exportieren';

  @override
  String get save => 'Speichern';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get noItems => 'Keine Elemente';

  @override
  SkillsLocalizations get skills => const SkillsLocalizationsDe();

  @override
  String pointsCount(int count) => '$count ${count == 1 ? 'Punkt' : 'Punkte'}';

  @override
  String skillsCount(int count) =>
      '$count ${count == 1 ? 'Skill' : 'Skills'} bereit, wenn du sie brauchst.';

  @override
  String formatWeekday(int weekday) {
    const weekdays = [
      'Montag',
      'Dienstag',
      'Mittwoch',
      'Donnerstag',
      'Freitag',
      'Samstag',
      'Sonntag',
    ];
    return weekdays[(weekday - 1) % 7];
  }

  @override
  String formatMonth(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mär',
      'Apr',
      'Mai',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Okt',
      'Nov',
      'Dez',
    ];
    return months[(month - 1) % 12];
  }

  @override
  String formatShortDate(DateTime date) {
    const weekdays = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'];
    return '${weekdays[date.weekday - 1]}, ${formatMonth(date.month)} ${date.day}';
  }

  @override
  String formatFullDate(DateTime date) {
    return '${formatWeekday(date.weekday)}, ${formatMonth(date.month)} ${date.day}';
  }

  @override
  String get dailyLogHeader => 'Tagesprotokoll';

  @override
  String get dailyLogTitle => 'Wochenprotokoll';

  @override
  String get dailyLogSubtitle =>
      'Tägliche Wochenprotokoll-Einträge. Halb ausfüllen ist auch möglich.';

  // 1. Reflection
  @override
  String get whatHappenedHeader => '1. Tagesreflektion';

  @override
  String get pleasantEventsLabel => 'Angenehme Ereignisse';

  @override
  String get pleasantEventsHint => 'Was ist heute Angenehmes passiert?';

  @override
  String get difficultEventsLabel => 'Unangenehme Ereignisse';

  @override
  String get difficultEventsHint => 'Was ist heute Unangenehmes passiert?';

  @override
  String get selfEfficacyLabel => 'Selbstwirksamer Moment';

  @override
  String get selfEfficacyHint => 'Was habe ich heute gut gemacht?';

  // 2. Symptome
  @override
  String get symptomsHeader => '2. Symptome';

  @override
  String get distressLabel => 'Not / Elend';

  @override
  String get distressScale => '0 = gar nicht – 5 = sehr hoch';

  @override
  String get selfCompassionLabel => 'Selbstmitgefühl';

  @override
  String get selfCompassionScale => '0 = gar nicht – 5 = sehr hoch';

  @override
  String get suicidalIdeationLabel => 'Suizidgedanken';

  @override
  String suicidalIdeationLevel(int level) {
    switch (level) {
      case 0:
        return '0 = keine';
      case 1:
        return '1 = flüchtig/passiv, kaum belastend';
      case 2:
        return '2 = wiederkehrend, belastend, aber kontrollierbar';
      case 3:
        return '3 = anhaltend, schmerzhaft, schwer abzulenken';
      case 4:
        return '4 = sehr intensiv, überwältigend, Grenze der Kontrollierbarkeit';
      case 5:
        return '5 = akute Handlungsimpulse, starker Handlungsdruck';
      case 6:
        return '6 = konkrete Handlung oder konkrete Umsetzung';
      default:
        return '$level / 6';
    }
  }

  @override
  String suicidalIdeationWarning(int score) =>
      'Dein Wert für Suizidgedanken liegt bei $score/6. Du musst den Rest des Protokolls jetzt nicht ausfüllen.';

  @override
  String get dissociationLabel => 'Dissoziative Symptome';

  @override
  String get dissociationScale => '0 = gar nicht – 5 = sehr stark';

  @override
  String get sleepQualityLabel => 'Erholsamkeit des Schlafs';

  @override
  String get sleepQualityScale => '0 = gar nicht – 5 = ausgezeichnet';

  // 3. Neue Wege
  @override
  String get newWaysHeader => '3. Neue Wege';

  @override
  String get thoughtOfIt => 'dran gedacht';

  @override
  String get triedIt => 'ausprobiert';

  @override
  String get triedItScale => '0 = gar nicht – 5 = häufig';

  @override
  String get skillsAppliedLabel => 'Skills angewendet?';

  @override
  String get skillsAppliedScale => '0 = gar nicht – 5 = häufig';

  @override
  String get therapyTrustLabel => 'Vertrauen in die Therapie';

  @override
  String get therapyTrustScale => '0 = gar nicht – 5 = sehr stark';

  // 4. Problemverhalten
  @override
  String get problemBehaviorHeader => '4. Problemverhalten';

  @override
  String get urgeLabel => 'Drang';

  @override
  String get urgeScale => '0 = gar nicht – 5 = sehr stark';

  @override
  String get actionTakenLabel => 'Handlung';

  // 5. Einflussfaktoren
  @override
  String get dailyProtocolSectionHeader => '5. Einflussfaktoren';

  @override
  String get pleasantActivitiesLabel => 'Angenehme Aktivitäten aufgesucht?';

  @override
  String get pleasantActivitiesScale => '0 = gar nicht – 5 = viele';

  @override
  String get exerciseLabel => 'Sport gemacht?';

  @override
  String get exerciseScale => '0 = gar nicht – 5 = intensiv – 6 = zu viel';

  @override
  String get therapyTasksLabel => 'Therapieaufgaben erledigt?';

  @override
  String get fluidIntakeLabel => 'Trinkmenge';

  @override
  String get fluidIntakeUnit => 'ml';

  @override
  String get menstruationLabel => 'Menstruation';

  // Weekly Events / Highlights
  @override
  String get weeklyEventsSection => 'Events der Woche';

  @override
  String get sundayWeeklyHighlights => 'Events der Woche (Sonntag)';

  @override
  String get sundayWeeklyHighlightsSubtitle =>
      'Wähle das angenehmste und unangenehmste Ereignis der Woche aus oder gebe Ereignisse ein.';

  @override
  String get mostPleasantWeekLabel => 'Angenehmstes Ereignis der Woche';

  @override
  String get mostUnpleasantWeekLabel => 'Unangenehmstes Ereignis der Woche';

  @override
  String get selectFromWeek => 'Aus den Einträgen dieser Woche wählen...';

  @override
  String get customEntryOption => 'Eigener Freitext...';

  @override
  String get noEntriesThisWeek => 'Keine vorherigen Einträge in dieser Woche';

  // Tension Curve
  @override
  String get tensionCurveHeader => 'Spannungskurve';

  @override
  String get tensionCurveTitle => 'Die Form wird zwischen deinen Punkten generiert.';

  @override
  String tensionCurveSubtitle(String start, String end) =>
      '$start bis $end  •  Tippe auf das Raster, um einen Punkt zu setzen';

  @override
  String get tensionLabel => 'Spannung';

  @override
  String get highTensionBanner =>
      'Du bist oder warst vor kurzem in Hochspannung. Wende Skills an, bevor du die Analyse ausfüllst.';

  @override
  String get groundButton => 'Skillkit öffnen';

  @override
  String get groundReason =>
      'Du hast einen Hochspannungswert markiert. Wende einen Skill an, bevor du analysierst.';

  @override
  String tensionCrisisRecorded(int tension, String time) =>
      'Eine Spannung von $tension/10 wurde um $time erfasst. Deine Kurve ist gespeichert; die Analyse kann später ausgefüllt werden.';

  @override
  String analyzeCrisisPoint(String time) => 'Hochspannung um $time analysieren';

  @override
  String deferredAnalysisTrigger(String time, int tension) =>
      'Hochspannung um $time ($tension/10). Die Analyse erscheint auch auf deiner exportierten PDF.';

  @override
  String get exportLocalPdfReport => 'Lokalen PDF-Bericht exportieren';

  @override
  String reportSaved(String path) => 'Bericht gespeichert unter $path';

  @override
  String get loggedTension => 'Erfasste Spannung';

  @override
  String get groundingThreshold => 'Hochspannungs-Schwelle';

  @override
  String get reviewHeader => 'Rückblick';

  @override
  String get reviewTitle => 'Übersicht über die Woche.';

  @override
  String get exportVectorPdfTooltip => 'Wochenprotokoll- und Spannungskurven als PDF exportieren';

  @override
  String get reviewSubtitle =>
      'Hilfreich für Therapiegespräche.';

  @override
  String get weeklyMatrixSection => 'Wochentabelle';

  @override
  String get tensionPatternsSection => 'Spannungsverlauf';

  @override
  String get currentWeekLabel => 'Aktuelle Woche';

  @override
  String get previousWeekLabel => 'Vorherige Woche';

  @override
  String get offlineExportSection => 'Offline-Export';

  @override
  String get offlineExportSubtitle =>
      'Exportiere das Wochenprotokoll und die 7 Tageskurven als PDF.';

  @override
  String reviewPdfSaved(String path) => 'PDF gespeichert unter $path';

  @override
  String get matrixMetric => '';

  @override
  List<String> get matrixWeekdays => const [
    'Mo',
    'Di',
    'Mi',
    'Do',
    'Fr',
    'Sa',
    'So',
  ];

  @override
  String get crisisSafetyTitle => 'Skillskette';

  @override
  String get emergencyKitTitle => 'Skillskette';

  @override
  String get emergencyKitSubtitle =>
      'Deine ausgewählten Skills für akute Krisen.';

  @override
  String get skillTemperatureTitle => 'Kälte';

  @override
  String get skillTemperatureDetail =>
      'Halte für 30 Sekunden etwas Kaltes an deine Wangen.';

  @override
  String get skillBreathingTitle => 'Atemregulation';

  @override
  String get skillBreathingDetail =>
      '4 Sekunden einatmen. 6 Sekunden ausatmen.';

  @override
  String get skillBreathingVisualDetail =>
      '4 Sekunden einatmen. 6 Sekunden ausatmen. Folge dem Kreis.';

  @override
  String get skillReleaseTensionTitle => 'Muskelanspannung lösen';

  @override
  String get skillReleaseTensionDetail =>
      'Drücke die Füße fest in den Boden und lass dann die Schultern sinken.';

  @override
  String get callTherapist => 'Therapeut*in';

  @override
  String get crisisLine => 'Telefonseelsorge';

  @override
  String get safeEnoughButton => 'Ich fühle mich sicher genug, um fortzufahren';

  @override
  String get deferredAnalysisTitle => 'Krisenanalyse';

  @override
  String get stepSituationTitle => 'Situation';

  @override
  String get stepSituationQuestion =>
      'Was geschah unmittelbar bevor die Anspannung stieg?';

  @override
  String get stepThoughtsTitle => 'Gedanken';

  @override
  String get stepThoughtsQuestion =>
      'Welche Gedanken oder inneren Bilder tauchten auf?';

  @override
  String get stepFeelingsTitle => 'Gefühle';

  @override
  String get stepFeelingsQuestion =>
      'Welche Gefühle, Körpersignale oder Handlungsimpulse hast du bemerkt?';

  @override
  String get stepBehaviorTitle => 'Verhalten';

  @override
  String get stepBehaviorQuestion =>
      'Was hast du danach getan, und welche Skills hast du ausprobiert?';

  @override
  String get stepConsequencesTitle => 'Konsequenzen';

  @override
  String get stepConsequencesQuestion =>
      'Was sind die kurz- und langfristigen Konsequenzen deines Verhaltens?';

  @override
  String get analysisInputHint => 'Hier eintragen...';

  @override
  String get previousDayTooltip => 'Vorheriger Tag';

  @override
  String get nextDayTooltip => 'Nächster Tag';

  @override
  String get setupHeader => 'Einstellungen';

  @override
  String get setupTitle => 'Dein persönlicher Raum.';

  @override
  String get setupSubtitle =>
      'Hier kannst du Module für dein tägliches Protokoll auswählen. Halte sie kurz, damit du sie auch an schwierigen Tagen nutzen kannst.';

  @override
  String get languageSection => 'Sprache';

  @override
  String get languageSubtitle => 'Anzeigesprache der App';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get languageEn => 'English';

  @override
  String get languageDe => 'Deutsch';

  @override
  String get themeSection => 'Design';

  @override
  String get themeSystemRegular => 'Systemstandard (klassisch)';

  @override
  String get themeSystemMaterialYou => 'Systemstandard (Material You)';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeMaterialYouLight => 'Material You (Hell)';

  @override
  String get themeMaterialYouDark => 'Material You (Dunkel)';

  @override
  String get dayCycleTitle => 'Dein Tageszyklus';

  @override
  String get dayCycleSubtitle =>
      'Wähle, wann dein 24-Stunden-Tag beginnt. Die Spannungskurve wird dementsprechend angepasst.';

  @override
  String get saveDayCycle => 'Tageszyklus speichern';

  @override
  String get targetBehaviorsTitle => 'Problemverhalten';

  @override
  String get skillsTitle => 'Neue Wege & Skills';

  @override
  String get hintBehavior => 'z. B. Selbstverletzung';

  @override
  String get hintSkill => 'z. B. Gedankenstopp';

  @override
  String get crisisSafetySection => 'Krisensicherheit';

  @override
  String get crisisSafetySubtitle =>
      'Sicherheits-Popup nur bei kürzlich erfasstem Hochspannungspunkt anzeigen.';

  @override
  String get popupRecencyWindow => 'Zeitfenster für Skills-Popup';

  @override
  String get minutesUnit => 'Min.';

  @override
  String get showContactsSwitch =>
      'Buttons für Psycholog*in und Krisentelefon anzeigen';

  @override
  String get privacyRhythmTitle => 'Benachrichtigungen & Backup';

  @override
  String get privacyRhythmSubtitle =>
      'Erstelle eine geschützte Kopie deiner Daten und plane regelmäßige Check-ins.';

  @override
  String get exportBackup => 'Backup exportieren';

  @override
  String get restoreBackup => 'Backup wiederherstellen';

  @override
  String get scheduleCheckIn => 'Täglichen Check-in planen';

  @override
  String get privateByDesignTitle => 'Datenschutzhinweis';

  @override
  String get privateByDesignBody =>
      'Deine Einstellungen und Daten sind nur der lokalen Datenbank gespeichert. Keine Verbindung zu externen Servern wird hergestellt.';

  @override
  String get backupPasswordTitle => 'Backup-Passwort';

  @override
  String get backupPasswordHint =>
      'Erforderlich zum Verschlüsseln oder Wiederherstellen';

  @override
  String backupSaved(String path) =>
      'Verschlüsseltes Backup gespeichert unter $path';

  @override
  String backupFailed(String error) => 'Backup fehlgeschlagen: $error';

  @override
  String get backupRestored =>
      'Backup wiederhergestellt. Starte Logbook neu, um die Einträge zu aktualisieren.';

  @override
  String get backupRestoreFailed =>
      'Backup konnte nicht wiederhergestellt werden. Bitte prüfe Passwort und Datei.';

  @override
  String get checkInScheduled => 'Täglicher Check-in geplant.';

  @override
  String get notificationsUnavailableLinux =>
      'Wiederkehrende Benachrichtigungen sind auf diesem Gerät nicht verfügbar.';

  @override
  String get notificationsUnavailable =>
      'Benachrichtigungen sind auf diesem Gerät nicht verfügbar.';

  // Layout customization in setup
  @override
  String get layoutCustomizationTitle => 'Protokoll-Aufbau & Felder';

  @override
  String get layoutCustomizationSubtitle =>
      'Passe sichtbare Bereiche und Felder an oder füge eigene hinzu.';

  @override
  String get customizeLayoutButton => 'Felder anpassen';

  @override
  String get resetLayoutButton => 'Auf DBT-Standard zurücksetzen';

  @override
  String get resetLayoutConfirm =>
      'Alle Felder und Bereiche auf das DBT-Standardlayout zurücksetzen?';

  @override
  String get addField => 'Eigenes Feld hinzufügen';

  @override
  String get fieldTitle => 'Name des Feldes';

  @override
  String get fieldType => 'Feldtyp';

  @override
  String get fieldSection => 'Bereich';

  @override
  String get typeText => 'Freitext';

  @override
  String get typeScale => 'Skala-Schieberegler';

  @override
  String get typeToggle => 'Ja/Nein Schalter';

  @override
  String get typeNumber => 'Zahlenfeld';

  @override
  String get delete => 'Löschen';

  @override
  String get archive => 'Archivieren';

  @override
  String get unarchive => 'Wiederherstellen';

  @override
  String get archivedHeader => 'Archiviert';

  @override
  String get nameCannotBeBlankOrDuplicate =>
      'Name darf nicht leer sein oder bereits existieren.';

  @override
  String get interpretationLabel => 'Interpretation';

  @override
  String get interpretationPositive => 'Positiv (höher = besser)';

  @override
  String get interpretationNegative => 'Negativ (höher = schlechter)';

  @override
  String get interpretationNeutral => 'Neutral';

  @override
  String get interpretationCustom => 'Benutzerdefiniert (eigene Farben)';

  @override
  String get scaleMinLabel => 'Minimum';

  @override
  String get scaleMaxLabel => 'Maximum (max. 6)';

  @override
  String get scaleStepValuesTitle => 'Bedeutung der Skalenwerte';

  @override
  String get scaleStepValuesSubtitle => 'Beschreibe, was jede Zahl bedeutet (Optional):';

  @override
  String get colorPositiveGreen => 'Grün';

  @override
  String get colorDefault => 'Standard';

  @override
  String get colorAmber => 'Gelb / Warnung';

  @override
  String get colorCoral => 'Rot / Kritisch';

  @override
  String get nextStep => 'Weiter';

  @override
  String get backStep => 'Zurück';

  @override
  String get substantiveMeaningHint => 'Bedeutung eingeben...';

  // PDF Export
  @override
  String get pdfWeeklyProtocolTitle => 'DBT Wochenprotokoll';

  @override
  String pdfWeekOf(int day, int month, int year) =>
      'Woche vom $day.$month.$year';

  @override
  String get pdfPleasantEvents => 'Angenehme Ereignisse';

  @override
  String get pdfUnpleasantEvents => 'Unangenehme Ereignisse';

  @override
  String get pdfSelfEfficacyMoment => 'Selbstwirksamer Moment';

  @override
  String get pdfDistress => 'Not / Elend (0 - 5)';

  @override
  String get pdfSelfCompassion => 'Selbstmitgefühl (0 - 5)';

  @override
  String get pdfSuicidalIdeation => 'Suizidgedanken (0 - 6)';

  @override
  String get pdfDissociation => 'Dissoziative Symptome (0 - 5)';

  @override
  String get pdfSleepQuality => 'Erholsamkeit des Schlafs (0 - 5)';

  @override
  String get pdfNewWaysThought => 'Neue Wege: dran gedacht?';

  @override
  String get pdfNewWaysTried => 'Neue Wege: ausprobiert? (0 - 5)';

  @override
  String get pdfSkillsApplied => 'Skills angewendet? (0 - 5)';

  @override
  String get pdfTherapyTrust => 'Vertrauen in die Therapie (0 - 5)';

  @override
  String get pdfPleasantActivities => 'Angenehme Aktivitäten (0 - 5)';

  @override
  String get pdfExercise => 'Sport gemacht? (0 - 6)';

  @override
  String get pdfTherapyTasks => 'Therapieaufgaben erledigt?';

  @override
  String get pdfProblemBehaviorUrge => 'Problemverhalten: Drang (0 - 5)';

  @override
  String get pdfProblemBehaviorAction => 'Problemverhalten: Handlung';

  @override
  String get pdfHydration => 'Trinkmenge (ml)';

  @override
  String get pdfMenstruation => 'Menstruation';

  @override
  String get pdfMostPleasantWeek => 'Angenehmstes Ereignis der Woche:';

  @override
  String get pdfMostUnpleasantWeek => 'Unangenehmstes Ereignis der Woche:';

  @override
  String get pdfGeneratedLocally =>
      'Lokal durch Logbook generiert.';

  @override
  String get pdfTensionCurveTitle => 'Spannungskurve';

  @override
  String get pdfTensionScaleLabel => 'Spannung 1 - 10';

  @override
  String pdfHourlyPointsLogged(int count) =>
      '$count stündliche ${count == 1 ? 'Punkt' : 'Punkte'} erfasst. Punkte ab 7 werden für eine spätere Krisenanalyse vorgemerkt.';

  @override
  String get pdfNoPointsLogged => 'Keine Spannungspunkte erfasst.';

  @override
  String get pdfDeferredEvaluations => 'Spätere Krisenanalysen';

  @override
  String get pdfDayCycle => 'Tageszyklus';

  @override
  String get editItem => 'Eintrag bearbeiten';

  @override
  String get hideArchived => 'Archivierte ausblenden';

  @override
  String get showArchived => 'Archivierte einblenden';

  @override
  String get checkInTimeTitle => 'Check-in-Uhrzeit';

  @override
  String get selectTime => 'Uhrzeit wählen';

  @override
  String checkInScheduledAt(String time) => 'Täglicher Check-in um $time geplant.';

  @override
  String get notificationsSectionTitle => 'Benachrichtigungen';

  @override
  String get notificationsSectionSubtitle =>
      'Erhalte Benachrichtigungen, die dich ans Eintragen erinnern.';

  @override
  String get addNotification => 'Erinnerung hinzufügen';

  @override
  String get noNotificationsConfigured =>
      'Keine Benachrichtigungen eingerichtet. Tippe auf +, um eine Erinnerung hinzuzufügen.';

  @override
  String get deleteNotificationTooltip => 'Erinnerung löschen';

  @override
  String notificationsScheduledSummary(int count) =>
      '$count ${count == 1 ? 'tägliche Erinnerung' : 'tägliche Erinnerungen'} aktiv';

  @override
  String get backupSectionTitle => 'Sicherung & Export';

  @override
  String get backupSectionSubtitle =>
      'Erstelle ein verschlüsseltes Backup deiner Daten oder stelle ein vorhandenes wieder her.';

  @override
  String get archiveSkillTooltip => 'Skill archivieren';

  @override
  String get favoritedCannotBeArchivedTooltip =>
      'Favorisierte Skills in der Skillskette können nicht archiviert werden.';

  @override
  String skillArchivedSnackbar(String name) => 'Skill „$name“ archiviert.';

  @override
  String get undo => 'Rückgängig';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get notRecorded => 'Nicht erfasst';

  @override
  String get jumpToToday => 'Heute';

  @override
  String get jumpToCurrentWeek => 'Aktuelle Woche';

  @override
  String get nowButton => 'Jetzt';

  @override
  String editCrisisAnalysis(String hourLabel) =>
      'Analyse bearbeiten ($hourLabel)';

  @override
  String get searchSkillsHint => 'Skills suchen...';

  @override
  String get favoritesFilterLabel => 'Favoriten';

  @override
  String get noMatchingSkills => 'Keine passenden Skills gefunden.';

  @override
  String get startSkillChain => 'Kette starten';

  @override
  String skillChainStepOf(int step, int total) => 'Schritt $step von $total';

  @override
  String get openSkillGuide => 'Anleitung öffnen';

  @override
  String get previousStep => 'Zurück';

  @override
  String get done => 'Fertig';

  @override
  String get openPdfAction => 'Öffnen';

  @override
  String get copyPathAction => 'Pfad kopieren';
}
