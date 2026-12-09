// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navLog => 'Protokoll';

  @override
  String get navCurve => 'Kurve';

  @override
  String get navSkills => 'Skills';

  @override
  String get navReview => 'Übersicht';

  @override
  String get navSetup => 'Einstellungen';

  @override
  String get dailyGoalTab => 'Ziele';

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
  String get previousStep => 'Zurück';

  @override
  String get done => 'Fertig';

  @override
  String get nextStep => 'Weiter';

  @override
  String get export => 'Exportieren';

  @override
  String get save => 'Speichern';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteAction => 'Löschen';

  @override
  String get clearAction => 'Löschen';

  @override
  String get archive => 'Archivieren';

  @override
  String get unarchive => 'Wiederherstellen';

  @override
  String get archivedHeader => 'Archiviert';

  @override
  String get undo => 'Rückgängig';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get noItems => 'Keine Elemente';

  @override
  String get notRecorded => '';

  @override
  String get previousDayTooltip => 'Vorheriger Tag';

  @override
  String get nextDayTooltip => 'Nächster Tag';

  @override
  String get jumpToToday => 'Heute';

  @override
  String get nowButton => 'Jetzt';

  @override
  String get lockPageLockedTooltip => 'Entsperren?';

  @override
  String get lockPageUnlockedTooltip => 'Sperren?';

  @override
  String get lockPageOpenTooltip => 'Nicht gesperrt';

  @override
  String get pressBackAgainToExit =>
      'Erneut Zurück drücken, um die App zu schließen';

  @override
  String get tensionLabel => 'Spannungskurve';

  @override
  String pointsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte',
      one: '1 Punkt',
    );
    return '$_temp0';
  }

  @override
  String get curveLegendTension => 'Spannung';

  @override
  String get curveLegendNotAnalyzed => 'Undefiniert';

  @override
  String get curveLegendHighTension => 'Spannung';

  @override
  String get curveLegendDissociation => 'Dissoziation';

  @override
  String get highTensionBanner =>
      'Du bist oder warst vor kurzem in Hochspannung. Wende Skills an, bevor du die Analyse ausfüllst.';

  @override
  String get groundButton => 'Skillkit öffnen';

  @override
  String tensionCrisisRecorded(int tension, String time) {
    return 'Eine Spannung von $tension/10 wurde um $time erfasst. Die Analyse kann jetzt oder später ausgefüllt werden.';
  }

  @override
  String analyzeCrisisPoint(String time) {
    return 'Event um $time analysieren';
  }

  @override
  String editCrisisAnalysis(String hourLabel) {
    return 'Hochspannungsanalyse bearbeiten ($hourLabel)';
  }

  @override
  String analyzeDissociationAt(String time) {
    return 'Dissoziation um $time analysieren';
  }

  @override
  String editDissociationAt(String time) {
    return 'Dissoziationsanalyse bearbeiten ($time)';
  }

  @override
  String get analysisTypeChooserTitle => 'Analyse-Art wählen';

  @override
  String get analysisTypeGeneralTitle => 'Allgemeiner Fragebogen';

  @override
  String get analysisTypeGeneralSubtitle =>
      'Situation, Gedanken, Gefühle, Verhalten, Konsequenzen';

  @override
  String get analysisTypeDissociationTitle => 'Dissoziationstagebuch';

  @override
  String get analysisTypeDissociationSubtitle =>
      'Symptome, Auslöser, Verwundbarkeit, Frühwarnzeichen, Skills, Folgen';

  @override
  String get deferredAnalysisTitle => 'Krisenanalyse';

  @override
  String deferredAnalysisTrigger(String time, int tension) {
    return 'Hochspannung um $time ($tension/10).';
  }

  @override
  String get stepSituationTitle => 'Situation';

  @override
  String get stepSituationQuestion => 'Was ist passiert?';

  @override
  String get stepThoughtsTitle => 'Gedanken';

  @override
  String get stepThoughtsQuestion => 'Was habe ich gedacht?';

  @override
  String get stepFeelingsTitle => 'Gefühle';

  @override
  String get stepFeelingsQuestion => 'Wie habe ich mich gefühlt?';

  @override
  String get stepBehaviorTitle => 'Verhalten';

  @override
  String get stepBehaviorQuestion => 'Wie habe ich mich verhalten?';

  @override
  String get stepConsequencesTitle => 'Konsequenzen';

  @override
  String get stepConsequencesQuestion => 'Kurzfristig? Langfristig?';

  @override
  String get analysisInputHint => 'Hier eintragen...';

  @override
  String get dissociationHeader => 'Dissoziationsanalyse';

  @override
  String dissociationTrigger(String time) {
    return 'Dissoziation um $time';
  }

  @override
  String dissociationIntensityLabel(int level) {
    return 'Intensität $level/10';
  }

  @override
  String get dissociationSymptomsTitle => 'Dissoziative Symptome';

  @override
  String get dissociationSymptomsHint =>
      'z. B. Derealisation, Depersonalisation, Tunnelblick, Taubheit…';

  @override
  String get dissociationTriggersTitle => 'Auslöser';

  @override
  String get dissociationTriggersHint => 'Was hat die Dissoziation ausgelöst?';

  @override
  String get dissociationVulnerabilityEarlyTitle =>
      'Verwundbarkeit & Frühwarnzeichen';

  @override
  String get dissociationVulnerabilityLabel =>
      'Allgemeine Verwundbarkeitsfaktoren';

  @override
  String get dissociationVulnerabilityHint =>
      'z. B. wenig Schlaf, wenig Energie, unverarbeitete Gefühle…';

  @override
  String get dissociationEarlyWarningsLabel => 'Frühwarnzeichen';

  @override
  String get dissociationEarlyWarningsHint =>
      'z. B. enger werdendes Sichtfeld, Sprache schwer verstehbar, Taubheit…';

  @override
  String get dissociationSkillsTriedTitle => 'Skills probiert?';

  @override
  String get dissociationSkillsTriedHint =>
      'Welche Skills hast du ausprobiert?';

  @override
  String get dissociationSkillsHelpfulLabel => 'Waren die Skills hilfreich?';

  @override
  String get weeklyGoalHeader => 'Wochenziele';

  @override
  String weeklyGoalHint(int index) {
    return 'Wochenziel $index';
  }

  @override
  String get weeklyGoalsNotSet => 'Keine Wochenziele festgelegt.';

  @override
  String get lastWeekGoalsTitle => 'Letzte Woche';

  @override
  String get dailyGoalHeader => 'Tagesziele';

  @override
  String dailyGoalHint(String weekday) {
    return 'Tagesziel für $weekday';
  }

  @override
  String get dailyGoalAchievedLabel => 'Tagesziel erreicht?';

  @override
  String get dailyGoalNotSet => 'Kein Tagesziel festgelegt.';

  @override
  String get whatHappenedHeader => '1. Reflexion';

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

  @override
  String get symptomsHeader => '2. Symptome';

  @override
  String get distressLabel => 'Not / Elend';

  @override
  String get distressScale => '0 = gar nicht – 5 = sehr hoch';

  @override
  String get selfCompassionLabel => 'Selbstmitgefühl';

  @override
  String get suicidalIdeationLabel => 'Suizidgedanken';

  @override
  String suicidalIdeationWarning(int score) {
    return 'Dein Wert für Suizidgedanken liegt bei $score/6. Bitte suche dir Unterstützung von jemandem. Du musst das Protokoll nicht jetzt ausfüllen.';
  }

  @override
  String get dissociationLabel => 'Dissoziative Symptome';

  @override
  String get dissociationScale => '0 = gar nicht – 5 = sehr stark';

  @override
  String get sleepQualityLabel => 'Erholsamkeit des Schlafs';

  @override
  String get sleepQualityScale => '0 = gar nicht – 5 = ausgezeichnet';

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
  String get therapyTrustLabel => 'Vertrauen in die Therapie';

  @override
  String get therapyTrustScale => '0 = gar nicht – 5 = sehr stark';

  @override
  String get problemBehaviorHeader => '4. Problemverhalten';

  @override
  String get urgeLabel => 'Drang';

  @override
  String get actionTakenLabel => 'Handlung';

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

  @override
  String get weeklyEventsSection => 'Events der Woche';

  @override
  String get mostPleasantWeekLabel => 'Angenehmstes Ereignis der Woche';

  @override
  String get mostUnpleasantWeekLabel => 'Unangenehmstes Ereignis der Woche';

  @override
  String get mostSelfEfficaciousWeekLabel => 'Selbstwirksamer Moment der Woche';

  @override
  String weeklyHighlightFor(String title) {
    return '$title (Woche)';
  }

  @override
  String get selectFromWeek => 'Aus den Einträgen dieser Woche wählen...';

  @override
  String get customEntryOption => 'Eigener Freitext...';

  @override
  String get openEmergencyKit => 'Skillskette öffnen';

  @override
  String get emergencyKitTitle => 'Skillskette';

  @override
  String get skillTemperatureTitle => 'Kälte';

  @override
  String get skillTemperatureDetail =>
      'Halte für 30 Sekunden etwas Kaltes an deine Wangen.';

  @override
  String get skillBreathingTitle => 'Atemregulation';

  @override
  String get skillBreathingVisualDetail =>
      '4 Sekunden einatmen. 6 Sekunden ausatmen. Der Kreis visualisiert den Rhythmus.';

  @override
  String get skillReleaseTensionTitle => 'Muskelanspannung lösen';

  @override
  String get skillReleaseTensionDetail =>
      'Drücke die Füße fest in den Boden und lass dann die Schultern sinken.';

  @override
  String get callTrustedIndividual => 'Vertrauensperson';

  @override
  String get crisisLine => 'Telefonseelsorge';

  @override
  String get searchSkillsHint => 'Skills suchen...';

  @override
  String get noMatchingSkills => 'Keine passenden Skills gefunden.';

  @override
  String get startSkillChain => 'Kette starten';

  @override
  String skillChainStepOf(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get openSkillGuide => 'Anleitung öffnen';

  @override
  String get archiveSkillTooltip => 'Skill archivieren';

  @override
  String get favoritedCannotBeArchivedTooltip =>
      'Skills in der Skillskette können nicht archiviert werden.';

  @override
  String skillArchivedSnackbar(String name) {
    return 'Skill „$name“ archiviert.';
  }

  @override
  String get weeklyMatrixSection => 'Wochentabelle';

  @override
  String get matrixMetric => '';

  @override
  String get tensionPatternsSection => 'Spannungsverlauf';

  @override
  String get currentWeekLabel => 'Aktuelle Woche';

  @override
  String get previousWeekLabel => 'Vorherige Woche';

  @override
  String get reviewHighTensionThreshold => 'Hochspannung (≥ 7)';

  @override
  String get dailyEntriesLabel => 'Tageseinträge';

  @override
  String get reviewCrisisSummaryTitle => 'Krisenanalysen der Woche';

  @override
  String get reviewDissociationSummaryTitle => 'Dissoziationstagebuch';

  @override
  String get seeDissociationDiary => 'siehe Dissoziationstagebuch';

  @override
  String get reviewSkillsBehaviorTitle => 'Skills & Problemverhalten';

  @override
  String get reviewCompletenessTitle => 'Vollständigkeit der Woche';

  @override
  String get reviewDaysSinceTitle => 'Tage seit Problemverhalten';

  @override
  String reviewDaysSinceLabel(String behavior) {
    return 'Tage ohne $behavior';
  }

  @override
  String get reviewSelectBehaviorLabel => 'Problemverhalten auswählen';

  @override
  String get reviewNoBehaviorActionYet => 'Bisher noch nicht aufgetreten';

  @override
  String get review28DaysSubtitle => 'Letzte 4 Wochen (28 Tage)';

  @override
  String get reviewCurveLabel => 'Kurve';

  @override
  String get reviewLogLabel => 'Protokoll';

  @override
  String get reviewThoughtDays => 'Dran gedacht';

  @override
  String get reviewTriedDays => 'Probiert';

  @override
  String get reviewAvgHelpfulness => 'Ø Ausprobiert';

  @override
  String get reviewAvgUrge => 'Ø Drang';

  @override
  String get reviewActionDays => 'Handlung';

  @override
  String get exportVectorPdfTooltip =>
      'Wochenprotokoll und Spannungskurven als PDF exportieren';

  @override
  String reviewPdfSaved(String path) {
    return 'PDF gespeichert unter $path';
  }

  @override
  String get openPdfAction => 'Öffnen';

  @override
  String get globalSettingsTitle => 'Globale Einstellungen';

  @override
  String get goalsSettingsTitle => 'Tagesziel-Einstellungen';

  @override
  String get curveSettingsTitle => 'Spannungskurven-Einstellungen';

  @override
  String get logSettingsTitle => 'Protokoll-Einstellungen';

  @override
  String get reviewSettingsTitle => 'Auswertungs-Einstellungen';

  @override
  String get languageSection => 'Sprache';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get languageEn => 'English';

  @override
  String get languageDe => 'Deutsch';

  @override
  String get themeSystemRegular => 'Systemstandard (klassisch)';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get defaultTabTitle => 'Tab bei App-Start';

  @override
  String get userNameLabel => 'Name';

  @override
  String get userNameHint => 'Namen eingeben (optional)';

  @override
  String get dayCycleTitle => 'Dein Tageszyklus';

  @override
  String get dayCycleSubtitle =>
      'Wähle, wann dein 24-Stunden-Tag beginnt. Die Spannungskurve wird dementsprechend angepasst.';

  @override
  String get saveDayCycle => 'Tageszyklus speichern';

  @override
  String get showTensionDotNumbersLabel =>
      'Zahlen auf Spannungspunkten anzeigen';

  @override
  String get showDissociationDiaryLabel => 'Dissoziationstagebuch aktivieren';

  @override
  String get showDissociationDiarySubtitle =>
      'Ermöglicht bei Hochspannungsanalysen die Auswahl des Dissoziations-Fragebogens sowie den Export im Wochenrückblick und PDF.';

  @override
  String get curveLockSection => 'Kurvensperre';

  @override
  String get curveLockSubtitle =>
      'Schützt vergangene Tage vor versehentlichen Änderungen.';

  @override
  String get curveLockAllOff => 'Nichts sperren';

  @override
  String get curveLockAllOffDesc => 'Sperrt keine Tage.';

  @override
  String get curveLockOnIfEntry => 'Vergangene Tage mit Einträgen';

  @override
  String get curveLockOnIfEntryDesc =>
      'Sperrt vergangene Tage mit mindestens einem Eintrag.';

  @override
  String get curveLockAllOn => 'Vergangene Tage';

  @override
  String get curveLockAllOnDesc => 'Sperrt alle vergangenen Tage.';

  @override
  String get curveLockLockedTooltip => 'Kurve entsperren?';

  @override
  String get curveLockUnlockedTooltip => 'Kurve sperren?';

  @override
  String get curveLockOpenTooltip => 'Nicht gesperrt';

  @override
  String get goalsLockSection => 'Zielsperre';

  @override
  String get goalsLockSubtitle =>
      'Schützt vergangene Ziele vor versehentlichen Änderungen.';

  @override
  String get goalsLockStrict => 'Vergangene Tage & Wochen';

  @override
  String get goalsLockStrictDesc =>
      'Sperrt alle vergangenen Tages- und Wochenziele.';

  @override
  String get goalsLockEmptyUnlocked => 'Ausgefüllte vergangene Tage & Wochen';

  @override
  String get goalsLockEmptyUnlockedDesc =>
      'Sperrt alle ausgefüllten, vergangenen Tages- und Wochenziele.';

  @override
  String get goalsLockPastWeeksOnly => 'Vergangene Wochen';

  @override
  String get goalsLockPastWeeksOnlyDesc =>
      'Sperrt alle Ziele außerhalb der aktuellen Woche.';

  @override
  String get goalsLockPastWeeksEmptyUnlocked => 'Ausgefüllte vergangene Wochen';

  @override
  String get goalsLockPastWeeksEmptyUnlockedDesc =>
      'Sperrt alle ausgefüllten Ziele außerhalb der aktuellen Woche.';

  @override
  String get goalsLockAllOff => 'Nichts sperren';

  @override
  String get goalsLockAllOffDesc => 'Sperrt keine Ziele.';

  @override
  String get logLockSection => 'Protokoll-Sperre';

  @override
  String get logLockSubtitle =>
      'Schützt vergangene Protokolle vor versehentlichen Änderungen.';

  @override
  String get logLockPastDays => 'Vergangene Tage';

  @override
  String get logLockPastDaysDesc => 'Sperrt alle vergangenen Tagesprotokolle.';

  @override
  String get logLockAllOff => 'Nichts sperren';

  @override
  String get logLockAllOffDesc => 'Sperrt keine Tagesprotokolle.';

  @override
  String get allowPartialToggleLabel => '„Teilweise“ (~) erlauben';

  @override
  String get allowPartialThoughtLabel =>
      '„Teilweise“ (~) bei „Dran gedacht“ erlauben';

  @override
  String get allowPartialActionLabel =>
      '„Teilweise“ (~) bei „Handlung“ erlauben';

  @override
  String get layoutCustomizationTitle => 'Protokoll-Aufbau & Felder';

  @override
  String get customizeLayoutButton => 'Layout anpassen';

  @override
  String get resetLayoutConfirm =>
      'Alle Felder und Bereiche auf das DBT-Standardlayout zurücksetzen?';

  @override
  String get addField => 'Eigenes Feld hinzufügen';

  @override
  String get editItem => 'Eintrag bearbeiten';

  @override
  String get fieldTitle => 'Name des Feldes';

  @override
  String get fieldType => 'Feldtyp';

  @override
  String get typeText => 'Freitext';

  @override
  String get typeScale => 'Skala-Schieberegler';

  @override
  String get typeToggle => 'Ja/Nein-Auswahl';

  @override
  String get typeNumber => 'Zahlenfeld';

  @override
  String get hintBehavior => 'z. B. Selbstverletzung';

  @override
  String get hintSkill => 'z. B. Gedankenstopp';

  @override
  String get weeklyHighlightTitleLabel => 'Wochentitel (optional)';

  @override
  String get weeklyHighlightTitleHint => 'z. B. Schönstes Erlebnis der Woche';

  @override
  String get deleteCustomItemTitle => 'Kategorie endgültig löschen?';

  @override
  String deleteCustomItemConfirm(String title) {
    return 'Möchtest du „$title“ wirklich endgültig löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get nameCannotBeBlankOrDuplicate =>
      'Name muss angegeben werden und darf nicht bereits existieren.';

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
  String get scaleStepValuesSubtitle =>
      'Beschreibe, was jede Zahl bedeutet (Optional):';

  @override
  String get colorPositiveGreen => 'Grün';

  @override
  String get colorDefault => 'Standard';

  @override
  String get colorAmber => 'Gelb / Warnung';

  @override
  String get colorCoral => 'Rot / Kritisch';

  @override
  String get substantiveMeaningHint => 'Bedeutung eingeben...';

  @override
  String get unitLabel => 'Einheit (optional)';

  @override
  String get unitHint => 'z. B. ml, kg, €';

  @override
  String get unitPrefixLabel => 'Einheit vor dem Wert anzeigen';

  @override
  String get unitPreLabel => 'vor';

  @override
  String get unitPostLabel => 'nach';

  @override
  String get numberRangeLabel => 'Zahlenbereich (optional)';

  @override
  String get numberMinLabel => 'Minimum';

  @override
  String get numberMaxLabel => 'Maximum';

  @override
  String get invalidNumberRange =>
      'Bitte gültige ganze Zahlen mit Minimum < Maximum eingeben.';

  @override
  String get placeholderTextLabel => 'Platzhaltertext (optional)';

  @override
  String get placeholderTextHint => 'z. B. Was ist passiert?';

  @override
  String get numberStepsLabel => '+/- Tooltips (optional)';

  @override
  String get numberStepsHint => 'z. B. -100, -10, 10, 100';

  @override
  String get invalidNumberSteps =>
      'Tooltips müssen kommagetrennte, ganze Zahlen != 0 sein (z. B. -10, 10).';

  @override
  String get customizeReviewLayoutTitle => 'Auswertung anpassen';

  @override
  String get reviewBehaviorSection => 'Darstellung & Verhalten';

  @override
  String get reviewCollapseIncompleteGoals =>
      'Wochenziele in laufender Woche eingeklappt starten';

  @override
  String get reviewCollapseIncompleteEvents =>
      'Events der Woche in laufender Woche eingeklappt starten';

  @override
  String get reviewShowDailyGoals => 'Tagesziele unter Wochenzielen anzeigen';

  @override
  String get reviewShowDailyEntries =>
      'Tägliche Einträge unter Events der Woche anzeigen';

  @override
  String get notificationsSectionTitle => 'Benachrichtigungen';

  @override
  String get addNotification => 'Erinnerung hinzufügen';

  @override
  String get noNotificationsConfigured =>
      'Keine Benachrichtigungen eingerichtet.';

  @override
  String get deleteNotificationTooltip => 'Erinnerung löschen';

  @override
  String remindersActiveSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Erinnerungen aktiv',
      one: '1 Erinnerung aktiv',
    );
    return '$_temp0';
  }

  @override
  String get goalNotificationsSubtitle =>
      'Erinnern dich daran, dein Tagesziel festzulegen.';

  @override
  String get curveNotificationsSubtitle =>
      'Erinnern dich daran, deine aktuelle Spannung einzutragen.';

  @override
  String get logNotificationsSubtitle =>
      'Erinnern dich daran, das Tagesprotokoll auszufüllen und dein Tagesziel abzuhaken.';

  @override
  String get notificationsUnavailableLinux =>
      'Wiederkehrende Benachrichtigungen sind auf diesem Gerät nicht verfügbar.';

  @override
  String get notificationsUnavailable =>
      'Benachrichtigungen sind auf diesem Gerät nicht verfügbar.';

  @override
  String get crisisSafetySection => 'Krisensicherheit';

  @override
  String get popupRecencyWindow => 'Zeitfenster für Skills-Popup';

  @override
  String get minutesUnit => 'Min.';

  @override
  String get showContactsSwitch =>
      'Buttons für Vertrauensperson und Krisentelefon anzeigen';

  @override
  String get trustedContactNumberLabel => 'Nummer der Vertrauensperson';

  @override
  String get crisisHotlineNumberLabel => 'Krisentelefon-Nummer';

  @override
  String get notSetLabel => 'Nicht festgelegt';

  @override
  String defaultNumberHint(String number) {
    return 'Standard: $number';
  }

  @override
  String get phoneNumberHint => 'Telefonnummer eingeben';

  @override
  String get invalidPhoneNumber =>
      'Bitte eine gültige Telefonnummer (mindestens 3 Ziffern) eingeben.';

  @override
  String numberCopiedSnackbar(String number) {
    return '$number in die Zwischenablage kopiert';
  }

  @override
  String get backupSectionTitle => 'Sicherung & Export';

  @override
  String get backupSectionSubtitle =>
      'Erstelle ein verschlüsseltes Backup deiner Daten oder stelle ein vorhandenes wieder her.';

  @override
  String get exportBackup => 'Backup exportieren';

  @override
  String get restoreBackup => 'Backup wiederherstellen';

  @override
  String get backupPasswordTitle => 'Backup-Passwort';

  @override
  String get backupPasswordHint =>
      'Erforderlich zur Verschlüsselung und Wiederherstellung des Backups.';

  @override
  String backupSaved(String path) {
    return 'Verschlüsseltes Backup gespeichert unter $path';
  }

  @override
  String backupFailed(String error) {
    return 'Backup fehlgeschlagen: $error';
  }

  @override
  String get backupRestored =>
      'Backup wiederhergestellt. Starte logbook neu, um die Einträge zu aktualisieren.';

  @override
  String get backupRestoreFailed =>
      'Backup konnte nicht wiederhergestellt werden. Bitte prüfe Passwort und Datei.';

  @override
  String get privateByDesignTitle => 'Datenschutzhinweis';

  @override
  String get privateByDesignBody =>
      'Deine Einstellungen und Daten sind nur der lokalen Datenbank gespeichert. Die App stellt keine Verbindung zu externen Servern her.';

  @override
  String get pdfWeeklyProtocolTitle => 'Wochenprotokoll';

  @override
  String pdfWeekOf(int day, int month, int year) {
    return 'Woche vom $day.$month.$year';
  }

  @override
  String get pdfMostPleasantWeek => 'Angenehmstes Ereignis der Woche:';

  @override
  String get pdfMostUnpleasantWeek => 'Unangenehmstes Ereignis der Woche:';

  @override
  String get pdfMostSelfEfficaciousWeek => 'Selbstwirksamer Moment der Woche:';

  @override
  String pdfWeeklyHighlightFor(String title) {
    return '$title (Woche):';
  }

  @override
  String get pdfTensionCurveTitle => 'Spannungskurve';

  @override
  String get pdfTensionScaleLabel => 'Spannung 1 - 10';

  @override
  String pdfHourlyPointsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Spannungspunkte erfasst.',
      one: '1 Spannungspunkt erfasst.',
    );
    return '$_temp0';
  }

  @override
  String get pdfNoPointsLogged => 'Keine Spannungspunkte erfasst.';

  @override
  String get pdfDayCycle => 'Tageszyklus';

  @override
  String get pdfGoalsAndNotesTitle => 'Wochen- & Tagesziele';

  @override
  String get pdfTherapistNotesLabel => 'Notizen Therapeut:in';

  @override
  String get pdfBezugspflegeNotesLabel => 'Notizen Bezugspflege';

  @override
  String get pdfGoalColumnLabel => 'Ziel';

  @override
  String get pdfStatusColumnLabel => 'Status';

  @override
  String get pdfDissociationTitle => 'Dissoziationstagebuch';

  @override
  String get pdfColDateTime => 'Datum/Uhrzeit';

  @override
  String get pdfColSymptoms => 'Dissoziative Symptome';

  @override
  String get pdfColIntensity => 'Intensität 1 - 10';

  @override
  String get pdfColVulnerability => 'Allgemeine Verwundbarkeit';

  @override
  String get pdfColTriggers => 'Auslöser';

  @override
  String get pdfColEarlyWarnings => 'Frühwarnzeichen';

  @override
  String get pdfColConsequences => 'Folgen';

  @override
  String get pdfColSkillsHelpful => 'Skills probiert?\nWie hilfreich?';

  @override
  String get notificationLogTitle => 'Tagesprotokoll';

  @override
  String get notificationLogBody =>
      'Denke daran, dein Tagesprotokoll auszufüllen und dein Tagesziel zu überprüfen.';

  @override
  String get notificationLogChannelName => 'Tagesprotokoll-Erinnerungen';

  @override
  String get notificationLogChannelDescription =>
      'Erinnerungen, dein Tagesprotokoll auszufüllen.';

  @override
  String get notificationCurveTitle => 'Spannungskurve';

  @override
  String get notificationCurveBody => 'Wie hoch ist deine Spannung gerade?';

  @override
  String get notificationCurveChannelName => 'Spannungskurve-Erinnerungen';

  @override
  String get notificationCurveChannelDescription =>
      'Erinnerungen, dein aktuelles Spannungsniveau einzutragen.';

  @override
  String get notificationGoalTitle => 'Tagesziel festlegen';

  @override
  String get notificationGoalBody =>
      'Was möchtest du heute erreichen oder umsetzen?';

  @override
  String get notificationGoalChannelName => 'Tagesziel';

  @override
  String get notificationGoalChannelDescription =>
      'Erinnerungen, dein Tagesziel festzulegen.';
}
