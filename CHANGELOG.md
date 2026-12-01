# Changelog

All notable changes to **DBT Logbook** are documented in this file, reconstructed from the repository's git history.
Version numbering follows [Semantic Versioning](https://semver.org/): pre-`1.0.0` covers initial MVP milestones (`w1`–`w4` and feature stabilization), and `1.0.0` marks the first complete, end-to-end functional release.

## [3.1.0] - 2026-12-01
### Added
- Dynamic PDF table ordering mirroring the customized Log layout, with unified first columns for non-group rows, max 2 weekly highlights per row, and omission of Table 1 when no Reflexion fields are active.
- Custom weekly highlight title (`weeklyTitle`) for Reflexion free-text items and day-linked (`_weekly_day_<id>`) weekly highlight dropdowns on Sundays in the Log tab.
- Read-only **Weekly Goals** and **Events of the week** summary cards in Review, each with collapsed-by-default daily detail lists.
- Sticky left metric column and sticky horizontally-synced weekday/date header in the Review weekly matrix, plus half-height section buffer rows.
- New *Zielsperre* option (`past_weeks_empty_unlocked`) and homogenized lock mode names/descriptions across all tabs.
- Carry-over `"Last Week"` / `"Letzte Woche"` card for unevaluated previous-week goals on the Goals tab, and updated *Wochenziele* collapse rules.
- Touchscreen drag-to-reorder (`ReorderableDelayedDragStartListener`) in *Layout anpassen*, archive/unarchive for default items, and delete-with-confirmation for archived custom items.
- Database schema documentation in [database_schema.dbml.txt](database_schema.dbml.txt).

### Changed
- Moved interactive weekly goal evaluation and weekly reflection highlight selection out of Review into Sunday's Log tab (and Goals carry-over), making the Review tab 100% read-only.
- Locked Log free-text and number fields render as plain text (`---` when empty); locked `GoalStatusButton`s preserve color and border only on the selected option.
- Restricted Reflexion (*Was ist passiert?*) custom categories to free-text fields only (stripping legacy non-text items on load).
- Removed the redundant Favorites filter chip on the Skills screen and decoupled tab settings titles from tab names.

## [3.0.0] - 2026-11-30
### Added
- Independent entry-tab locking system (*Kurvensperre*, *Zielsperre*, *Protokoll-Sperre*) with per-tab unlock overrides and opacity-based locked indicators.

### Fixed
- PDF export layout and crisis-safety window refinements.

## [2.2.0] - 2026-11-21
### Changed
- Separated tab settings from the date selector and harmonized date navigation across tabs.
- Replaced the settings button in Review with a direct PDF export action to unify tab headers.
- General codebase cleanup.

## [2.1.0] - 2026-11-20
### Added
- User name support in settings and PDF reports.
- Custom value labels, colors, and unified value displays for custom scale/number items.
- Partial (`~`) completion status for goals, therapy tasks, and configurable skills/behaviors.
- Fifth slot in the *Skillskette* and updated skills library catalog/descriptions.

### Fixed
- PDF export formatting and layout issues.

## [2.0.0] - 2026-11-19
### Added
- **Daily Goal** (*Tagesziel* & *Wochenziele*) tab and refactored per-tab settings.

### Changed
- Updated German/English localization files and `README.md`.

### Fixed
- Fixed Android notification scheduling by correcting the notification icon resource.

## [1.0.0] - 2026-11-14
### Added
- First fully functional release combining all core modules: Tension Curve with crisis analysis, Daily Log with custom categories, Weekly Review matrix, Skills library, PDF export, and local notifications.
- Persistent visibility settings for archived/hidden sections (`38a7d2b` on 2026-11-15).

### Fixed
- Weekly PDF export fixes (`42e7ae7`).

## [0.5.0] - 2026-11-12
### Changed
- Streamlined codebase and polished UI across tabs.

### Fixed
- Fixed PDF export and Android notification delivery.

## [0.4.0] - 2026-11-11
### Changed
- Made the tension curve the default launch tab (`4797de0`) and improved localization copy and minor UI bugs.

## [0.3.0] - 2026-11-10
### Added
- **Skills** tab with interactive skill guidance, app icons, and light/dark/Material You themes.

## [0.2.0] - 2026-11-09
### Added
- Multi-language support (German & English), reworked logging page, custom log categories, and compact unified paddings/typography.

## [0.1.0] - 2026-11-08
### Added
- Initial project setup, `README.md` MindTide proposal, encrypted Drift/SQLCipher database foundation, and core `w1`–`w4` feature milestones (tension curve, daily log, crisis analysis, weekly review, and themed navigation bars).
