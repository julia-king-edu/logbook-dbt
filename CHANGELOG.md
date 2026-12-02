# Changelog

All notable user-facing changes to **DBT Logbook** are documented in this file.
Version numbering follows [Semantic Versioning](https://semver.org/): pre-`1.0.0` covers initial MVP milestones, and `1.0.0` marks the first complete, end-to-end release.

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
