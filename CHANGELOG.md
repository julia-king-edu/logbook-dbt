# Changelog

All notable user-facing changes to **DBT Logbook** are documented in this file.
Version numbering follows [Semantic Versioning](https://semver.org/): pre-`1.0.0` covers initial MVP milestones, and `1.0.0` marks the first complete, end-to-end release.

## [4.2.0] - 2026-12-26
### Added
- **Dual Skill Chains & Anti-Dissociation Support**:
  - Added a dedicated **Anti-Dissociation Skill Chain** (*Antidissoziations-Skillskette*) alongside the **High-Stress Skill Chain** (*Hochspannungs-Skillskette*) whenever dissociation features are enabled.
  - Defaults to *Starke Sinnesreize*, *PMR*, *Körperliche Aktivität*, and *Was ist der Unterschied?* with the same `1–3` / `4–(5)` divider as the high-stress chain.
  - Added a swipeable dual-chain view with dot indicators and Curve-matched color coding (`purple` / `amber`) inside the Emergency Skill Kit popup.
  - Long-pressing slot 5 on either chain in the Skills tab clears it (with Undo).
- **High-Tension & Dissociation Tabs in Skills**:
  - Added permanently visible **High Tension** and **Dissociation** tab buttons below the skill chains when dissociation features are enabled, allowing independent unarchived/active skill lists per tab.
  - Each tab shows only its own chain assignment icon and protects only its own chain from archiving.
  - Deleting an archived custom skill now shows an OK-only info dialog if it is used in the other tab's chain, and a warning confirmation dialog if it is still active in the other tab.
- **Physical Activity Option**: Added **Stair Climbing** (*Treppenlaufen*) to *Körperliche Aktivität* and set **Wall Sits** (*Heißer Stuhl*) and **Stair Climbing** as default favorites.
- **Protocol Section Reordering**: Added up/down arrow controls in Log inline settings to reorder the sections in the **Protocol** (*Log*) tab (e.g., placing *Influencing Factors* above *Problem Behavior*).
- **One-Time Setup Wizard**: Added a 4-step setup dialog shown once on first launch or first launch after updating, covering optional **Name**, **Dissociation features**, **Problem Behaviors & New Ways** (with English defaults when running in English), and **Crisis safety contact buttons & numbers**.

### Changed
- Moved the dissociation features toggle from **Curve Settings** to **Global Settings** and updated its label/subtitle to reflect all dissociation features (diary, chain, tab, Review, PDF).
- Removed the **Kette starten** button and guided stepper dialog; tapping any skill in a chain opens its instructions directly.
- Reduced skill chain button heights and tightened action icon spacing on skill cards.
- Replaced the edit pen button on custom skills with **long-press to edit**.
- Removed the search bar from the **Skills** tab.
- Updated High-Tension default *Krisenbewältigung* list to replace *Augenblick verbessern* with *Was ist der Unterschied?*.

## [4.1.0] - 2026-12-26
### Added
- **STOP-Skill**: Added the interactive 4-step STOP skill (*Stop → Take a step back → Observe → Proceed mindfully*) to the Crisis Survival (*Krisenbewältigung*) category.
- **Wise Mind Meditation Audio Player**: Replaced the generic Wise Mind text exercise with a built-in meditation audio player supporting custom local audio files, seek/play/pause/stop controls, persistent volume adjustment, and loading indicators.
- **Refresh Buttons for Distraction Exercises**: Added refresh buttons to **Mental Math** (*Kopfrechnen*) and **Word Finding** (*Wortfindung*) to generate new numbers or letter/category combinations on demand.
- **Delete Custom Options & Archived Custom Skills**: Added delete buttons for custom entries in **Strong Sensory Stimuli** (*Starke Sinnesreize*) and a confirmed delete option for archived custom skills.

### Changed
- **Split Distraction Skill**: Split *Ablenkung* into three separate selectable skills (**Mental Math** / *Kopfrechnen*, **Word Finding** / *Wortfindung*, and **Games**).
- **Shortened & Unified Skill Texts**: Trimmed verbose explanations across skills and unified skill descriptions to describe the skill itself rather than only its effect.
- **Reframed Positive Counterbalancing**: Renamed *Positive Erlebnisse aufbauen* to **Positives entgegensetzen** / **Counter with Positives** with a balance icon card.
- **Improved Skill Layouts & Readability**:
  - Converted **Opposite Action** into 4 collapsed-by-default expandable sections.
  - Stacked all 8 **Bodyscan** stations vertically below each other.
  - Increased small vital text sizes across crisis, emotion regulation, and mindfulness exercises for better legibility.
  - Removed the duplicate top description on custom skills so only the personal instruction card shows it.
  - Removed situational examples from **Half-Smile** (*Leichtes Lächeln*).
- **Log Settings Ordering**: Moved *3. Neue Wege* above *4. Problemverhalten* in the Log inline settings panel.

### Removed
- Removed *4 Schritte zum neuen Weg* and *Innere Bereitschaft* from the predefined skills library (existing saved references are cleaned up automatically).

### Fixed
- Fixed Wise Mind Meditation audio duration staying at `00:00`, pipeline reloads on resume, and Linux hangs when opening the tab with an audio file loaded.
- Moved all remaining hardcoded skill UI strings into the English and German `.arb` localization files.

## [4.0.2] - 2026-12-09
### Changed
- Unified the vertical spacing above the X-axis hour ticks on the **Curve** and **Review** *Tension Pattern* (*Spannungsverlauf*) charts for cleaner visual separation.

## [4.0.1] - 2026-12-09
### Added
- Pressing the system Back button while an inline settings panel is open now closes settings and returns to the active tab.
- Pressing Back on a regular tab displays a brief prompt (*"Press back again to close the app"*) and requires a second Back press within 2 seconds to exit.

### Fixed
- Added bottom safe-area spacing to the crisis/dissociation analysis, day-cycle, and layout customization bottom sheets so their controls no longer drop behind Android navigation buttons.

## [4.0.0] - 2026-12-09
### Added
- **Integrated Dissociation Diary (*Dissoziationstagebuch*)**:
  - Tapping a high-tension (`>= 7`) analysis button on the **Curve** tab now opens a category chooser letting you record either a **General Questionnaire** or a **5-step Dissociation Diary** entry (*Symptoms → Triggers → Vulnerability & Early Warning Signs → Skills Tried & Helpfulness → Consequences*).
  - Automatically reuses the curve point's `1–10` tension rating as the dissociation intensity and keeps it synced if you adjust that hour's tension.
  - Editing an already-analyzed point opens straight on Page 1, with **Back** letting you return to the chooser to switch categories at any time without losing previously entered answers.
- **Color-Coded High-Tension Dots & Updated Legend**:
  - Curve points `>= 7` now indicate their analysis state at a glance: **coral red** = not yet analyzed, **muted rose-plum** = analyzed general high tension, **amber** = dissociation.
  - Grouped the curve legend cleanly into `(<7)` and `(≥7)` indicators and matched unnumbered dot styling to numbered dots and the legend.
- **Curve Customization Toggles**:
  - Added Curve Settings toggles to **show/hide numbers (`1–10`) inside tension points** and to **enable/disable the Dissociation Diary** (skipping the category chooser and hiding Dissociation Diary entries from Review and PDF export when turned off).
- **Review & PDF Dissociation Diary**:
  - Added a new **Dissociation Diary** (*Dissoziationstagebuch*) card to the **Review** tab (archived by default so the screen stays uncluttered until enabled) and *"see dissociation diary"* cross-references in the Crisis Analyses summary.
  - Added a dedicated landscape **Dissociation Diary** table page to the weekly PDF report whenever active entries exist for that week.

### Changed
- **Curve Controls & Ergonomics**:
  - Placed the delete trash button in the Curve control bar's top hour-navigation row and added tap-to-delete on already-selected curve points (preserving saved analyses in the background).
  - Rounded the outer corners of the Curve grid and lowered the X-axis hour ticks slightly for clearer visual separation.
- **Compact Date Headers & Week Navigation**:
  - Date selectors on **Log** and **Curve** now omit the year when viewing the current year and show 2-digit `yy` years (`dd.mm.yy`) for past/future years; **Goals** and **Review** week headers omit redundant years on the ending date when it falls in the current year.
  - Tapping **Today** (*Heute*) or stepping forward into the current week from the week selector now lands on today's date instead of Monday.

## [3.5.0] - 2026-12-06
### Changed
- Always include the year in the **Log** and **Curve** date selector (`dd.mm.yyyy`).
- Standardized **Goals** and **Review** week range headers to `dd.mm - dd.mm.yyyy` (and `dd.mm.yyyy - dd.mm.yyyy` when crossing a year boundary).

## [3.4.0] - 2026-12-06
### Changed
- Split the largest screens (`ReviewScreen`, `DailyProtocolScreen`, and `TensionCurveScreen`) into smaller, focused widget modules and extracted `LogbookController` and Drift DAOs (`SettingsDao`, `DailyLogDao`, `TensionDao`, `SnapshotDao`) for improved maintainability and testability without changing app behavior.

## [3.3.0] - 2026-12-06
### Added
- **Cycle-Aware Day Boundaries**: Respected the configured day-cycle start hour everywhere (Goals, Curve, Log, Review, and page locking), so late-night entries before the cycle boundary (e.g. `01:00` under a `04:00–04:00` cycle) belong to the previous cycle day.
- **Timestamp-Based Tension & Crisis Storage**: Migrated tension curve points and crisis analyses to store exact timestamps instead of relative hour slots, so changing the day-cycle start hour re-buckets existing points to the correct time and day rather than shifting their hours.
- **Automatic Backup Schema Migration**: Encrypted `.logbook` backup imports now automatically upgrade older schema snapshots to the latest schema version.

### Changed
- Replaced the Review tab's settings button with the PDF export button directly in the header bar.
- Tapping an active bottom navigation tab icon while its inline settings panel is open now closes the settings panel.
- Strengthened `.logbook` encrypted backup key derivation to **PBKDF2-HMAC-SHA256** with a unique random salt per backup (`logbook-aes-gcm-v2`), while retaining backward-compatible import for `v1` backups.
- Improved local reminder scheduling to query the device's native IANA timezone on Android for accurate Daylight Saving Time transitions.
- Migrated app strings to standard Flutter `.arb` localization files (`flutter gen-l10n`).

## [3.2.3] - 2026-12-02
### Changed
- Added a subtle diagonal stripe pattern to locked text and number fields on the **Log** and **Goals** tabs to make locked entries immediately distinguishable from editable ones.
- Kept read-only fields on the **Review** tab (such as Weekly Goals and Events of the week) as solid-filled boxes without stripes.
- Unified the look of editable text boxes—including the Skills search bar, Pros/Cons matrix, and *Leaves on a Stream* exercise—so all editable inputs share consistent subtle tinting, outlines, and placeholder opacity.

## [3.2.2] - 2026-12-01
### Changed
- Swapped active vs. locked/read-only input styling across **Log**, **Goals**, and **Review** so editable boxes are lighter/transparent with a clear outline, while locked and read-only boxes have a darker filled background (especially in light mode) with the same outline.
- Aligned weekly goal numbers and daily goal weekday/date labels cleanly with uniform vertical spacing between goal boxes.

### Fixed
- Fixed **Weekly Completeness** (*Vollständigkeit der Woche*) on the Review tab so archived Log items (such as archived Menstruation) are excluded when checking whether a day is complete (`✓`) or partial (`~`).

## [3.2.0] - 2026-12-01
### Added
- **Customizable Review Layout**: Reorder and archive/unarchive Review cards directly in Review Settings, with per-card settings dialogs where applicable.
- **New Review Modules**:
  - **Weekly Completeness** (*Vollständigkeit der Woche*, active at the bottom by default): Shows daily tension curve point counts (`0` critical, `1` warning, `2+` good), tri-state Goal/Log indicators (`×` / `~` / `✓`), and leaves future days blank.
  - **Crisis Analyses Summary** (archived by default): Lists crisis analyses logged during the selected week.
  - **28-Day Skills & Behavior Breakdown** (archived by default): Summarizes skills thought-of days, average *Tried it* ratings (`Ø Ausprobiert` / `Avg tried`), and problem behavior urge/action stats over the last 4 weeks.
  - **Days Since Last Problem Behavior** (archived by default): Motivational counter showing how many days have passed since the last recorded action for a chosen problem behavior.
- **Review Collapse & Detail Toggles**: Options to start incomplete current-week *Weekly Goals* and *Events of the week* cards collapsed, and to hide their daily detail lists completely.

### Changed
- Smoothed tension curve graphs on the **Review** tab to match the **Curve** tab.
- Left-aligned *Weekly Goals* and *Events of the week* contents, vertically centered day labels in *Tageseinträge*, and filtered the daily-goals dropdown in Review to only show days with entered goals.
- Standardized empty read-only placeholders across tabs.

### Fixed
- Fixed Review layout order and settings not persisting after restarting the app.

## [3.1.0] - 2026-12-01
### Added
- **PDF Report Improvements**: Weekly protocol PDF tables now follow your customized Log layout, show up to two weekly highlights per row, and omit the reflection table when no reflection categories are active.
- **Sunday Weekly Highlight Pickers**: On Sundays in the **Log** tab, you can pick weekly highlights directly from that week's daily entries (and customize the weekly highlight title for custom reflection categories), with edits to the chosen day updating dynamically.
- **Read-Only Review Summaries**: Added read-only **Weekly Goals** and **Events of the week** cards on the **Review** tab with collapsed-by-default daily detail lists.
- **Sticky Review Matrix Headers**: The weekly protocol table on Review now keeps the left metric column and top weekday/date header pinned while scrolling, with visual buffer rows between sections.
- **Goals Carry-Over & Lock Refinement**: Added a *Last Week* / *Letzte Woche* carry-over evaluation card for unevaluated goals from the previous week, plus a new *Past weeks (empty unlocked)* lock mode and unified lock mode descriptions across all tabs.
- **Touch Drag-to-Reorder & Archiving**: Added touch-and-hold drag reordering in *Layout anpassen*, archive/unarchive support for default items, and delete-with-confirmation for archived custom items.

### Changed
- Made the **Review** tab completely read-only by moving weekly goal evaluation and weekly highlight selection to Sunday's Log tab and the Goals carry-over card.
- Locked Log text/number fields now render cleanly without editable input chrome, and locked goal/status selectors highlight only the chosen option.
- Restricted *Reflexion* (*Was ist passiert?*) custom categories to free-text fields only.
- Removed the unused Favorites filter chip on the **Skills** tab and simplified tab settings titles.

## [3.0.0] - 2026-11-30
### Added
- **Per-Tab Locking System**: Independent lock rules for **Curve**, **Goals**, and **Log** (*Kurvensperre*, *Zielsperre*, *Protokoll-Sperre*) with temporary unlock toggles and dimmed locked controls.

### Fixed
- Refined PDF export layout and crisis-safety time window behavior.

## [2.2.0] - 2026-11-21
### Changed
- Separated tab settings from the date selector and unified date navigation across all tabs.
- Placed a direct PDF export button in the **Review** header.

## [2.1.0] - 2026-11-20
### Added
- Optional user name in settings and PDF report headers.
- Custom value labels, colors, and unified value displays for custom scale/number items.
- Partial (`~`) completion status for goals, therapy tasks, and configurable skills/behaviors.
- Expanded *Skillskette* to 5 slots and updated the skills library catalog and descriptions.

### Fixed
- Improved PDF export formatting and layout consistency.

## [2.0.0] - 2026-11-19
### Added
- **Daily Goal** (*Tagesziel* & *Wochenziele*) tab for weekly and daily goal planning, plus redesigned inline per-tab settings.

### Changed
- Updated English and German translations.

### Fixed
- Fixed Android notification scheduling reliability.

## [1.0.0] - 2026-11-14
### Added
- First complete release combining all core modules: **Tension Curve** with deferred **Chain Analysis**, **Daily Log** with custom categories, **Weekly Review** matrix, **Skills** library & *Skillskette*, **PDF Export**, encrypted `.logbook` backups, and local reminder notifications.
- Persistent visibility settings for archived/hidden sections.

### Fixed
- Weekly PDF export fixes.

## [0.5.0] - 2026-11-12
### Changed
- Streamlined interface and polished layouts across tabs.

### Fixed
- Fixed PDF export and Android notification delivery.

## [0.4.0] - 2026-11-11
### Changed
- Set the **Tension Curve** as the default launch tab and improved localization copy and minor UI bugs.

## [0.3.0] - 2026-11-10
### Added
- **Skills** tab with interactive guided exercises, app icons, and Light, Dark, and Material You themes.

## [0.2.0] - 2026-11-09
### Added
- Bilingual support (English & German), redesigned Daily Log screen, custom log categories, and compact unified spacing.

## [0.1.0] - 2026-11-08
### Added
- Initial app foundation with encrypted local database storage, tension curve plotting, daily log, crisis analysis, weekly review, and themed navigation.
