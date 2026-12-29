# Technical Changelog

Detailed engineering changelog for **DBT Logbook**, documenting architectural changes, database/schema updates, serialization keys, UI widgets, theme tokens, and test coverage across releases. For user-facing release notes, see [CHANGELOG.md](CHANGELOG.md).

---

## [4.5.0] - 2026-12-29

### Customizable Week Start Day & Strategy-1 Migration
- **Core Helpers & Persistence (`lib/core/utils/date_key.dart`, `lib/l10n/app_localizations_extras.dart`, `lib/core/models/logbook_config.dart`, `lib/core/database/daos/settings_dao.dart`, `lib/core/database/daos/snapshot_dao.dart`, `lib/features/home/logbook_controller.dart`)**:
  - Added `weekEndWeekdayFor`, `weekStartFor`, `weekStartKeyForDayKey`, `weekEndKeyForStartKey`, and `weekShiftOffsets`, plus `AppLocalizationsExtras.matrixWeekdaysFor({weekStartDay})`.
  - Added `weekStartDay` (`1` = Monday .. `7` = Sunday) to `LogbookConfig`, persisted in `reviewSettingsJson` (included in encrypted backups without a schema migration).
- **Database Generalization & Migration (`lib/core/database/daos/daily_log_dao.dart`, `lib/core/database/logbook_database.dart`)**:
  - Parameterized `loadDailyLog`, `loadDailyLogs`, and `saveDailyLog` with `{int weekStartDay = DateTime.monday}` so `weekly_reviews` attach to the configured last day of each week.
  - Added `hasAnyWeeklyReviews()` and transactional `migrateWeekStartDay(...)` implementing Strategy 1: shifts weekly goals & legacy text highlights by the user-chosen backward/forward offset, and re-homes `_weekly_day_*` highlights into whichever new 7-day week contains their actual `dayKey` (using the shifted week as tie-breaker on collision).
- **Screens, Global Settings & PDF Export (`day_selector.dart`, `daily_goal_screen.dart`, `daily_protocol_screen.dart`, `review_screen.dart`, `review_summary_cards.dart`, `weekly_matrix_card.dart`, `logbook_pdf_report.dart`, `logbook_setup_panel.dart`, `logbook_home.dart`, `lib/l10n/`)**:
  - Wired `weekStartDay` across `WeekSelector`, Goals, Daily Protocol, Review cards, and `LogbookPdfReport` so end-of-week highlight pickers, weekly goal evaluation, incomplete-week auto-collapse, and rotated weekday headers all follow the configured week start.
  - Added `_weekStartCard` and `_showWeekStartEditor` in Global Settings (skipping the shift dialog when no `weekly_reviews` exist) with new EN/DE ARB keys (`weekStartTitle`, `weekStartDialogTitle`, `weekStartShiftTitle`, `weekStartShiftBody`, `weekStartShiftBackward`, `weekStartShiftForward`).
  - Fixed `exportReview()` to index crisis analyses by week offset (`1..7`), fixed `LogbookPdfReport` Table 1 and daily curve headers to use `date.weekday`, and formatted Dissociation Diary PDF timestamps as 3-line `Weekday,\ndd.mm.yyyy\nhh:mm`.

### Backup Dialog & Desktop File Picker Fixes
- **Password Dialog Lifecycle (`lib/features/home/logbook_home.dart`, `lib/features/home/widgets/setup_locks_and_backup_panel.dart`)**:
  - Extracted `_BackupPasswordDialog` (`StatefulWidget`) so its `TextEditingController` is disposed in `State.dispose()` after the pop transition finishes.
- **Desktop `file_picker` Handling (`lib/features/backup/logbook_backup_service.dart`)**:
  - Wrote encrypted bytes directly via `File(savedPath).writeAsBytes(...)` on Linux/macOS/Windows in `exportBackup`.
  - Changed `importBackup` to return `Future<bool>`, safely handle empty cancel results, and fall back to `File(picked.path!).readAsBytes()` when `picked.bytes` is null; `_importBackup` only shows `backupRestored` when `true`.

### Docs, Demo Data & Tests
- Added localized `README.de.md`, moved store screenshots into `docs/screenshots/{en,de,raw}/`, added 2-week EN & DE encrypted demo backups (`!docs/*.logbook`) and rendered example PDFs in `docs/`.
- Added `test/week_start_day_test.dart` (7 tests) and a backup password dialog regression test in `test/protocol_order_and_setup_test.dart`.

---

## [4.4.1] - 2026-12-28

### Privacy Policy Dialog, Medical Disclaimer & Release Hardening
- **Offline Privacy Policy Viewer (`PRIVACY.md`, `pubspec.yaml`, `lib/features/home/widgets/privacy_policy_dialog.dart`, `lib/features/home/widgets/logbook_setup_panel.dart`, `lib/features/home/logbook_home.dart`)**:
  - Bundled `PRIVACY.md` as a Flutter asset in `pubspec.yaml`.
  - Added `showPrivacyPolicyDialog` mirroring `changelog_dialog.dart` to render `PRIVACY.md` completely offline with selectable rich text and zero network access.
  - Added `privacy_policy_link` inside `privacy_notice_card` in Global Settings to open the dialog.
- **Medical Disclaimer Card (`lib/features/shared/medical_disclaimer_card.dart`, `lib/features/home/widgets/logbook_setup_panel.dart`, `lib/features/home/widgets/initial_setup_dialog.dart`, `lib/l10n/`)**:
  - Created reusable `MedicalDisclaimerCard` styled with `LogbookColors.amber` tint and `Icons.info_outline_rounded`.
  - Placed directly below `privacy_notice_card` in Global Settings and inside a `SingleChildScrollView` in `showInitialSetupDialog`.
  - Added EN/DE l10n keys (`privacyPolicyLinkLabel`, `medicalDisclaimerTitle`, `medicalDisclaimerBody`) and regenerated `app_localizations*.dart`.
- **Android Auto Backup Disabled & Release Hardening (`android/app/src/main/AndroidManifest.xml`, `android/app/src/main/res/xml/data_extraction_rules.xml`, `android/app/build.gradle.kts`, `README.md`)**:
  - Added `android:allowBackup="false"`, `android:fullBackupContent="false"`, and `android:dataExtractionRules="@xml/data_extraction_rules"` excluding all domains (`root`, `file`, `database`, `sharedpref`, `external`) from cloud backup and device transfer.
  - Disabled AGP's encrypted `DependencyInfoBlock` via `dependenciesInfo { includeInApk = false; includeInBundle = false }`.
  - Added an Obtainium auto-update installation guide (plus direct APK fallback) to `README.md`.
  - Ignored `play-store/.venv/` in `.gitignore`.

### Tension Curve Time-Slot Flooring
- **Floor Current Slot (`lib/features/tension_curve/tension_curve_screen.dart`)**:
  - Extracted `floorCycleMinuteForTime(...)` using integer floor division (`~/`) and updated `_currentCycleMinute` so initial selection and the `Now` button always round down to the most recent slot boundary while keeping `_snapMinute` for chart tap/drag.

### Tests (`test/`)
- Updated `test/protocol_order_and_setup_test.dart` to cover the first-run dialog disclaimer, Global Settings privacy notice card, offline Privacy Policy dialog, and disclaimer card.
- Updated `test/curve_interval_test.dart` with unit tests for `floorCycleMinuteForTime` across 30/60/120-min intervals and cycle boundaries.

---

## [4.4.0] - 2026-12-27

### Android Home-Screen Widget (`android/app/src/main/`, `lib/features/tension_curve/`)
- Added `TensionWidgetProvider.kt` (`4×1`, `1–10`, tap-to-deselect, no app launch on tap) and `TensionWidgetConfigActivity.kt` (`0%–100%` background opacity via `ImageView.setImageAlpha`, `widgetFeatures="reconfigurable"`).
- Added Material You dynamic colors on Android 12+ (`values-v31/colors.xml`) with dark-teal fallback (`values/colors.xml`).
- Added `MethodChannel("com.jk.logbook/widget")` in `MainActivity.kt` and `TensionWidgetService.syncAndDrain` in `LogbookHome` (load, save, and `AppLifecycleState.resumed`) to queue taps in `SharedPreferences` and flush them into SQLCipher.
- Added the `6 | 7` vertical separator bar to both `tension_widget.xml` and `TensionCurveControlBar`.

### Backup Nudge, Half-Hour Analyses, PDF Font & Refactor
- **Backup Reminder (`logbook_config.dart`, `settings_dao.dart`, `setup_locks_and_backup_panel.dart`)**: Persisted `lastBackupAtMillis` inside `reviewSettingsJson`, updated on successful export, and displayed a reminder banner when missing or ≥ 14 days old.
- **Half-Hour Crisis & Dissociation (`tension_dao.dart`, `logbook_database.dart`, `tension_curve_screen.dart`)**: Added optional `minute` parameter to `activateDissociationPoint` / `deactivateDissociationPoint`, keyed `dissByMinute` by exact cycle minute, and updated `_crisisKey` to `dayKey-hour:mm` for non-zero minutes.
- **Unicode PDF Font (`lib/features/reports/logbook_pdf_report.dart`, `pubspec.yaml`)**: Bundled `LiberationSans-Regular/Bold/Italic.ttf` under `assets/fonts/` and applied via `pw.ThemeData.withFont(...)` (eliminating all `Helvetica has no Unicode support` warnings).
- **Refactor (`lib/features/home/widgets/`)**: Split `logbook_setup_panel.dart` into 4 focused `part` files (`logbook_setup_panel.dart`, `setup_review_panel.dart`, `setup_log_layout_panel.dart`, `setup_locks_and_backup_panel.dart`).
- **Defaults & Tests**: Centralized default fallback strings in `SettingsDao` / `LogbookHome` via `LogbookConfig` helpers and updated 3 stale section-header test assertions (`164/164` passing).

---

## [4.3.1] - 2026-12-26

### Android & Play Store Readiness
- **Inexact Reminder Scheduling (`lib/features/notifications/local_check_in_service.dart`, `android/app/src/main/AndroidManifest.xml`)**:
  - Updated `_resolveAndroidScheduleMode()` to always return `AndroidScheduleMode.inexactAllowWhileIdle`.
  - Removed `android.permission.SCHEDULE_EXACT_ALARM` from `AndroidManifest.xml`.
- **Launcher Name (`android/app/src/main/AndroidManifest.xml`)**:
  - Updated `android:label` from `"logbook"` to `"Logbook"`.
- **Release Signing (`android/app/build.gradle.kts`)**:
  - Added conditional `release` signing config loaded from gitignored `android/key.properties` (falling back to debug signing when absent so public clones still build).

---

## [4.3.0] - 2026-12-26

### Tension Curve Intervals (`lib/core/`, `lib/features/tension_curve/`, `lib/features/reports/`)
- Added `curveIntervalMinutes` (`30`, `60`, or `120`; default `60`) to `LogbookConfig`, persisted in `reviewSettingsJson` via `SettingsDao` (included automatically in backups without a schema migration).
- Added `TensionPoint.cycleMinute(dayStartHour)` and `TensionPoint.cycleHourPosition(dayStartHour)` plus optional `minute` parameter on `TensionDao.deleteTensionPoint` / `LogbookDatabase.deleteTensionPoint`.
- Updated `TensionCurvePainter`, `TensionCurveControlBar`, `TensionCurveScreen`, and `LogbookPdfReport._CurvePainter` to plot and step at interval-snapped minute offsets while keeping existing `:30` points visible at their true fractional-hour coordinates.

### Welcome Screen, In-App Changelog & Fixes (`lib/features/home/`, `pubspec.yaml`)
- Simplified `showInitialSetupDialog` (`initial_setup_dialog.dart`) to a single welcome screen with a single `Got it` / `Verstanden` button.
- Bundled `CHANGELOG.md` as a Flutter asset in `pubspec.yaml` and added `showChangelogDialog` (`changelog_dialog.dart`) parsing entries down to `1.0.0` (single source of truth), linked from the bottom of Global Settings.
- Replaced `SwitchListTile` inside `_curveDotNumbersSettings` with a `Row` matching the **Time interval** row alignment, added the **Miscellaneous** (*Sonstiges*) heading, and switched the icon to `Icons.pin_outlined`.
- Extracted `_UserNameDialog` in `logbook_home.dart` so its `TextEditingController` is disposed in `State.dispose()` after the route transition finishes, fixing the Cancel crash.

### Tests (`test/`)
- Added `test/curve_interval_test.dart` and updated `test/protocol_order_and_setup_test.dart` for the single-screen welcome dialog.

---

## [4.2.0] - 2026-12-26

### Dual Skill Chains & Tabbed Skills Screen (`lib/features/skills/`, `lib/features/crisis/`)
- **Models & Defaults (`skill_models.dart`, `predefined_skills.dart`)**:
  - Added `dissociationSkillskette` (default `['sensory_stimuli', 'pmr', 'wallsits', 'what_makes_difference', '']`) and independent `dissociationActiveSkillIds` (defaulted per category as requested) to `SkillLibraryState` with JSON persistence and legacy ID cleanup.
  - Updated High-Tension `defaultStressToleranceSkills` (`improve_moment` → `what_makes_difference`).
  - Added `treppenlaufen` to `PredefinedSkills.physicalActivityItems` (`8` items) and added `heisser_stuhl` + `treppenlaufen` to `defaultFavoriteSenseItems`.
- **Skills Tab & Sheets (`skills_screen.dart`, `skillskette_sheet.dart`, `add_skill_sheet.dart`)**:
  - Removed the search bar, `_startSkillsketteGuide`, and the custom-skill edit icon button (wired `onLongPress` to `showCustomSkillEditDialog`).
  - Added permanently visible **High Tension / Dissociation** tab buttons below the skill chains when `showDissociationDiary` is enabled, keeping the entire screen in a single scrollable `ListView`.
  - Displayed the `1–3` / `4–(5)` divider on both chains, lowered slot heights (`82` → `60`), tightened card icon button spacing (`VisualDensity.compact`, `32×32`), showed only the active tab's chain assignment button (`Icons.show_chart_rounded` / `Icons.blur_on_rounded`), and added long-press-to-clear on slot 5 with Undo.
  - Scoped `showAddSkillSheet` per tab (`isDissociation`), added an OK-only blocked-deletion dialog when an archived custom skill is used in the other tab's chain, and added a warning confirmation when it is active in the other tab.
- **Emergency Skill Kit (`emergency_skill_kit.dart`)**:
  - Added a swipeable 2-page `PageView` with animated dot indicators and Curve-matched color coding (`LogbookColors.purple` / `LogbookColors.amber`) when `showDissociationDiary` is enabled, with tighter item padding.

### Global Dissociation Toggle, Protocol Ordering & Setup Wizard (`lib/core/`, `lib/features/home/`, `lib/features/daily_protocol/`)
- **Global Dissociation Toggle (`logbook_setup_panel.dart`)**:
  - Moved `toggle_dissociation_diary` from Curve Settings into `_globalDissociationSettings` in Global Settings.
- **Protocol Section Reordering (`logbook_config.dart`, `settings_dao.dart`, `logbook_controller.dart`, `daily_protocol_screen.dart`, `logbook_setup_panel.dart`)**:
  - Added `logSectionOrder` (`defaultLogSectionOrder`) persisted inside `reviewSettingsJson` (included automatically in backups via `SnapshotDao`, no schema migration required).
  - Rendered sections dynamically in `DailyProtocolScreen` and added up/down reorder controls inside `_layoutCard` (reset in `resetLayoutToDefaults` and respected in `showLayoutCustomizer`).
- **One-Time Setup Wizard (`initial_setup_dialog.dart`, `logbook_home.dart`, `logbook_config.dart`)**:
  - Added `setupCompleted` (default `false`) in `reviewSettingsJson` and a 4-step `showInitialSetupDialog` triggered once on launch when `!setupCompleted` (`promptSetupIfNeeded` defaults to `true`).
  - Added `defaultTargetBehaviorsForLanguage` / `defaultSkillsForLanguage` and localized untouched German defaults (`Selbstverletzung` / `Gedankenstopp`) to English (`Self-harm` / `Thought stopping`) when launching in English.

### Tests (`test/`)
- Added [protocol_order_and_setup_test.dart](test/protocol_order_and_setup_test.dart) and updated existing test suites for dual-chain titles, moved dissociation toggle, `physicalActivityItems` count (`8`), and `promptSetupIfNeeded: false` (`162` passing tests).

---

## [4.1.0] - 2026-12-26

### Skills Library & Interactive Exercises (`lib/features/skills/`)
- **Wise Mind Meditation Audio Player (`skill_guidance_sheet.dart`, `guidance_mindfulness_exercises.dart`, `skill_models.dart`)**:
  - Added `audioplayers: ^6.8.1` and persisted `wiseMindAudioPath`, `wiseMindAudioName`, and `wiseMindAudioVolume` in `SkillLibraryState`.
  - Preloaded audio sources via `_loadWiseMindSource(path)` using `setSource(DeviceFileSource(...))` + `getDuration()` with explicit timeouts (`5s` / `3s`) and removed redundant `stop()` / `seek(Duration.zero)` calls that could block indefinitely on `audioplayers_linux`'s `gst_element_get_state(..., GST_CLOCK_TIME_NONE)`.
  - Configured `ReleaseMode.stop` and `PlayerMode.mediaPlayer`, switched `togglePlay()` to `player.resume()` when the file is already loaded, guarded self-copy (`sourceFile.path != localFile.path`), ignored zero durations in `onDurationChanged`, subscribed to `onPlayerComplete`, and added loading state + disabled seek slider when duration is zero.
- **Predefined Skills & Models (`predefined_skills.dart`, `skill_models.dart`)**:
  - Split `Ablenkung` into `distraction_math`, `distraction_words`, and `distraction_game`.
  - Added `stop_skill` (`guidance_crisis_exercises.dart`) and removed `four_steps_new_way` and `willingness` (stripping legacy IDs from saved `activeSkillIds` / `skillskette`).
  - Converted **Opposite Action** (`guidance_emotion_exercises.dart`) to 4 collapsed-by-default `ExpansionTile` sections, stacked all 8 **Bodyscan** stations vertically (`guidance_mindfulness_exercises.dart`), replaced the `positive_events` interactive scale with a non-interactive `Icons.balance_rounded` card, removed `halfSmileSituations`, and removed the duplicate top description for custom skills in `skill_guidance_sheet.dart`.
  - Added refresh buttons (`Icons.refresh_rounded`) to `distraction_words` and `distraction_math`, delete controls for custom sensory items, and confirmed deletion for archived custom skills (`add_skill_sheet.dart`).
  - Upgraded 24 vital text instances across `guidance_crisis_exercises.dart`, `guidance_emotion_exercises.dart`, and `guidance_mindfulness_exercises.dart` from `LogbookFontSizes.textSmall` to `LogbookFontSizes.textMedium`.

### Localization (`lib/l10n/`)
- Extracted 412 skills translation keys into `lib/l10n/app_en.arb` and `lib/l10n/app_de.arb` behind the unified `lib/l10n/skills/skills_localizations.dart` wrapper.
- Shortened and unified all 27 skill descriptions and migrated all remaining `isDe ? ... : ...` strings in `lib/features/skills/` (audio player states/errors, refresh tooltips, custom skill delete confirmation) into `.arb` keys.

### Settings & Tests
- **Log Settings Ordering (`lib/features/home/widgets/logbook_setup_panel.dart`)**: Ordered `3. Neue Wege` above `4. Problemverhalten`.
- **Tests (`test/refinements_16_fixes_test.dart`, `test/skills_tab_test.dart`, `test/widget_language_test.dart`)**: Updated assertions for stacked Bodyscan layout and updated skills localizations (`160` passing tests).

---

## [4.0.2] - 2026-12-09

### Chart UI
- **X-Axis Tick Spacing (`lib/features/tension_curve/tension_curve_screen.dart`, `lib/features/review/widgets/pattern_card.dart`)**:
  - Standardized vertical spacing above the rotated 24-hour X-axis tick labels to `LogbookGaps.large` across both `TensionCurveScreen` and `ReviewPatternCard`.

---

## [4.0.1] - 2026-12-09

### Navigation, SafeArea & Tests
- **Bottom-Sheet SafeArea Insets**:
  - Wrapped bottom-sheet contents in `SafeArea(top: false)` across `unified_crisis_analysis_sheet.dart`, `deferred_chain_analysis_sheet.dart`, `dissociation_analysis_sheet.dart`, `logbook_home.dart` (`showCycleEditor`), and `logbook_setup_panel.dart` (layout customization sheet) so bottom controls clear Android navigation bars when the keyboard is closed.
- **System Back Handling (`lib/features/home/logbook_home.dart`, `lib/features/home/widgets/logbook_setup_panel.dart`, `lib/l10n/`)**:
  - Wrapped the home `Scaffold` in `PopScope(canPop: false)` routing to `_handleSystemBack`, tracking per-tab inline settings state (`_settingsExpandedByTab` / `_closeSettingsByTab`) to close open inline settings on first Back and implementing a 2-second double-back exit guard with `pressBackAgainToExit` (`app_en.arb`, `app_de.arb`) and `SystemNavigator.pop()`.
- **Tests (`test/dissociation_diary_test.dart`)**:
  - Added widget tests for `showUnifiedCrisisAnalysisSheet` bottom `SafeArea` padding (`48` px) and `LogbookHome` system Back behavior (`160` total passing tests).

---

## [4.0.0] - 2026-12-09

### Database Schema (`v19`–`v21`), Models & DAOs
- **Schema `v19`–`v21` (`lib/core/database/logbook_database.dart`, `database_schema.dbml.txt`)**:
  - Added `DissociationEntries` table (`occurredAtMillis` PK, `active`, `linkedHighTension`, `symptoms`, `intensity`, `triggers`, `vulnerability`, `earlyWarnings`, `skillsTried`, `skillsHelpful`, `consequences`) plus `LogbookSettings` columns `showDissociationDiary` (`v19`), `showTensionDotNumbers` (`v21`), and retained compatibility column `showDissociationDotNumbers` (`v21`).
  - Implemented `TensionDao` helpers (`loadDissociationEntriesForDay`, `loadAllDissociationEntries`, `loadDissociationEntryByMillis`, `activateDissociationPoint`, `deactivateDissociationPoint`, `saveDissociationEntry`) and snapshot export/import serialization in `SnapshotDao` and `SettingsDao`.
  - Added `DissociationEntry` model (`lib/core/models/dissociation_entry.dart`) with `hasAnalysis` getter and `LogbookConfig` settings flags (`showDissociationDiary`, `showTensionDotNumbers`).

### Unified Crisis Analysis Flow (`lib/features/chain_analysis/` & `lib/features/tension_curve/`)
- **`unified_crisis_analysis_sheet.dart`**:
  - Added `CrisisAnalysisCategory` (`general`, `dissociation`) and `showUnifiedCrisisAnalysisSheet`, pre-loading both `CrisisAnalysis` and `DissociationEntry` for the hour.
  - Displays `_SheetStage.chooser` (`choose_analysis_general` / `choose_analysis_dissociation`) for unanalyzed points when `enableDissociationChoice` is `true`, and opens directly on Page 1 for existing analyses with `Back` (`_back()`) on Page 0 returning to the chooser while preserving in-memory and DB-stored answers across category switches (`deactivateDissociationPoint` on finishing General).
- **`dissociation_analysis_sheet.dart` & Point Cards**:
  - Removed the manual 1–10 intensity selector from `showDissociationAnalysisSheet` Tab 1 so intensity reuses the `>= 7` curve point rating (`DissociationPointCard` / `TensionCrisisPointCard` both route through `showUnifiedCrisisAnalysisSheet` with category-colored `Icons.show_chart_rounded` / `Icons.blur_on_rounded`).

### Theme, Curve UI & Controls
- **Palette (`lib/app/theme/logbook_theme.dart`)**:
  - Added `purple` to `LogbookPalette` and `LogbookColors` using muted rose-plum (`0xFFD48CA6` dark/Material You dark; `0xFFA3486B` light/Material You light).
- **Curve Painter & Controls (`tension_curve_painter.dart`, `curve_control_bar.dart`, `tension_curve_screen.dart`)**:
  - Added `CrisisPointStatus` (`unanalyzed`, `general`, `dissociation`) to `TensionCurvePainter` and `TensionCurveControlBar` (`currentCrisisStatus`), coloring `>= 7` rings/halos (`coral` / `purple` / `amber`) consistently across numbered dots, unnumbered dots (`radius: 5.0`), and control bar accents.
  - Rounded Curve grid corners with `RRect` clipping, lowered X-axis ticks (`SizedBox(height: 14)`), added tap-to-delete on already-selected curve points, placed `delete_hour_points` in the top control row (`LayoutBuilder` + `FittedBox`), and grouped `TensionCurveLegend` into `(<7):` and `(≥7):` `Wrap` blocks (`showDissociation` spread fix).
  - Updated `TensionCurveScreen._setPointForHour` / `_deletePointForHour` to sync `DissociationEntry.intensity` when updating `>= 7` points and call `deactivateDissociationPoint` when lowering `< 7` or deleting points.

### Review, PDF, Settings, Dates & Localizations
- **Review & PDF (`review_summary_cards.dart`, `review_screen.dart`, `logbook_pdf_report.dart`, `pattern_card.dart`)**:
  - Added `ReviewDissociationSummaryCard` (registered as `ReviewBlockConfig.dissociationSummary`, archived by default), linked crisis summary notes (`seeDissociationDiary`), and `LogbookPdfReport._dissociationDiaryPages` (8-column A4 landscape table omitted when empty or disabled).
  - Updated `ReviewPatternCard` threshold label to dedicated `l10n.reviewHighTensionThreshold`.
- **Settings & Date Helpers (`logbook_setup_panel.dart`, `day_selector.dart`, `app_localizations_extras.dart`)**:
  - Added Curve settings switches `toggle_tension_dot_numbers` and `toggle_dissociation_diary` (with `showDissociationDiarySubtitle`).
  - Changed `formatShortDate`, `formatWeekRangeLabel`, and PDF headers to 2-digit `yy` formatting (omitting current year where applicable), and updated `WeekSelector` *Today*/forward-step targets to select `today` in the current week.
- **Localization (`lib/l10n/app_en.arb`, `lib/l10n/app_de.arb`)**:
  - Renamed and split legend keys (`curveLegendTension`, `curveLegendNotAnalyzed`, `curveLegendHighTension`, `curveLegendDissociation`, `reviewHighTensionThreshold`), pruned 12 obsolete keys, and organized all 353 keys cleanly by screen/feature location.
- **Tests (`test/`)**:
  - Added `test/dissociation_diary_test.dart` and updated `test/l10n_test.dart` and `test/curve_and_review_refinements_test.dart` (`158` total passing tests).

---

## [3.5.0] - 2026-12-06

### Date Formatting
- **`lib/l10n/app_localizations_extras.dart`**:
  - Updated `formatShortDate` (`DaySelector` on Log & Curve) to format dates consistently as `dd.mm.yyyy` with localized weekday prefixes in both EN and DE.
- **`lib/features/shared/day_selector.dart`**:
  - Extracted `formatWeekRangeLabel(DateTime monday)` for `WeekSelector` (Goals & Review), formatting ranges as `dd.mm - dd.mm.yyyy` within the same year and `dd.mm.yyyy - dd.mm.yyyy` across year boundaries.
- **Tests (`test/l10n_test.dart`)**:
  - Added unit tests for `formatShortDate` and `formatWeekRangeLabel`.

---

## [3.4.0] - 2026-12-06

### Screen Modularization (Phases 1–3)
- **Review (`lib/features/review/`)**:
  - Reduced `review_screen.dart` from `2,313` to `439` lines by extracting `widgets/pattern_card.dart` (`ReviewPatternCard`, `_PatternPainter`, `HourlyTensionAverage` re-exported for compatibility), `widgets/weekly_matrix_card.dart` (`ReviewWeeklyMatrixCard` with encapsulated synced horizontal scroll controllers), `widgets/review_section_shell.dart` (`ReviewSectionCard`, `ReviewReadOnlyBoxedField`), and `widgets/review_summary_cards.dart` (`ReviewWeeklyGoalsCard`, `ReviewWeeklyEventsCard`, `ReviewCrisisSummaryCard`, `ReviewSkillsBehaviorSummaryCard`, `ReviewDaysSinceBehaviorCard`, `ReviewCompletenessSummaryCard`).
- **Daily Protocol (`lib/features/daily_protocol/`)**:
  - Reduced `daily_protocol_screen.dart` from `2,340` to `1,608` lines by extracting `widgets/protocol_controls.dart` (`ProtocolSectionCard`, `ProtocolBinaryChoiceRow`, `ProtocolSliderItem`, `ProtocolInlineSliderItem`, `ProtocolLockedReadOnlyValue`, `protocolSliderColor`) and `widgets/protocol_custom_field.dart` (`ProtocolCustomFieldWidget`).
- **Tension Curve (`lib/features/tension_curve/`)**:
  - Reduced `tension_curve_screen.dart` from `1,083` to `762` lines by extracting `widgets/curve_control_bar.dart` (`TensionCurveControlBar`, `TensionCurveLegend`) and `widgets/crisis_point_card.dart` (`TensionCrisisPointCard`).

### Database DAOs & State Management (Phases 4–5)
- **Database DAOs (`lib/core/database/`)**:
  - Split `logbook_database.dart` (`1,605` → `637` lines) into `@DriftAccessor` DAOs under `daos/` (`SettingsDao`, `DailyLogDao`, `TensionDao`, `SnapshotDao`) plus `db_json_helpers.dart` and `database_opener.dart` (`openLogbookDatabase`, re-exported from `logbook_database.dart`), keeping thin forwarding methods on `LogbookDatabase` for full API compatibility.
- **Home Controller (`lib/features/home/`)**:
  - Extracted `LogbookController` (`ChangeNotifier`) in `logbook_controller.dart` owning `config`, `selectedTab`, `selectedDate`, `isLoading`, `tabReselectSignal`, `loadConfig`, `saveConfig`, `selectTab`, `selectTabByKey`, `setDate`, `setDayCycleStartHour`, `setUserName`, and `addTrackedItem`; updated `LogbookHome` to bind via `ListenableBuilder`.
  - Added unit tests in `test/logbook_controller_test.dart` (`146/146` tests passing).

---

## [3.3.0] - 2026-12-06

### Cycle Boundaries, Schema `v17`–`v18` & Backup Security
- **Cycle-Aware Dates (`lib/core/utils/date_key.dart`)**:
  - Applied `cycleDateFor` / `currentCycleDate` consistently across `DailyGoalScreen`, `TensionCurveScreen`, `DailyProtocolScreen`, `ReviewScreen`, and `LogbookHome` locking and date-navigation logic.
- **Database Schema `v17`–`v18` (`lib/core/database/logbook_database.dart`)**:
  - `v17`: Migrated `TensionLogs` and `CrisisAnalyses` to store absolute `occurredAtMillis` timestamps, enabling dynamic re-bucketing by `dayStartHour` when the day-cycle setting changes.
  - `v18`: Normalized weekly review fields into `WeeklyReviews`, converted `DailyLogs` metrics to nullable columns with tri-state `GoalStatus` storage, and added automatic schema-version upgrade handling during snapshot restore.
- **Backup KDF Upgrade (`lib/features/backup/logbook_backup_service.dart`)**:
  - Added `'logbook-aes-gcm-v2'` envelope format using `Pbkdf2.hmacSha256` (`210,000` iterations, 256-bit key) with a random 16-byte per-backup salt via `Random.secure()`, while preserving `'logbook-aes-gcm-v1'` (HKDF) decryption for legacy backups; added unit tests in `test/backup_service_test.dart`.

### UI, Notifications, Localization & Tests
- **Navigation & Inline Settings**:
  - Replaced the Review header settings button with direct vector PDF export; added `closeSettingsSignal` (`ValueNotifier<int>`) in `LogbookHome` so re-tapping an active bottom `NavigationBar` destination closes open inline settings.
  - Deduplicated `_showSettings` state, auto-close on tab switch, and `closeSettingsSignal` listener management across all 4 settings-capable tabs via `TabInlineSettingsMixin` in `lib/features/shared/tab_settings_card.dart`.
- **Notifications (`lib/features/notifications/local_check_in_service.dart`, `MainActivity.kt`)**:
  - Added `"com.jk.logbook/timezone"` `MethodChannel` (`getLocalTimeZone`) on Android to resolve the exact IANA timezone ID (falling back to offset matching where unavailable) and added `FLUTTER_TEST`/Linux guards to avoid `LateInitializationError` in widget tests.
- **Localization (`lib/l10n/`, `l10n.yaml`, `pubspec.yaml`)**:
  - Migrated `AppLocalizations` to standard Flutter `.arb` files (`app_en.arb`, `app_de.arb`, 314 keys each) generated via `flutter gen-l10n` (`nullable-getter: false`), with structured/logic helpers (`skills`, `matrixWeekdays`, `formatWeekday`, `formatShortDate`, `suicidalIdeationLevel`) in `app_localizations_extras.dart`.
- **Test Suite Stabilization**:
  - Fixed stale string assertions in `test/widget_language_test.dart` and `test/skills_tab_test.dart`, minute-of-hour flakiness in `test/refinements_16_fixes_test.dart`, and Sunday-sensitive expectations in `test/log_layout_ordering_test.dart` (`143/143` passing).

---

## [3.2.3] - 2026-12-02

### Theme & Styling Architecture (`lib/app/theme/`)
- **`lib/app/theme/logbook_theme.dart`**:
  - Reorganized into five documented sections placing all tunable constants and palettes at the top:
    1. *Tunable Visual Constants*: `kLockedControlOpacity` (`0.5`), `kLockedTextOpacity` (`1.0`), `kHintTextOpacity` (`0.6`), `kEditableFieldFillOpacity` (`0.15`), `kNeverEditableFieldFillOpacity` (`0.75`), `kLightLockedFieldDarkenAmount` (`0.06`), `kLockedStripeOpacity1` (`0.15`), `kLockedStripeOpacity2` (`0.75`), `kLockedStripeAngleDegrees` (`67.5`), `kLockedStripeWidth` (`8.0`).
    2. *Color Palettes & Theme Modes*: `LogbookThemeType` and `LogbookPalette` (`dark`, `light`, `materialYouLight`, `materialYouDark`).
    3. *Static Color Accessors*: `LogbookColors` with derived getters `lockedFieldFill`, `editableFieldFill`, and `neverEditableFieldFill`.
    4. *Theme Builder*: `buildLogbookTheme` applying `kHintTextOpacity` to `InputDecorationTheme.hintStyle`.
    5. *Shared Locked / Striped UI Helpers*: Added `LockedStripedBackground` (`ClipRRect` + `CustomPaint`) and `_DiagonalStripesPainter` (arbitrary-angle diagonal band rendering via canvas rotation and diagonal bounding coverage), plus `wrapLockedOpacity` and `wrapLockedTextOpacity`.
- **`lib/app/theme/app_dimensions.dart`**:
  - Reorganized into primitive tunable scales (`LogbookFontSizes`, `LogbookPaddings`, `LogbookRadii`, `LogbookDurations`) and derived spacing/inset groupings (`LogbookGaps`, `LogbookInsets`).

### Feature Field Visuals
- **Log (`lib/features/daily_protocol/daily_protocol_screen.dart`)**:
  - Wrapped `_lockedReadOnlyValue`'s disabled `TextFormField` in `LockedStripedBackground(borderRadius: LogbookRadii.medium)` with `fillColor: Colors.transparent` and `OutlineInputBorder(borderSide: BorderSide(color: LogbookColors.panelLight))`.
  - Updated active `TextField`/`TextFormField`s (default Reflexion fields, `fluidIntakeMl`, custom `LogItemType.text` and `LogItemType.number`) to `fillColor: LogbookColors.editableFieldFill` with `LogbookColors.panelLight` `border` and `enabledBorder`, and `kHintTextOpacity` on custom `hintStyle`s.
- **Goals (`lib/features/daily_goal/daily_goal_screen.dart`)**:
  - Wrapped `_lockedGoalField`'s disabled `TextFormField` in `LockedStripedBackground(borderRadius: LogbookRadii.small)` with `fillColor: Colors.transparent` and `LogbookColors.panelLight` borders.
  - Updated unlocked weekly and daily `TextField`s to `fillColor: LogbookColors.editableFieldFill`.
- **Review (`lib/features/review/review_screen.dart`)**:
  - Updated `_readOnlyBoxedField` to use solid `fillColor: LogbookColors.neverEditableFieldFill` (no stripes) with `LogbookColors.panelLight` `border` and `disabledBorder`.
- **Skills (`lib/features/skills/`)**:
  - Updated `skills_screen.dart` search `TextField`, `guidance_emotion_exercises.dart` Pros/Cons matrix `TextField`s, and `guidance_mindfulness_exercises.dart` *Leaves on a Stream* `TextField` to use `LogbookColors.editableFieldFill` and `kHintTextOpacity`.
- **Tests (`test/log_layout_ordering_test.dart`)**:
  - Updated locked `DailyProtocolScreen` widget test to verify `LockedStripedBackground` widgets, `enabled == false`, `Colors.transparent` inner fill, and `l10n.notRecorded` placeholder text.

---

## [3.2.2] - 2026-12-01 (`4d48621`, `13175ea`, `6162d75`)

### UI & Layout Refinements
- **`lib/app/theme/logbook_theme.dart`**:
  - Added `LogbookColors.lockedFieldFill` darkening `panel` by 6% (`Color.lerp(..., Colors.black, 0.06)`) when `Brightness.light` is active.
- **`lib/features/daily_goal/daily_goal_screen.dart`**:
  - Extracted `_lockedGoalField` (`TextFormField` with `readOnly: true`, `enabled: false`, `initialValue` falling back to `AppLocalizations.of(context).notRecorded`) for locked weekly and daily goals.
  - Standardized weekly goal number container to `width: 48` (matching daily weekday/date column width) and removed `vertical: 6` padding + tightened `height: 1.15` on the 2-line weekday/date label so row heights and vertical gaps match *Wochenziele*.
  - Updated weekly goal index badges and non-today weekday/date badges to `LogbookColors.lockedFieldFill`.
- **`lib/features/review/review_screen.dart`**:
  - Added `fontSize` parameter to `_readOnlyBoxedField`, defaulting `emptyFallback` to `AppLocalizations.of(context).notRecorded`.
  - Applied `_readOnlyBoxedField` to *Wochenziele* → *Tagesziele* and *Events der Woche* → *Tageseinträge*, centering weekday labels (`CrossAxisAlignment.center`) in *Tageseinträge*.

### Bug Fixes
- **`lib/features/review/review_screen.dart` (`_buildCompletenessSummary`)**:
  - Fixed `logCompleteness` checks to match `item.id == 'new_ways_group'` and `item.id == 'problem_behaviors_group'` (previously checked `item.section == 'newWays'` which skipped `skills_applied` / `therapy_trust`, and `item.section == 'problemBehaviors'` typo instead of `'problemBehavior'`).
  - Added test in `test/log_layout_ordering_test.dart` verifying `Icons.check_rounded` when all non-archived items are filled and `menstruation` is archived.

---

## [3.2.0] - 2026-12-01 (`d669d1f`)

### Data Model & Persistence
- **`lib/core/models/logbook_config.dart`**:
  - Extended `ReviewBlockConfig` with `crisisSummary`, `skillsBehaviorSummary`, `daysSinceBehavior` (`days_since_problem_behavior`), and `completenessSummary`; updated `ReviewBlockConfig.defaultLayout()` so `completenessSummary` is active at the bottom and the other three new blocks start with `archived: true`.
  - Added `reviewDaysSinceBehavior` and review collapse/detail flags (`reviewCollapseIncompleteWeeklyGoals`, `reviewCollapseIncompleteWeeklyEvents`, `reviewShowDailyGoalsInWeeklyGoals`, `reviewShowDailyEntriesInWeeklyEvents`) to `LogbookConfig`.
- **`lib/core/database/logbook_database.dart` (`schemaVersion = 16`)**:
  - Persisted `reviewSettingsJson` (`_encodeReviewSettings`, `_applyReviewSettingsJson`, `_applyReviewSettingsMap`) including `layout`, `collapseIncompleteWeeklyGoals`, `collapseIncompleteWeeklyEvents`, `showDailyGoalsInWeeklyGoals`, `showDailyEntriesInWeeklyEvents`, and `daysSinceBehavior`.
- **`lib/features/home/logbook_home.dart`**:
  - Fixed `_loadConfig()` to copy `reviewLayout`, all `review*` settings, `partialActionBehaviors`, and `partialThoughtSkills` from `saved` into `config` so Review customizations persist across app restarts.

### Review Screen & Settings
- **`lib/features/home/widgets/logbook_setup_panel.dart`**:
  - Moved Review layout customization inline into Review Settings (`_reviewLayoutSettingsCard`) with `ReorderableListView.builder`, `ReorderableDelayedDragStartListener`, collapsed-by-default archived section (`_showArchivedReviewLayout`), per-block `Icons.edit_outlined` buttons (active for `weekly_goals`, `weekly_events`, `days_since_problem_behavior`; disabled otherwise), and `_showReviewBlockSettingsDialog`.
- **`lib/features/review/review_screen.dart`**:
  - Implemented `_buildCrisisSummary`, `_buildSkillsBehaviorSummary` (28-day window; updated skill summary label `reviewAvgHelpfulness` to `Ø Ausprobiert` / `Avg tried` and removed separate `Probiert` count), `_buildDaysSinceBehavior`, and `_buildCompletenessSummary` (curve point counts `0`/`1`/`2+` colored `coral`/`amber`/`positiveGreen`, tri-state `GoalStatus` cells for Goals/Log, blank future days).
  - Left-aligned `ExpansionTile` bodies (`expandedCrossAxisAlignment: CrossAxisAlignment.stretch`, `expandedAlignment: Alignment.centerLeft`), filtered *Tagesziele* dropdown to days with non-empty goals, and smoothed tension curve rendering to match the Curve tab.
- **Localization (`lib/l10n/app_localizations*.dart`)**:
  - Added localization keys for all new Review modules, metrics, and block settings; restored missing `reviewAvgHelpfulness` getter in `app_localizations_en.dart`.

---

## [3.1.0] - 2026-12-01 (`a8e9f12`, `acd2e56`, `30e7a5a`)

- **Database Schema Documentation**: Added [database_schema.dbml.txt](database_schema.dbml.txt) describing Drift tables (`LogbookSettings`, `CrisisAnalyses`, `DailyLogs`, `TensionLogs`) in DBML.
- **Dynamic PDF Export (`lib/features/reports/logbook_pdf_report.dart`)**: Table generation mirrors `config.layoutItems` order, omits Table 1 when no `whatHappened` text items are active, caps weekly highlight rows at 2 per row, and formats day-linked highlights with `(Weekday)` prefix.
- **Reflexion & Weekly Highlights**: Restricted `whatHappened` custom items to `LogItemType.text` (stripping legacy non-text items in `LogbookDatabase._decodeLayout`), added `weeklyTitle` to `LogItemConfig`, and replaced Sunday weekly highlight text fields with day-key (`_weekly_day_<id>`) dropdown selectors in `DailyProtocolScreen`.
- **Read-Only Review & Sticky Matrix**: Made Review 100% read-only; added sticky left metric column and horizontally-synced top weekday/date header (`_matrixBodyHController` / `_matrixHeaderHController`) with half-height section gap rows.
- **Goals & Lock Modes**: Added `goalsLockPastWeeksEmptyUnlocked`, *Last Week* carry-over evaluation card on `DailyGoalScreen`, homogenized lock mode strings, and `ReorderableDelayedDragStartListener` drag handles + archive/delete flows in `LogbookSetupPanel`.

---

## [3.0.0] - 2026-11-30 (`9abd2a0`)

- Implemented independent per-tab locking (`curveLockMode`, `goalsLockMode`, `logLockMode`) persisted in `LogbookSettings` (`schemaVersion = 15`), with per-tab temporary unlock toggles and `kLockedControlOpacity` / `wrapLockedOpacity` visual indicators; fixed PDF export layout.

---

## [2.2.0] - 2026-11-21 (`f33cdb3`, `40d0a10`, `3cc9141`)

- Separated tab settings from the date selector, harmonized date navigation across tabs, replaced the Review settings icon with a direct PDF export action, and cleaned up shared widgets/codebase structure.

---

## [2.1.0] - 2026-11-20 (`34e056d`, `a87ec0c`, `0b4e2c1`, `ee26521`, `27b3aaf`, `8e7c788`, `79ae3fa`, `a423def`)

- Added `userName` & `userNamePrompted` persistence and PDF header rendering; custom value labels/colors (`valueColors`, `interpretation`); `GoalStatus.partial` (`~`) across goals, `therapyTasks`, and configurable `partialThoughtSkills` / `partialActionBehaviors`; expanded *Skillskette* to 5 slots and updated skills catalog copy.

---

## [2.0.0] - 2026-11-19 (`4bd0d76`, `4fe032b`, `457b958`, `5ce8239`)

- Added `DailyGoalScreen` (*Tagesziel* & *Wochenziele*), refactored inline per-tab settings (`LogbookSetupPanel`), updated `en`/`de` localizations and `README.md`, and fixed Android local notification icon resource.

---

## [1.0.0] - 2026-11-14 (`38a7d2b`, `42e7ae7`)

- First complete functional release integrating Tension Curve, Deferred Chain Analysis, Daily Protocol with custom items, Weekly Review matrix, Skills Library, `LogbookPdfReport`, AES-256-GCM `.logbook` backup/restore (`LogbookBackupService`), and persistent visibility settings (`38a7d2b`).

---

## [0.1.0] – [0.5.0] - 2026-11-08 to 2026-11-12

- **`0.5.0` (2026-11-12)**: UI polish, PDF export and Android notification delivery fixes.
- **`0.4.0` (2026-11-11, `4797de0`)**: Set Tension Curve as default launch tab; copy & minor UI fixes.
- **`0.3.0` (2026-11-10)**: Added Skills tab with guided exercises, app icons, and Dark/Light/Material You themes.
- **`0.2.0` (2026-11-09)**: Added English/German `AppLocalizations`, reworked Daily Log UI, custom categories, and `app_dimensions.dart`.
- **`0.1.0` (2026-11-08)**: Initial Flutter/Drift/SQLCipher project setup and core `w1`–`w4` feature milestones.
