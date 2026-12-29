# Changelog

All notable user-facing changes to **DBT Logbook**. For detailed engineering notes, see [CHANGELOG_TECHNICAL.md](CHANGELOG_TECHNICAL.md).

## [4.5.0] - 2026-12-29
### Added
- Configurable week start day (Monday–Sunday) in Global Settings, with backwards/forwards shift options for existing weekly goals and automatic re-homing of weekly highlights
- Two-week German & English sample backups and example PDF reports in `docs/`, plus localized READMEs with screenshot galleries and an Obtainium install guide

### Changed
- All end-of-week actions (weekly highlight pickers, weekly goal evaluation, and incomplete-week auto-collapse in Review) now follow the configured last day of the week instead of always Sunday
- Dissociation Diary PDF date/time cells now display `Weekday, dd.mm.yyyy hh:mm` across three lines

### Fixed
- Crash after pressing Enter in the backup password dialog
- Desktop backup export/import file handling and false "restored" message when canceling the file picker
- PDF Table 1 and daily tension curve page headers now show the true weekday names for custom week start days

## [4.4.1] - 2026-12-28
### Added
- In-app Privacy Policy viewer (loaded offline from `PRIVACY.md`) in Global Settings
- "Not a medical device" disclaimer card in Global Settings and the first-run welcome dialog

### Changed
- Disabled Android Auto Backup and device-to-device transfer so local data stays strictly on-device
- Disabled Google's encrypted DependencyInfoBlock in Android release APKs

### Fixed
- Tension Curve "Now" button and initial time selection now always round down to the most recent time slot instead of jumping ahead to the next one

## [4.4.0] - 2026-12-27
### Added
- Android 4x1 home-screen widget (1–10) with Material You colors, tap-to-deselect, and configurable background opacity
- Backup reminder banner in Global Settings after 14 days
- Independent crisis and dissociation entries for half-hour curve points
- Divider bar between 6 and 7 on tension buttons (app and widget)

### Fixed
- Embedded Unicode font in PDF exports for umlauts and special symbols

## [4.3.1] - 2026-12-26
### Changed
- Switched Android reminders to inexact scheduling (no exact-alarm permission required)
- Capitalized Android launcher app name to "Logbook"
- Configured release signing via `android/key.properties` for Google Play builds

## [4.3.0] - 2026-12-26
### Added
- Configurable tension curve intervals (30 min, 1 h, 2 h)
- In-app Changelog popup in Global Settings
- Miscellaneous section in Curve settings

### Changed
- Simplified first-time welcome screen

### Fixed
- Crash when canceling the Name dialog

## [4.2.0] - 2026-12-26
### Added
- Anti-dissociation skill chain alongside high-tension chain
- Swipeable dual-chain view in the emergency popup
- Separate High Tension and Dissociation tabs in Skills
- Long-press slot 5 to clear it
- Cross-tab delete protection for archived custom skills
- Stair Climbing (*Treppenlaufen*) physical activity option
- Protocol section reordering in Log settings

### Changed
- Moved dissociation toggle to Global Settings
- Removed "Start chain" guided mode and Skills search bar
- Long-press custom skills to edit instead of pen button
- More compact skill chain buttons and card icons

## [4.1.0] - 2026-12-26
### Added
- STOP skill
- Wise Mind Meditation audio player with persistent volume
- Refresh buttons for Mental Math and Word Finding
- Delete buttons for custom sensory items and archived custom skills

### Changed
- Split Distraction into Mental Math, Word Finding, and Games
- Shortened and unified skill descriptions
- Collapsible Opposite Action sections and stacked Bodyscan list
- Larger text for small vital skill instructions
- Renamed Positive Events to Counter with Positives

### Removed
- 4 Steps to a New Way and Willingness skills

### Fixed
- Wise Mind Meditation audio loading and Linux playback freezes

## [4.0.2] - 2026-12-09
### Changed
- Minor Curve and Review chart spacing polish

## [4.0.1] - 2026-12-09
### Added
- Back button closes open settings panels; double-back to exit

### Fixed
- Bottom sheet spacing above Android navigation bar

## [4.0.0] - 2026-12-09
### Added
- Integrated 5-step Dissociation Diary
- Color-coded high-tension curve dots and legend
- Toggles for curve dot numbers and dissociation diary
- Dissociation Diary card in Review and PDF export

### Changed
- Tap-to-delete on curve points and top-row trash button
- More compact date headers and "Today" navigation

## [3.5.0] - 2026-12-06
### Changed
- Always show full year in Log and Curve date selectors
- Standardized week range headers

## [3.4.0] - 2026-12-06
### Changed
- Internal code modularization

## [3.3.0] - 2026-12-06
### Added
- Cycle-aware day boundaries across all tabs
- Timestamp-based tension storage (no shifting when changing day cycle)
- Automatic schema migration on backup imports

### Changed
- Direct PDF export button in Review header
- Tapping active tab closes its open settings panel
- Stronger PBKDF2-HMAC-SHA256 backup encryption
- Improved Android timezone handling for reminders

## [3.2.3] - 2026-12-02
### Changed
- Striped pattern on locked fields and unified input styling

## [3.2.2] - 2026-12-01
### Changed
- Refined active vs. locked input contrast

### Fixed
- Archived items no longer affect Weekly Completeness

## [3.2.0] - 2026-12-01
### Added
- Customizable and reorderable Review layout
- Weekly Completeness card
- Crisis Analyses summary card
- 28-day Skills & Behavior breakdown card
- Days Since Last Problem Behavior counter

### Changed
- Smoothed tension curve graphs in Review

### Fixed
- Review layout settings now persist across restarts

## [3.1.0] - 2026-12-01
### Added
- Sunday weekly highlight pickers in Log
- Read-only Weekly Goals and Events cards in Review
- Sticky headers on the Review weekly matrix
- Previous-week goal carry-over card
- Drag-to-reorder and archiving for Log layout items

### Changed
- Made Review tab fully read-only

## [3.0.0] - 2026-11-30
### Added
- Per-tab locking for Curve, Goals, and Log

### Fixed
- PDF export and crisis-safety window refinements

## [2.2.0] - 2026-11-21
### Changed
- Unified date selector and settings layout across tabs
- Direct PDF export button in Review header

## [2.1.0] - 2026-11-20
### Added
- Optional user name in settings and PDF reports
- Custom labels and colors for custom items
- Partial completion status for goals and tasks
- Expanded Skillskette to 5 slots

## [2.0.0] - 2026-11-19
### Added
- Daily Goal tab for daily and weekly goal planning
- Inline per-tab settings

### Fixed
- Android notification scheduling reliability

## [1.0.0] - 2026-11-14
### Added
- First complete release: Tension Curve, Chain Analysis, Daily Log, Weekly Review, Skills & Skillskette, PDF export, encrypted backups, and reminders

## [0.5.0] - 2026-11-12
### Changed
- Interface and layout polish across tabs

### Fixed
- PDF export and Android notification delivery

## [0.4.0] - 2026-11-11
### Changed
- Tension Curve as default launch tab and copy improvements

## [0.3.0] - 2026-11-10
### Added
- Skills tab, app icons, and Light, Dark, and Material You themes

## [0.2.0] - 2026-11-09
### Added
- English & German localization and custom log categories

## [0.1.0] - 2026-11-08
### Added
- Initial app foundation with encrypted database and core screens
