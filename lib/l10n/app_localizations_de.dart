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
  String get whatHappenedHeader => 'Reflexion';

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
  String get symptomsHeader => 'Symptome';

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
  String get newWaysHeader => 'Neue Wege';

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
  String get problemBehaviorHeader => 'Problemverhalten';

  @override
  String get urgeLabel => 'Drang';

  @override
  String get actionTakenLabel => 'Handlung';

  @override
  String get dailyProtocolSectionHeader => 'Einflussfaktoren';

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
  String get weekStartTitle => 'Wochenbeginn';

  @override
  String get weekStartDialogTitle => 'Erster Tag der Woche';

  @override
  String get weekStartShiftTitle => 'Bestehende Wochendaten verschieben?';

  @override
  String weekStartShiftBody(String startDay, String endDay) {
    return 'Wähle, ob bestehende Wochenziele rückwärts oder vorwärts in die neuen $startDay – $endDay-Wochen verschoben werden sollen. Wochenhighlights bleiben automatisch bei der Woche ihres jeweiligen Tages.';
  }

  @override
  String weekStartShiftBackward(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return 'Rückwärts (-$days $_temp0)';
  }

  @override
  String weekStartShiftForward(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return 'Vorwärts (+$days $_temp0)';
  }

  @override
  String get showTensionDotNumbersLabel =>
      'Zahlen auf Spannungspunkten anzeigen';

  @override
  String get showDissociationDiaryLabel =>
      'Dissoziations-Funktionen aktivieren';

  @override
  String get showDissociationDiarySubtitle =>
      'Aktiviert das Dissoziationstagebuch, die Antidissoziations-Skillskette, den Dissoziations-Tab in Skills, und die dazugehörige Seite im PDF-Export.';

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
  String get privacyPolicyLinkLabel =>
      'Vollständige Datenschutzerklärung lesen';

  @override
  String get medicalDisclaimerTitle => 'Kein Medizinprodukt';

  @override
  String get medicalDisclaimerBody =>
      'Logbook dient als digitales Tagebuch zur persönlichen Unterstützung im Rahmen einer DBT-Therapie. Die App ist kein Medizinprodukt und ersetzt keine professionelle ärztliche, psychotherapeutische oder notfallmedizinische Behandlung.';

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

  @override
  String get skillsChainTitle => 'Skillskette';

  @override
  String get skillsChainHighStressTitle => 'Hochspannungs-Skillskette';

  @override
  String get skillsChainDissociationTitle => 'Antidissoziations-Skillskette';

  @override
  String get skillsTabHighTension => 'Hochspannung';

  @override
  String get skillsTabDissociation => 'Dissoziation';

  @override
  String get skillsCustomDeleteBlockedInOtherChain =>
      'Kann nicht gelöscht werden: wird in der Skillskette des anderen Tabs verwendet.';

  @override
  String skillsCustomDeleteOtherTabWarning(String name) {
    return '„$name“ ist im anderen Tab noch aktiv. Beim Löschen wird der Skill in beiden Tabs entfernt.';
  }

  @override
  String get skillsChainSubtitle =>
      'Tippe einen Skill an, um die Anleitung zu öffnen.';

  @override
  String get skillsChainEmergencySubtitle =>
      'Tippe einen Skill an, um die Anleitung zu öffnen:';

  @override
  String get skillsSwipeToSwitchChainHint =>
      'Wische links oder rechts zum Wechseln';

  @override
  String get skillsCrisisCategoryTitle => 'Hochstress (> 70%)';

  @override
  String get skillsCrisisCategorySubtitle => 'Skills für akute Hochspannung';

  @override
  String get skillsStressToleranceCategoryTitle => 'Krisenbewältigung';

  @override
  String get skillsStressToleranceCategorySubtitle =>
      'Skills für sinnvolles Handeln in schwierigen Situationen';

  @override
  String get skillsEmotionCategoryTitle => 'Gefühlsregulation';

  @override
  String get skillsEmotionCategorySubtitle =>
      'Skills zum Verstehen und Versorgen von Emotionen';

  @override
  String get skillsMindfulnessCategoryTitle => 'Achtsamkeitsübungen';

  @override
  String get skillsMindfulnessCategorySubtitle =>
      'Skills zur Steigerung der Präsenz und Selbstwahrnehmung.';

  @override
  String get skillsEmptyCategory =>
      'Keine Skills in dieser Kategorie aktiv. Klicke auf [+], um Skills hinzuzufügen.';

  @override
  String get skillsCustomBadge => 'Eigener Skill';

  @override
  String get skillsAddSkillTooltip => 'Skill hinzufügen';

  @override
  String get skillsAssignToChainTooltip => 'In Skillskette einordnen';

  @override
  String get skillsAssignToHighStressTooltip =>
      'In Hochspannungs-Skillskette einordnen';

  @override
  String get skillsAssignToDissociationTooltip =>
      'In Antidissoziations-Skillskette einordnen';

  @override
  String get skillsAssignSheetTitle => 'In Skillskette einordnen';

  @override
  String get skillsAssignHighStressSheetTitle => 'Hochspannungs-Skillskette';

  @override
  String get skillsAssignDissociationSheetTitle =>
      'Antidissoziations-Skillskette';

  @override
  String get skillsAssignSelectedPrefix => 'Ausgewählt:';

  @override
  String get skillsAssignRecommendation =>
      'Empfehlung: Nutze Slot 1–3 für Hochstress-Skills (> 70%) und Slot 4–5 (optional) für Krisenbewältigung oder Gefühlsregulation.';

  @override
  String get skillsAssignDissociationRecommendation =>
      'Ordne Erdungs- und Sinnesskills zu, die dir bei Dissoziation zurück ins Hier und Jetzt helfen.';

  @override
  String get skillsSlot1Rec =>
      'Slot 1: Hochstress (z. B. Sensorischer Notstopp)';

  @override
  String get skillsSlot2Rec =>
      'Slot 2: Hochstress (z. B. Körper beruhigen / Atem)';

  @override
  String get skillsSlot3Rec =>
      'Slot 3: Hochstress (z. B. Kognitive Ablenkung / Bewegung)';

  @override
  String get skillsSlot4Rec => 'Slot 4: Krisenbewältigung / Gefühlsregulation';

  @override
  String get skillsSlot5Rec =>
      'Slot 5 (optional): Krisenbewältigung / Gefühlsregulation';

  @override
  String get skillsSlotUnassigned => 'Noch nicht belegt';

  @override
  String get skillsAddSheetTitle => 'Skill hinzufügen';

  @override
  String get skillsFromTemplatesTitle => 'Aus Vorlagen wählen:';

  @override
  String get skillsAllTemplatesAdded =>
      'Alle vordefinierten Skills dieser Kategorie sind bereits aktiv.';

  @override
  String get skillsCreateCustomButton => 'Eigenen Skill erstellen';

  @override
  String get skillsCreateCustomTitle => 'Eigenen Skill erstellen';

  @override
  String get skillsCustomNameLabel => 'Name des Skills';

  @override
  String get skillsCustomChooseIcon => 'Symbol wählen:';

  @override
  String get skillsCustomDescLabel => 'Beschreibung / Anleitung';

  @override
  String get skillsCustomCancelAction => 'Abbrechen';

  @override
  String get skillsCustomCreateAction => 'Erstellen';

  @override
  String get skillsCustomDeleteAction => 'Skill löschen';

  @override
  String get skillsCustomInstructionsTitle => 'Deine persönliche Anleitung:';

  @override
  String get skillsCustomNoDesc => 'Keine zusätzliche Beschreibung hinterlegt.';

  @override
  String get skillsTimerStartLabel => 'Timer starten';

  @override
  String get skillsAddCustomSubSkillButton => 'Eigene Option hinzufügen';

  @override
  String get skillsCustomSubSkillTitleLabel => 'Titel';

  @override
  String get skillsCustomSubSkillDescLabel => 'Kurze Beschreibung';

  @override
  String get skillsCustomSubSkillCategoryLabel => 'Sinn / Bereich';

  @override
  String get skillsCustomSubSkillTimerLabel => 'Timer in Sekunden (optional)';

  @override
  String get skillsPacedBreathingRhythm => 'Atemrhythmus';

  @override
  String get skillsPacedInhale => 'Einatmen...\n(3 Sek.)';

  @override
  String get skillsPacedHold => 'Halten...\n(1 Sek.)';

  @override
  String get skillsPacedExhale => 'Ausatmen...\n(5 Sek.)';

  @override
  String get skillsPacedPause => 'Atempause...\n(1 Sek.)';

  @override
  String get skillsPacedReady => 'Bereit\nzum Atmen';

  @override
  String get skillsPacedStart => 'Atemrhythmus starten';

  @override
  String get skillsPacedStop => 'Atemkreis pausieren';

  @override
  String get skillsPacedVagusNote =>
      'Verlängertes Ausatmen senkt Puls und Blutdruck.';

  @override
  String get skillsWallsitsInstructionsTitle => 'Anleitung:';

  @override
  String get skillsWallsitsInstructions =>
      '1. Stelle dich mit dem Rücken flach an eine freie Wand.\n2. Rutsche nach unten, bis deine Oberschenkel waagerecht sind (Knie im 90°-Winkel).\n3. Lasse die Arme locker hängen (nicht auf den Oberschenkeln abstützen!).\n4. Halte die Position und richte deine gesamte Aufmerksamkeit auf das Muskelbrennen in den Oberschenkeln.';

  @override
  String get skillsWallsitsGoal => 'Ziel: 60 Sekunden';

  @override
  String get skillsWallsitsStart => 'Timer starten (60s)';

  @override
  String get skillsWallsitsStop => 'Timer stoppen';

  @override
  String get skillsMathNote => 'Rechne die folgende Kette immer weiter.';

  @override
  String get skillsDistractionMathModeTitle => 'Rechenkette';

  @override
  String get skillsDistractionWordsModeTitle => 'Wortfindung';

  @override
  String get skillsDistractionWordsPrefix =>
      'Finde im Kopf so viele Wörter wie möglich mit';

  @override
  String get skillsDistractionWordsConnector => 'aus der Kategorie';

  @override
  String get skillsDistractionWordLetters => 'ABDEFGHIJKLMNOPQRSTUVWZ';

  @override
  String get skillsDistractionGameModeTitle => 'Mini-Laufspiel';

  @override
  String get skillsDistractionGameHint =>
      'Tippe auf „Springen“, um über Blöcke zu springen.';

  @override
  String get skillsDistractionGameStart => 'Spiel starten';

  @override
  String get skillsDistractionGameJump => 'Springen';

  @override
  String get skillsDistractionGameRestart => 'Neu starten';

  @override
  String get skillsPmrTenseTitle => 'Anspannen!';

  @override
  String get skillsPmrReleaseTitle => 'Entspannen...';

  @override
  String get skillsPmrReadyTitle => 'Bereit machen für PMR';

  @override
  String get skillsPmrReadyDetail =>
      '5 Sekunden maximale Anspannung, gefolgt von 15 Sekunden Entspannung.';

  @override
  String get skillsPmrStartButton => 'Übung starten';

  @override
  String get skillsPmrCompletedTitle => 'Alle Muskelgruppen abgeschlossen!';

  @override
  String get skillsGroundingPrompt => 'Schließe die Stufen nacheinander ab:';

  @override
  String get skillsOppositePrompt => 'Welche Emotion spürst du gerade?';

  @override
  String get skillsEmotionWaveNote =>
      'Eine aktuelle Gefühlsintensität hält oft nur etwa 60 bis 90 Sekunden an, wenn man sie wie eine Welle durch den Körper strömen lässt, ohne sie durch neue Gedanken weiter anzufachen. Wiederhole die Übung, wenn nötig.';

  @override
  String get skillsEmotionWave90s => '90 Sekunden';

  @override
  String get skillsEmotionWaveStart => 'Welle reiten';

  @override
  String get skillsEmotionWaveStop => 'Surfen beenden';

  @override
  String get skillsRadicalAcceptanceFormulaTitle => 'Grundkonzept:';

  @override
  String get skillsRadicalAcceptanceFormula => '„Und so ist das jetzt gerade.“';

  @override
  String get skillsRadicalAcceptanceDetail =>
      'Radikale Akzeptanz beschreibt eine annehmende Haltung gegenüber unveränderlichen Tatsachen und der darauf bezogenen Emotionen.\nSie bedeutet nicht, eine Situation gutzuheißen oder aufzugeben, sondern dass du sinnlose Kämpfe gegen unveränderliche Tatsachen beendest, um wieder handlungsfähig zu werden.';

  @override
  String get skillsWillingHandsTitle => 'Innere Bereitschaft';

  @override
  String get skillsWillingHandsDetail =>
      'Annehmende Zugewandtheit zum Leben: wach und offen sein, das tun, was gerade notwendig und möglich ist, und auf Wise Mind hören, statt „mit dem Kopf durch die Wand“.\n\nLege die Unterarme locker ab, öffne beide Handflächen nach oben und lass die Schultern sinken.';

  @override
  String get skillsHalfSmileTitle => 'Anleitung';

  @override
  String get skillsHalfSmileDetail =>
      'Entspanne Stirn, Kinn, Nacken und Schultern (kurz anspannen und lockerlassen). Hebe die Mundwinkel leicht an, damit ein mildes Lächeln entsteht, das von außen kaum sichtbar, von innen jedoch deutlich spürbar ist.';

  @override
  String get skillsWhatMakesDifferenceIntro =>
      'Prüfe bewusst, was heute anders ist als damals. Welche Unterschiede gibt es in diesen Bereichen? Ist ein altes Gefühlsnetzwerk aktiv?';

  @override
  String get skillsWhatMakesDifferenceTodayHeader => 'Bereich';

  @override
  String get skillsWhatMakesDifferenceThenHeader =>
      'Frage zum Unterschied (Heute vs. Damals)';

  @override
  String get skillsProsConsProblemHeader => 'Problemverhalten';

  @override
  String get skillsProsConsSkillsHeader => 'Skillsanwendung';

  @override
  String get skillsProsConsProsLabel => 'Vorteile (Pro)';

  @override
  String get skillsProsConsConsLabel => 'Nachteile (Contra)';

  @override
  String get skillsProsConsShortTermLabel => 'Kurzfristig';

  @override
  String get skillsProsConsLongTermLabel => 'Langfristig';

  @override
  String get skillsProsConsEmptyHint => 'Eigene Punkte eintragen …';

  @override
  String get skillsOldWayTitle => 'Alter Weg';

  @override
  String get skillsOldWayDetail =>
      'Selbstschädigung, Suchtmittel, Isolation, Schuldzuweisung.';

  @override
  String get skillsNewWayTitle => 'Neuer Weg';

  @override
  String get skillsNewWayDetail =>
      'Skills anwenden, Selbstachtung, langfristige Lebensziele.';

  @override
  String get skillsPositiveEventsTitle => 'Mögliche Gegengewichte';

  @override
  String get skillsWiseMindNote =>
      'Der Weise Geist ist die innere Mitte: Die Integration aus Verstandesgeist (Logik, Fakten) und Gefühlsgeist (Emotionen, Wünsche).';

  @override
  String get skillsWiseMindImpulseTitle => 'Zentrierungs-Impuls:';

  @override
  String get skillsWiseMindImpulse =>
      '„Atme tief in den Bauchraum. Verweile kurz in der Pause nach dem Ausatmen und frage dich: Was rät mir mein Wise Mind?“';

  @override
  String get skillsWiseMindButton => '60s Stille & Reflexion';

  @override
  String get skillsConnectionTetherTitle =>
      'Das unsichtbare Band (Beziehungsanker):';

  @override
  String get skillsConnectionTetherDetail =>
      '1. Schließe für einen Moment die Augen.\n2. Denke an einen Menschen (oder ein Haustier), der dir wohlgesonnen ist: Eine Freundin, Haustier, Partner oder ein Familienmitglied.\n3. Stelle dir ein feines, leuchtendes Band vor, das von deinem Herzen direkt zu dieser Person führt.\n4. Spüre: Diese Verbindung reißt nicht ab, nur weil ihr gerade räumlich getrennt seid. Du bist nicht allein.';

  @override
  String get skillsJustNoticeNote =>
      'Registriere reine Sinneswahrnehmungen, ohne sie mit Wertungen zu versehen. Keine Beschreibungen, keine Urteile.';

  @override
  String get skillsJustNotice2Min => '2 Minuten anwesend sein';

  @override
  String get skillsJustNoticeStart => 'Starten';

  @override
  String get skillsJustNoticeStop => 'Stoppen';

  @override
  String get skillsOneMindfullyNote =>
      'Tue etwas mit ungeteilter Aufmerksamkeit. Wenn deine Gedanken abschweifen: bemerke es, ohne zu urteilen und kehre zur Aufgabe zurück.';

  @override
  String get skillsOneMindfully3Min => '3 Minuten Fokus';

  @override
  String get skillsOneMindfullyStart => '3-Minuten-Fokus starten';

  @override
  String get skillsOneMindfullyStop => 'Fokus beenden';

  @override
  String get skillsBodyscanBack => 'Zurück';

  @override
  String get skillsBodyscanNext => 'Weiter zum nächsten Bereich';

  @override
  String get skillsBreathAwarenessNote =>
      'Beobachte den Atem. Zähle nach jeder Ausatmung: 1, 2, ... bis 20. Wenn du abgelenkt wirst, beginne wieder bei 1.';

  @override
  String get skillsLeavesOnStreamNote =>
      'Stelle dir einen ruhig dahinfließenden Bach im Wald vor. Wann immer ein Gedanke auftaucht, setze ihn auf ein herabfallendes Blatt und schaue zu, wie er flussabwärts treibt.';

  @override
  String get skillsLeavesOnStreamHint => 'Belastenden Gedanken eingeben...';

  @override
  String get skillsOppositeActionTitle => 'Entgegengesetzte Handlung';

  @override
  String get skillsActionUrgeTitle => 'Handlungsdrang';

  @override
  String get skillsBackToEmotions => 'Zurück zur Übersicht';

  @override
  String get skillsBreathTapCircleHint => 'Kreis antippen zum Weiterzählen';

  @override
  String get skillsEditCustomTitle => 'Skill bearbeiten';

  @override
  String get skillsCustomSaveAction => 'Speichern';

  @override
  String get skillsMathStartBoxInstruction => 'Merke dir diese Startzahl.';

  @override
  String get skillsMathStep1BoxTitle => '– 3';

  @override
  String get skillsMathStep1BoxInstruction => '3 abziehen';

  @override
  String get skillsMathStep2BoxTitle => '× 2';

  @override
  String get skillsMathStep2BoxInstruction => 'Mit 2 multiplizieren';

  @override
  String get skillsMathCycleRepeatInstruction =>
      'Wiederhole den Kreislauf im Kopf: – 3, dann × 2, dann – 3, dann × 2 ...';

  @override
  String get skillsMathNewStartNumberButton => 'Neue Startzahl';

  @override
  String get skillsLeavesEmptyPrompt =>
      'Schreibe einen Gedanken oben hinein,\num ihn auf ein Blatt im Fluss zu setzen.';

  @override
  String get skillsPmrNextGroup => 'Nächste Gruppe';

  @override
  String get skillsPmrBodyPartsTitle => 'Muskelgruppen in Reihenfolge:';

  @override
  String get skillsRadicalAcceptanceStatementsTitle =>
      'Beispielsätze zur radikalen Akzeptanz:';

  @override
  String get skillsSensoryShowFavoritesOnly => 'Nur Favoriten anzeigen';

  @override
  String get skillsSensoryNoFavorites =>
      'Noch keine favorisierten Sinnesreize in dieser Kategorie.';

  @override
  String skillsSlotAssignedSnackbar(String name, int slot) {
    return '„$name“ wurde Slot $slot der Skillskette zugewiesen.';
  }

  @override
  String skillsTemplateAddedSnackbar(String name) {
    return '„$name“ hinzugefügt.';
  }

  @override
  String skillsCustomCreatedSnackbar(String name) {
    return 'Eigener Skill „$name“ erstellt.';
  }

  @override
  String skillsCustomDeletedSnackbar(String name) {
    return '„$name“ entfernt.';
  }

  @override
  String skillsWallsitsRemaining(int sec) {
    return '$sec Sekunden';
  }

  @override
  String skillsDistractionMathRule(int sub) {
    return 'Regel: − $sub, dann × 2 (endlos im Kopf fortführen)';
  }

  @override
  String skillsDistractionWordsPrompt(String letter, String category) {
    return 'Finde im Kopf so viele Wörter wie möglich mit „$letter“ aus der Kategorie: $category';
  }

  @override
  String skillsDistractionGameScore(int score) {
    return 'Punkte: $score';
  }

  @override
  String skillsDistractionGameBest(int best) {
    return 'Allzeit-Rekord: $best';
  }

  @override
  String skillsDistractionGameOver(int score) {
    return 'Vorbei! Punkte: $score';
  }

  @override
  String skillsPmrTenseDetail(int sec) {
    return 'Halte die Anspannung noch $sec Sekunden!';
  }

  @override
  String skillsPmrReleaseDetail(int sec) {
    return 'Lass schlagartig alles locker und achte auf die Empfindungen. Noch $sec Sekunden nachspüren.';
  }

  @override
  String skillsPmrNextGroupHint(String group) {
    return 'Nächste Gruppe: $group';
  }

  @override
  String skillsEmotionWaveRemaining(int sec) {
    return '$sec Sekunden';
  }

  @override
  String skillsWiseMindSeconds(int sec) {
    return '$sec s';
  }

  @override
  String skillsJustNoticeSeconds(int sec) {
    return '$sec Sekunden';
  }

  @override
  String skillsOneMindfullySeconds(int sec) {
    return '$sec Sekunden';
  }

  @override
  String skillsCustomEditedSnackbar(String name) {
    return 'Skill „$name“ gespeichert.';
  }

  @override
  String skillsMathStartBoxTitle(int val) {
    return 'Startzahl: $val';
  }

  @override
  String skillsSensoryShowAll(int count) {
    return 'Alle anzeigen ($count)';
  }

  @override
  String get skillsSkillNameSensoryStimuli => 'Starke Sinnesreize';

  @override
  String get skillsSkillNamePacedBreathing => 'Beruhigende Atmung';

  @override
  String get skillsSkillNameWallsits => 'Körperliche Aktivität';

  @override
  String get skillsSkillNameDistractionMath => 'Kopfrechnen';

  @override
  String get skillsSkillNameStopSkill => 'STOP – Frage Wise Mind';

  @override
  String get skillsSkillNamePmr => 'PMR';

  @override
  String get skillsSkillNameGrounding54321 => '5-4-3-2-1';

  @override
  String get skillsSkillNameImproveMoment => 'Augenblick verbessern';

  @override
  String get skillsSkillNameWhatMakesDifference => 'Was ist der Unterschied?';

  @override
  String get skillsSkillNameProsCons => 'Pro-Contra-Liste';

  @override
  String get skillsSkillNameProblemSolutionAnalysis => 'Problem & Lösung';

  @override
  String get skillsSkillNameOppositeAction => 'Entgegengesetztes Handeln';

  @override
  String get skillsSkillNameCheckFacts => 'Fakten prüfen';

  @override
  String get skillsSkillNameEmotionWave => 'Emotionssurfen';

  @override
  String get skillsSkillNameRadicalAcceptance => 'Radikale Akzeptanz';

  @override
  String get skillsSkillNameWillingness => 'Innere Bereitschaft';

  @override
  String get skillsSkillNameHalfSmile => 'Leichtes Lächeln';

  @override
  String get skillsSkillNameFourStepsNewWay => 'Vier Schritte zum neuen Weg';

  @override
  String get skillsSkillNamePositiveEvents => 'Positives entgegensetzen';

  @override
  String get skillsSkillNameWiseMind => 'Wise Mind Meditation';

  @override
  String get skillsSkillNameConnectionTether => 'Verbundenheit spüren';

  @override
  String get skillsSkillNameJustNotice => 'Wahrnehmen';

  @override
  String get skillsSkillNameDescribeFacts => 'Beschreiben';

  @override
  String get skillsSkillNameOneMindfully => 'Eins nach dem anderen';

  @override
  String get skillsSkillNameBodyscan => 'Bodyscan';

  @override
  String get skillsSkillNameBreathAwareness => 'Atembeobachtung';

  @override
  String get skillsSkillNameLeavesOnStream => 'Blätter im Fluss';

  @override
  String get skillsSkillDescriptionSensoryStimuli =>
      'Starke Reize nutzen: Kälte, Säure, Schärfe, Duft, Druck oder Klang.';

  @override
  String get skillsSkillDescriptionPacedBreathing =>
      '3s einatmen, 1s halten, 5s ausatmen, 1s halten.';

  @override
  String get skillsSkillDescriptionWallsits => 'Kurz intensiv bewegen.';

  @override
  String get skillsSkillDescriptionDistractionMath =>
      'Von einer zufälligen Startzahl in festen Schritten rückwärts rechnen.';

  @override
  String get skillsSkillDescriptionStopSkill =>
      'Stoppen, Anspannung prüfen, Netzwerke/Mischgefühle klären, Wise Mind fragen.';

  @override
  String get skillsSkillDescriptionPmr =>
      'Muskelgruppen nacheinander 5s anspannen und 15s loslassen.';

  @override
  String get skillsSkillDescriptionGrounding54321 =>
      '5 Dinge sehen, 4 hören, 3 spüren, 2 riechen, 1 schmecken.';

  @override
  String get skillsSkillDescriptionImproveMoment =>
      'Eine Hilfe wählen: Bild, Sinn, Entspannung, Pause oder Ermutigung.';

  @override
  String get skillsSkillDescriptionWhatMakesDifference =>
      'Heute und damals genau vergleichen (sehen, hören, spüren, Umstände).';

  @override
  String get skillsSkillDescriptionProsCons =>
      'Kurz- und langfristige Vor- und Nachteile von Impuls vs. Skill notieren.';

  @override
  String get skillsSkillDescriptionProblemSolutionAnalysis =>
      'Problem benennen, Ziel setzen, Optionen sammeln, einen Schritt testen.';

  @override
  String get skillsSkillDescriptionOppositeAction =>
      'Bewusst entgegen dem Handlungsimpuls (Angst, Scham, Wut, Trauer) handeln.';

  @override
  String get skillsSkillDescriptionCheckFacts =>
      'Beobachtbare Fakten von Gedanken und Deutungen trennen.';

  @override
  String get skillsSkillDescriptionEmotionWave =>
      'Das Gefühl im Körper spüren, ohne es zu bekämpfen oder zu verstärken.';

  @override
  String get skillsSkillDescriptionRadicalAcceptance =>
      'Tatsachen so anerkennen, wie sie jetzt sind, ohne dagegen anzukämpfen.';

  @override
  String get skillsSkillDescriptionWillingness =>
      'Wach und offen für das Notwendige sein.';

  @override
  String get skillsSkillDescriptionHalfSmile =>
      'Kiefer und Gesicht entspannen und ein leichtes Lächeln halten.';

  @override
  String get skillsSkillDescriptionFourStepsNewWay =>
      'Neue Wege finden mit den folgenden vier Schritten.';

  @override
  String get skillsSkillDescriptionPositiveEvents =>
      'Gezielt etwas Angenehmes tun, um Belastendes auszugleichen.';

  @override
  String get skillsSkillDescriptionWiseMind =>
      'Eigene Meditations-Audiodatei auswählen und abspielen.';

  @override
  String get skillsSkillDescriptionConnectionTether =>
      'Innerlich ein Band zu einer vertrauten Person vorstellen.';

  @override
  String get skillsSkillDescriptionJustNotice =>
      'Sinnesreize ohne Worte und ohne Bewertung beobachten.';

  @override
  String get skillsSkillDescriptionDescribeFacts =>
      'Reine Fakten benennen statt bewerten oder verurteilen.';

  @override
  String get skillsSkillDescriptionOneMindfully =>
      'Alle Aufmerksamkeit auf genau eine Tätigkeit richten.';

  @override
  String get skillsSkillDescriptionBodyscan =>
      'Die Aufmerksamkeit Schritt für Schritt von den Füßen zum Kopf lenken.';

  @override
  String get skillsSkillDescriptionBreathAwareness =>
      'Den natürlichen Atem beobachten, ohne ihn zu verändern.';

  @override
  String get skillsSkillDescriptionLeavesOnStream =>
      'Gedanken auf Blätter legen und im Fluss vorbeiziehen lassen.';

  @override
  String get skillsSkillDescriptionDefault => '';

  @override
  String get skillsSenseTitleEispack => 'Eispack';

  @override
  String get skillsSenseTitleIgelball => 'Igelball';

  @override
  String get skillsSenseTitleKaltesWasser => 'Kaltes Wasser über Unterarme';

  @override
  String get skillsSenseTitleGummiband => 'Akupressur-Ring / Gummiband';

  @override
  String get skillsSenseTitleCenterShock => 'Saures Kaugummi';

  @override
  String get skillsSenseTitleChillibonbon => 'Chillibonbon / Scharfe Sauce';

  @override
  String get skillsSenseTitleZitrone => 'In frische Zitrone beißen';

  @override
  String get skillsSenseTitleFishermans => 'Starkes Minzbonbon';

  @override
  String get skillsSenseTitleAmmoniak => 'Ammoniak-Riechstäbchen';

  @override
  String get skillsSenseTitleJapanischesOel => 'Japanisches Heilpflanzenöl';

  @override
  String get skillsSenseTitleLavendel => 'Lavendelöl';

  @override
  String get skillsSenseTitleKnackfolie => 'Knackfolie / Luftpolsterfolie';

  @override
  String get skillsSenseTitleSignalton => 'Schriller Ton';

  @override
  String get skillsSenseTitleMeeresrauschen => 'Naturklänge & Weißes Rauschen';

  @override
  String get skillsSenseTitleAugenbewegung => 'Rhythmische Augenbewegungen';

  @override
  String get skillsSenseTitleOptischeMuster => 'Kaleidoskop & Kontrastmuster';

  @override
  String get skillsSenseTitleHeisserStuhl => 'Heißer Stuhl / Wallsits';

  @override
  String get skillsSenseTitleTreppenlaufen => 'Treppenlaufen';

  @override
  String get skillsSenseTitleSeilspringen => 'Seilspringen';

  @override
  String get skillsSenseTitleStelleSprinten => 'Auf der Stelle sprinten';

  @override
  String get skillsSenseTitleLiegestuetze => 'Liegestütze';

  @override
  String get skillsSenseTitleKniebeugen => 'Kniebeugen';

  @override
  String get skillsSenseTitleTennisball => 'Tennisball an der Wand';

  @override
  String get skillsSenseTitleTanzen => 'Tanzen zu Musik';

  @override
  String get skillsSenseDescriptionEispack =>
      'Kältepackung auflegen oder Gesicht in kaltes Wasser tauchen.';

  @override
  String get skillsSenseDescriptionIgelball =>
      'Einen Igelball mit beiden Händen so fest wie aushaltbar zusammendrücken oder unter den Fußsohlen abrollen.';

  @override
  String get skillsSenseDescriptionKaltesWasser =>
      'Den Wasserhahn eiskalt aufdrehen und für 30 bis 60 Sekunden beide Unterarme und Handgelenke abwechselnd darunter halten.';

  @override
  String get skillsSenseDescriptionGummiband =>
      'Einen Akupressur-Ring intensiv über die Finger rollen oder ein Gummiband am Handgelenk schnalzen lassen.';

  @override
  String get skillsSenseDescriptionCenterShock =>
      'Ein saures Kaugummi oder saure Brausebonbons zerkauen.';

  @override
  String get skillsSenseDescriptionChillibonbon =>
      'Einen Tropfen scharfe Sauce oder ein Chillibonbon auf die Zunge geben.';

  @override
  String get skillsSenseDescriptionZitrone =>
      'In eine frisch aufgeschnittene Zitrone beißen.';

  @override
  String get skillsSenseDescriptionFishermans =>
      'Ein Eukalyptus-Bonbon langsam auflösen und die Kühle beim Einatmen spüren.';

  @override
  String get skillsSenseDescriptionAmmoniak =>
      'Ein Riechstäbchen knicken und vorsichtig daran schnuppern. Nicht direkt an die Schleimhäute führen.';

  @override
  String get skillsSenseDescriptionJapanischesOel =>
      'Einen Tropfen Minzöl auf die Handflächen verreiben und mit den Händen vor dem Gesicht tief einatmen.';

  @override
  String get skillsSenseDescriptionLavendel =>
      'Herbes, intensives Lavendelöl einatmen.';

  @override
  String get skillsSenseDescriptionKnackfolie =>
      'Luftpolsterfolie mit Daumen und Zeigefinger zerdrücken.';

  @override
  String get skillsSenseDescriptionSignalton =>
      'Eine Handglocke, Klangschale oder einen kurzen klaren Weckton anhören und dem Ausklingen der Schwingung bis zur völligen Stille folgen.';

  @override
  String get skillsSenseDescriptionMeeresrauschen =>
      'Intensives Meeresrauschen, Gewitter oder weißes Rauschen über Kopfhörer abspielen, um äußere Reizüberflutung abzuschirmen.';

  @override
  String get skillsSenseDescriptionAugenbewegung =>
      'Den Blick (ohne den Kopf zu bewegen) rhythmisch von links nach rechts oder von einer Ecke der Zimmerdecke zur anderen lenken.';

  @override
  String get skillsSenseDescriptionOptischeMuster =>
      'Komplexe geometrische Mandalas oder fließende Kaleidoskop-Muster betrachten und die geometrischen Symmetrien nachverfolgen.';

  @override
  String get skillsSenseDescriptionHeisserStuhl =>
      'Rücken flach an die Wand, Knie im 90-Grad-Winkel beugen und halten. Starker Muskelreiz in den Oberschenkeln baut Hochspannung ab.';

  @override
  String get skillsSenseDescriptionTreppenlaufen =>
      'Zügig ein bis zwei Stockwerke hoch- und wieder hinuntergehen, um Hochspannung abzubauen und dich wieder im Körper zu spüren.';

  @override
  String get skillsSenseDescriptionSeilspringen =>
      '1–2 Minuten zügig Seil springen (oder ohne Seil auf den Fußballen federn), um Stressenergie sofort körperlich abzubauen.';

  @override
  String get skillsSenseDescriptionStelleSprinten =>
      '30 Sekunden so schnell wie möglich auf der Stelle sprinten und die Knie hochziehen. Aktiviert große Muskelgruppen.';

  @override
  String get skillsSenseDescriptionLiegestuetze =>
      'Klassische Liegestütze oder auf den Knien bzw. gegen die Wand. Spüre bewusst Kraft und Körperspannung.';

  @override
  String get skillsSenseDescriptionKniebeugen =>
      'Zügige oder tief gehaltene Kniebeugen ausführen. Kräftigt die Beinmuskulatur und bringt die Aufmerksamkeit zurück in den Körper.';

  @override
  String get skillsSenseDescriptionTennisball =>
      'Mit dem Rücken an die Wand lehnen, Füße im rechten Winkel, einen Tennisball hinter den Rücken legen und auf und ab rollen.';

  @override
  String get skillsSenseDescriptionTanzen =>
      'Zu rhythmischer, energiegeladener Musik (z. B. Flamenco oder deinem Lieblingssong) intensiv tanzen und dich bewegen.';

  @override
  String get skillsSenseDescriptionDefault => '';

  @override
  String get skillsSenseSafetyWarningEispack =>
      'Wichtig: Kältepack nie oder nur vorsichtig ohne Tuch direkt auf die Haut auflegen, um Frostbrand zu vermeiden!';

  @override
  String get skillsSenseSafetyWarningAmmoniak =>
      'Nur im Sitzen oder Stehen mit sicherem Stand anwenden. Nicht direkt an die Schleimhäute führen.';

  @override
  String get skillsSenseFilterLabelSpueren => 'Spüren';

  @override
  String get skillsSenseFilterLabelSchmecken => 'Schmecken';

  @override
  String get skillsSenseFilterLabelRiechen => 'Riechen';

  @override
  String get skillsSenseFilterLabelHoeren => 'Hören';

  @override
  String get skillsSenseFilterLabelSehen => 'Sehen';

  @override
  String get skillsSenseFilterLabelAktivitaet => 'Bewegung';

  @override
  String get skillsSenseFilterLabelDefault => 'Alle Sinne';

  @override
  String get skillsCategoryBadgeCrisis => 'Hochspannung (> 70%)';

  @override
  String get skillsCategoryBadgeStressTolerance => 'Krisenbewältigung';

  @override
  String get skillsCategoryBadgeEmotion => 'Gefühlsregulation';

  @override
  String get skillsCategoryBadgeMindfulness => 'Achtsamkeitsübung';

  @override
  String get skillsDistractionWordCategoriesItem0 => 'Weibliche Vornamen';

  @override
  String get skillsDistractionWordCategoriesItem1 => 'Tiere';

  @override
  String get skillsDistractionWordCategoriesItem2 => 'Städte & Länder';

  @override
  String get skillsDistractionWordCategoriesItem3 => 'Lebensmittel & Früchte';

  @override
  String get skillsDistractionWordCategoriesItem4 => 'Berufe';

  @override
  String get skillsDistractionWordCategoriesItem5 => 'Pflanzen & Bäume';

  @override
  String get skillsDistractionWordCategoriesItem6 => 'Gegenstände im Haushalt';

  @override
  String get skillsCheckFactsStepsItem0 =>
      '1. Was ist das auslösende Ereignis? (Nur was eine Kamera aufzeichnen könnte, ohne Interpretationen)';

  @override
  String get skillsCheckFactsStepsItem1 =>
      '2. Welche Gedanken und Bewertungen füge ich automatisch hinzu? („Er hasst mich“, „Ich versage immer“)';

  @override
  String get skillsCheckFactsStepsItem2 =>
      '3. Passt die Intensität meines Gefühls zu den objektiven Fakten?';

  @override
  String get skillsCheckFactsStepsItem3 =>
      '4. Was ist das Schlimmste, was realistisch passieren kann, und wie kann ich damit umgehen?';

  @override
  String get skillsPositiveEventsSuggestionsItem0 =>
      'Eine heiße Tasse Tee oder Kakao kochen und langsam trinken.';

  @override
  String get skillsPositiveEventsSuggestionsItem1 =>
      'Frische Luft bei einem Spaziergang ins Gesicht wehen lassen.';

  @override
  String get skillsPositiveEventsSuggestionsItem2 =>
      'Drei Lieblingslieder über Kopfhörer anhören.';

  @override
  String get skillsPositiveEventsSuggestionsItem3 =>
      'Hände mit gut duftender Creme eincremen und massieren.';

  @override
  String get skillsPositiveEventsSuggestionsItem4 =>
      'Ein warmes Bad oder eine heiße Dusche genießen.';

  @override
  String get skillsPositiveEventsSuggestionsItem5 =>
      'Eine Comfort-Serie anschauen.';

  @override
  String get skillsPmrBodyPartsItem0 => '1. Waden & Füße';

  @override
  String get skillsPmrBodyPartsItem1 => '2. Oberschenkel & Gesäß';

  @override
  String get skillsPmrBodyPartsItem2 => '3. Bauch';

  @override
  String get skillsPmrBodyPartsItem3 => '4. Nacken & Schultern';

  @override
  String get skillsPmrBodyPartsItem4 => '5. Oberarme & Bizeps';

  @override
  String get skillsPmrBodyPartsItem5 => '6. Hände & Unterarme';

  @override
  String get skillsRadicalAcceptanceStatementsItem0 =>
      '„... und es kann sein, dass sich das nicht ändern lässt.“';

  @override
  String get skillsRadicalAcceptanceStatementsItem1 => '„Es ist, wie es ist.“';

  @override
  String get skillsRadicalAcceptanceStatementsItem2 =>
      '„Ich kann die Vergangenheit nicht ungeschehen machen.“';

  @override
  String get skillsRadicalAcceptanceStatementsItem3 =>
      '„Die Realität ist im Moment genau so.“';

  @override
  String get skillsRadicalAcceptanceStatementsItem4 =>
      '„Ich kämpfe jetzt nicht gegen die Wirklichkeit an.“';

  @override
  String get skillsRadicalAcceptanceStatementsItem5 =>
      '„Schmerz gehört zum Leben, Leiden entsteht aus Widerstand.“';

  @override
  String get skillsStopStepsItem0A => 'STOP';

  @override
  String get skillsStopStepsItem0B =>
      'Innehalten. Innerlich zurücktreten. Noch nicht handeln.';

  @override
  String get skillsStopStepsItem1A => 'Anspannung testen';

  @override
  String get skillsStopStepsItem1B =>
      '> 70%: erst Hochstress-Skills nutzen. < 70%: weiter.';

  @override
  String get skillsStopStepsItem2A => 'Offen für Wise Mind';

  @override
  String get skillsStopStepsItem2B =>
      'Hand auflegen, Kiefer & Hände lösen, 10 ruhige Atemzüge: ein „Wise“, aus „Mind“.';

  @override
  String get skillsStopStepsItem3A => 'Beschreiben & prüfen';

  @override
  String get skillsStopStepsItem3B =>
      'Altes Netzwerk? -> Was ist der Unterschied?\nGemischte Gefühle? -> Gefühle & Bedürfnisse benennen.';

  @override
  String get skillsStopStepsItem4A => 'Wise Mind fragen';

  @override
  String get skillsStopStepsItem4B =>
      '1. Was brauche ich jetzt?\n2. Wie handle ich umsichtig?\n3. Tu es.';

  @override
  String get skillsGroundingItemsItem0A => '5 Dinge, die du siehst';

  @override
  String get skillsGroundingItemsItem0B => '';

  @override
  String get skillsGroundingItemsItem1A => '4 Dinge, die du hörst';

  @override
  String get skillsGroundingItemsItem1B => '';

  @override
  String get skillsGroundingItemsItem2A => '3 Dinge, die du spürst';

  @override
  String get skillsGroundingItemsItem2B => '';

  @override
  String get skillsGroundingItemsItem3A => '2 Dinge, die du riechst';

  @override
  String get skillsGroundingItemsItem3B => '';

  @override
  String get skillsGroundingItemsItem4A => '1 Ding, das du schmeckst';

  @override
  String get skillsGroundingItemsItem4B => '';

  @override
  String get skillsImproveFacetsItem0A => 'Vorstellungskraft';

  @override
  String get skillsImproveFacetsItem0B =>
      'Schöne Erfahrungen vorstellen, Fantasiereisen unternehmen, zu einem sicheren Ort reisen, Reiseführer oder Souvenirfotos ansehen.';

  @override
  String get skillsImproveFacetsItem1A => 'Sinngebung';

  @override
  String get skillsImproveFacetsItem1B =>
      'Auch in unangenehmen Situationen nach dem tieferen Sinn suchen. Jeder gemeisterte Moment macht stärker; konzentriere dich auf positive Aspekte.';

  @override
  String get skillsImproveFacetsItem2A => 'Entspannung';

  @override
  String get skillsImproveFacetsItem2B =>
      'Entspannte und aufrechte Haltung einnehmen, Handflächen nach oben drehen, Gesichtsmuskeln entspannen, leicht lächeln und auf die Atmung achten (auch im Gehen).';

  @override
  String get skillsImproveFacetsItem3A => 'Auszeit';

  @override
  String get skillsImproveFacetsItem3B =>
      'Den Tag für begrenzte Zeit unterbrechen: Wecker auf 10 Minuten stellen, eine Tasse Tee zubereiten und sanfte Musik einschalten.';

  @override
  String get skillsImproveFacetsItem4A => 'Ermutigung';

  @override
  String get skillsImproveFacetsItem4B =>
      'Sich selbst Mut zusprechen: „Ich schaffe das! Ich habe ähnliche oder schlimmere Situationen geschafft, es wird nicht ewig dauern, ich werde mein Bestes geben.“';

  @override
  String get skillsHalfSmileSituationsItem0A => 'Beim Erwachen am Morgen';

  @override
  String get skillsHalfSmileSituationsItem0B =>
      'Ein Erinnerungssymbol (z. B. das Wort „Lächeln“) an Wand oder Decke anbringen. Vor dem Aufstehen 3× sanft ein- und ausatmen und leicht lächeln.';

  @override
  String get skillsHalfSmileSituationsItem1A => 'In freien Augenblicken';

  @override
  String get skillsHalfSmileSituationsItem1B =>
      'Wo immer du sitzt oder stehst: Etwas Beruhigendes anschauen (ein Blatt, ein Bild), 3× still ein- und ausatmen und sanft lächeln.';

  @override
  String get skillsHalfSmileSituationsItem2A => 'Bei Gereiztheit';

  @override
  String get skillsHalfSmileSituationsItem2B =>
      'Wenn du Gereiztheit bemerkst: ruhig ein- und ausatmen und das sanfte Lächeln für 3 Atemzüge beibehalten.';

  @override
  String get skillsHalfSmileSituationsItem3A => 'Bei Achtsamkeitsübungen';

  @override
  String get skillsHalfSmileSituationsItem3B =>
      'Versuche, bei allen Achtsamkeitsübungen leicht zu lächeln.';

  @override
  String get skillsWhatMakesDifferencePairsItem0A => 'Handlungsspielraum';

  @override
  String get skillsWhatMakesDifferencePairsItem0B =>
      'Welche Unterschiede gibt es heute bei deinen Handlungsmöglichkeiten und Reaktionsweisen (z. B. Grenzen setzen, gehen, Nein sagen)?';

  @override
  String get skillsWhatMakesDifferencePairsItem1A => 'Umgebung';

  @override
  String get skillsWhatMakesDifferencePairsItem1B =>
      'Welche Unterschiede gibt es in deiner heutigen äußeren Umgebung im Vergleich zu damals (Ort, Sicherheit, Rückzugsmöglichkeiten)?';

  @override
  String get skillsWhatMakesDifferencePairsItem2A => 'Soziale Bedingungen';

  @override
  String get skillsWhatMakesDifferencePairsItem2B =>
      'Welche Unterschiede gibt es bei den sozialen Bedingungen und den Menschen um dich herum?';

  @override
  String get skillsWhatMakesDifferencePairsItem3A => 'Mentale Ressourcen';

  @override
  String get skillsWhatMakesDifferencePairsItem3B =>
      'Welche Unterschiede gibt es bei deinen heutigen mentalen Ressourcen, deinem Wissen, deiner Erfahrung und deinen Skills?';

  @override
  String get skillsWhatMakesDifferencePairsItem4A => 'Verfügbare Hilfe';

  @override
  String get skillsWhatMakesDifferencePairsItem4B =>
      'Welche Unterschiede gibt es bei der heute verfügbaren Hilfe und Unterstützung (z. B. Bezugspersonen, Therapie, Notfallkontakte)?';

  @override
  String get skillsProblemSolutionStepsItem0A =>
      'Schritt 1: Problem konkret beschreiben';

  @override
  String get skillsProblemSolutionStepsItem0B =>
      'Beschreibe das Problem möglichst genau und sachlich (z. B. „Ich schaffe das Arbeitspensum nicht…“ statt pauschaler Bewertungen).';

  @override
  String get skillsProblemSolutionStepsItem1A =>
      'Schritt 2: Konkretes Ziel formulieren';

  @override
  String get skillsProblemSolutionStepsItem1B =>
      'Wie sähe die Situation aus, wenn das Problem gelöst wäre? Formuliere ein konkretes, beobachtbares Ziel.';

  @override
  String get skillsProblemSolutionStepsItem2A =>
      'Schritt 3: Reihenfolge festlegen';

  @override
  String get skillsProblemSolutionStepsItem2B =>
      'Entscheide, welches Problem du zuerst angehst: existenzielle Prioritäten zuerst, oder ein einfacheres Problem für schnelle Erleichterung.';

  @override
  String get skillsProblemSolutionStepsItem3A =>
      'Schritt 4: Lösungsmöglichkeiten sammeln';

  @override
  String get skillsProblemSolutionStepsItem3B =>
      'Sammle zunächst viele Ideen und ergänze realistische Handlungsoptionen.';

  @override
  String get skillsProblemSolutionStepsItem4A =>
      'Schritt 5: Beste Lösung auswählen';

  @override
  String get skillsProblemSolutionStepsItem4B =>
      'Wähle die realistischste Lösung, die in deiner Hand liegt, zeitnah umsetzbar ist und dich dem Ziel näherbringt.';

  @override
  String get skillsProblemSolutionStepsItem5A =>
      'Schritt 6: Nächste Schritte planen';

  @override
  String get skillsProblemSolutionStepsItem5B =>
      'Plane mit „Der alte und der neue Weg“: Welche inneren/äußeren Hindernisse könnten auftreten, und wer oder was unterstützt dich?';

  @override
  String get skillsFourStepsNewWayItem0A => 'Schritt 1: Wise Mind';

  @override
  String get skillsFourStepsNewWayItem0B =>
      'Lege deine Hand dorthin, wo du Wise Mind am besten spürst. Entspanne offene Hände und Kiefermuskeln, lächle sanft. Atme 10× langsam ein und aus.';

  @override
  String get skillsFourStepsNewWayItem1A => 'Schritt 2: Kurze Bestandsaufnahme';

  @override
  String get skillsFourStepsNewWayItem1B =>
      'Beobachte und beschreibe ohne Bewertung: Wie geht es mir gerade? Welche Gefühle und welche Gedanken sind da?';

  @override
  String get skillsFourStepsNewWayItem2A =>
      'Schritt 3: An den neuen Weg denken';

  @override
  String get skillsFourStepsNewWayItem2B =>
      'Wo möchte ich langfristig hin? Was sind meine Ziele? Wie sieht ein sinnerfülltes Leben aus? Öffne dich für einen Ratschlag von Wise Mind.';

  @override
  String get skillsFourStepsNewWayItem3A =>
      'Schritt 4: Wise Mind um Rat fragen';

  @override
  String get skillsFourStepsNewWayItem3B =>
      '„Was brauche ich gerade? Wie kann ich jetzt umsichtig handeln, um einen Schritt auf dem neuen Weg zu gehen?“';

  @override
  String get skillsBodyscanStationsItem0A => '1. Fußsohlen & Zehen';

  @override
  String get skillsBodyscanStationsItem0B =>
      'Spüre den Kontakt der Sohlen mit dem Boden. Druck, Wärme oder Kälte wahrnehmen.';

  @override
  String get skillsBodyscanStationsItem1A => '2. Unterschenkel & Waden';

  @override
  String get skillsBodyscanStationsItem1B =>
      'Spüre das Gewicht der Beine, den Kontakt zur Unterlage und die Muskeln der Waden.';

  @override
  String get skillsBodyscanStationsItem2A => '3. Oberschenkel & Becken';

  @override
  String get skillsBodyscanStationsItem2B =>
      'Lass die Oberschenkel schwer werden. Löse jede Anspannung im Beckenbereich.';

  @override
  String get skillsBodyscanStationsItem3A => '4. Bauchraum & Rücken';

  @override
  String get skillsBodyscanStationsItem3B =>
      'Spüre das sanfte Heben und Senken der Bauchdecke und die Auflagefläche des Rückens.';

  @override
  String get skillsBodyscanStationsItem4A => '5. Brust & Herzraum';

  @override
  String get skillsBodyscanStationsItem4B =>
      'Den Brustkorb weiten, Raum für jeden Atemzug schaffen.';

  @override
  String get skillsBodyscanStationsItem5A => '6. Hände & Finger';

  @override
  String get skillsBodyscanStationsItem5B =>
      'Spüre die Handflächen und die Fingerspitzen. Wärme, Kribbeln oder Ruhe wahrnehmen.';

  @override
  String get skillsBodyscanStationsItem6A => '7. Arme & Schultern';

  @override
  String get skillsBodyscanStationsItem6B =>
      'Unterarme und Oberarme schwer werden lassen, die Schultern bewusst sinken lassen.';

  @override
  String get skillsBodyscanStationsItem7A => '8. Nacken, Kiefer & Gesicht';

  @override
  String get skillsBodyscanStationsItem7B =>
      'Löse die Zähne voneinander. Lass die Zunge locker am Gaumen ruhen. Glätte die Stirn.';

  @override
  String get skillsDescribeFactsComparisonsItem0A => 'Bewertung (schädlich)';

  @override
  String get skillsDescribeFactsComparisonsItem0B =>
      '„Das Essen ist widerlich.“';

  @override
  String get skillsDescribeFactsComparisonsItem0C => 'Tatsache (beschreibend)';

  @override
  String get skillsDescribeFactsComparisonsItem0D =>
      '„Das Essen schmeckt mir zu salzig.“';

  @override
  String get skillsDescribeFactsComparisonsItem1A => 'Bewertung (schädlich)';

  @override
  String get skillsDescribeFactsComparisonsItem1B => '„Ich habe versagt.“';

  @override
  String get skillsDescribeFactsComparisonsItem1C => 'Tatsache (beschreibend)';

  @override
  String get skillsDescribeFactsComparisonsItem1D =>
      '„Ich habe diese Aufgabe heute nicht beendet.“';

  @override
  String get skillsDescribeFactsComparisonsItem2A => 'Bewertung (schädlich)';

  @override
  String get skillsDescribeFactsComparisonsItem2B => '„Er hasst mich.“';

  @override
  String get skillsDescribeFactsComparisonsItem2C => 'Tatsache (beschreibend)';

  @override
  String get skillsDescribeFactsComparisonsItem2D =>
      '„Er hat heute die Stirn gerunzelt.“';

  @override
  String get skillsOppositeEmotionsAngstA => 'Angst / Panik';

  @override
  String get skillsOppositeEmotionsAngstB =>
      'Handlungsimpuls: Vermeidung, Flucht, Rückzug.';

  @override
  String get skillsOppositeEmotionsAngstC =>
      'Entgegengesetzte Handlung:\n• Bleibe in der Situation, bis die Angst sinkt.\n• Kopf hoch, Schultern zurück, offene Körperhaltung.';

  @override
  String get skillsOppositeEmotionsWutA => 'Wut / Ärger';

  @override
  String get skillsOppositeEmotionsWutB =>
      'Handlungsimpuls: Angriff, laut werden, Vorwürfe machen, Türen schlagen.';

  @override
  String get skillsOppositeEmotionsWutC =>
      'Entgegengesetzte Handlung:\n• Gehe freundlich auf Distanz.\n• Senke bewusst die Stimmlage und sprich leise.\n• Öffne deine Hände, entspanne den Körper.';

  @override
  String get skillsOppositeEmotionsSchamA => 'Scham / Schuld';

  @override
  String get skillsOppositeEmotionsSchamB =>
      'Handlungsimpuls: Verstecken, Blickkontakt meiden, sich unsichtbar machen.';

  @override
  String get skillsOppositeEmotionsSchamC =>
      'Entgegengesetzte Handlung:\n• Richte den Blick nach oben und halte Blickkontakt.\n• Wenn unberechtigte Scham: Tue das, wofür du dich schämst.';

  @override
  String get skillsOppositeEmotionsTrauerA => 'Trauer / Depression';

  @override
  String get skillsOppositeEmotionsTrauerB =>
      'Handlungsimpuls: Im Bett bleiben, Dunkelheit, Isolation.';

  @override
  String get skillsOppositeEmotionsTrauerC =>
      'Entgegengesetzte Handlung:\n• Zieh die Vorhänge auf, mach Licht an.\n• Treff dich mit jemandem oder geh nach draußen spazieren.';

  @override
  String get skillsSkillNameDistractionWords => 'Wortfindung';

  @override
  String get skillsSkillNameDistractionGame => 'Games';

  @override
  String get skillsSkillDescriptionDistractionWords =>
      'Begriffe zu einem zufälligen Buchstaben und einer Kategorie finden.';

  @override
  String get skillsSkillDescriptionDistractionGame =>
      'Ein kurzes Reaktions-Laufspiel spielen.';

  @override
  String get skillsWiseMindAudioReadError =>
      'Audiodatei konnte nicht gelesen werden.';

  @override
  String get skillsWiseMindAudioLoadError =>
      'Fehler beim Laden der Audiodatei.';

  @override
  String get skillsWiseMindAudioNotFound =>
      'Audiodatei nicht gefunden. Bitte erneut auswählen.';

  @override
  String get skillsWiseMindAudioPlayError =>
      'Audiodatei konnte nicht abgespielt werden.';

  @override
  String get skillsWiseMindNoAudioSelected => 'Keine Audiodatei ausgewählt';

  @override
  String get skillsWiseMindChooseAudio => 'Audiodatei wählen';

  @override
  String get skillsWiseMindPlay => 'Abspielen';

  @override
  String get skillsWiseMindPause => 'Pause';

  @override
  String get skillsWiseMindChangeAudio => 'Ändern';

  @override
  String get skillsWiseMindRemoveAudio => 'Entfernen';

  @override
  String get skillsDistractionWordsRefreshTooltip => 'Neu würfeln';

  @override
  String get skillsDistractionMathRefreshTooltip => 'Neue Zahlen';

  @override
  String skillsCustomDeleteConfirm(String name) {
    return '„$name“ endgültig löschen?';
  }

  @override
  String get logSectionOrderTitle => 'Reihenfolge der Abschnitte';

  @override
  String get logSectionOrderSubtitle =>
      'Verschiebe Abschnitte nach oben oder unten, um ihre Reihenfolge im Protokoll anzupassen.';

  @override
  String get setupWizardTitle => 'Willkommen im Logbuch';

  @override
  String setupWizardStepOf(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get setupWizardSkip => 'Überspringen';

  @override
  String get setupWizardFinish => 'Fertig';

  @override
  String get setupWizardNameQuestion => 'Möchtest du einen Namen angeben?';

  @override
  String get setupWizardNameSubtitle =>
      'Optional – wird für die Begrüßung und PDF-Exporte genutzt. Jederzeit in den Einstellungen änderbar.';

  @override
  String get setupWizardDissociationQuestion =>
      'Dissoziations-Funktionen aktivieren?';

  @override
  String get setupWizardBehaviorsQuestion => 'Problemverhalten & Neue Wege';

  @override
  String get setupWizardBehaviorsSubtitle =>
      'Hier kannst du Einträge hinzufügen, umbenennen oder entfernen. Jederzeit in den Protokoll-Einstellungen änderbar.';

  @override
  String get setupWizardNewItemHint => 'Eintrag hinzufügen...';

  @override
  String get setupWizardCrisisQuestion =>
      'Buttons für Krisensicherheit anzeigen?';

  @override
  String get setupWizardCrisisSubtitle =>
      'Optional kannst du Nummern für schnelle Anrufe in Hochstress-Situationen hinterlegen.';

  @override
  String get curveIntervalLabel => 'Zeitintervall';

  @override
  String get curveInterval30m => '30 Min.';

  @override
  String get curveInterval1h => '1 Stunde';

  @override
  String get curveInterval2h => '2 Stunden';

  @override
  String get curveMiscSectionTitle => 'Sonstiges';

  @override
  String get setupWelcomeBody =>
      'Nimm dir kurz Zeit, um die Einstellungen anzuschauen und die App an deine Bedürfnisse anzupassen.\n\nEinige Tabs haben eigene Einstellungen, die nur in diesem Tab angezeigt werden – es lohnt sich also, einmal in jedem Tab auf das Zahnrad-Symbol zu tippen, bevor du loslegst.';

  @override
  String get setupWelcomeButton => 'Verstanden';

  @override
  String get changelogTitle => 'Changelog';

  @override
  String get backupReminderNever =>
      'Du hast noch kein Backup erstellt. Exportiere regelmäßig eines, um deine Daten zu sichern.';

  @override
  String backupReminderDays(int days) {
    return 'Dein letztes Backup ist $days Tage her. Erstelle am besten bald ein neues Backup.';
  }
}
