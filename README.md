# Logbook — DBT Companion App

A local-first, privacy-focused **Dialectical Behavior Therapy (DBT)** companion built with Flutter. Logbook digitizes paper DBT worksheets (*Wochenprotokoll* and *Spannungskurve*) into a fast, low-friction daily habit—designed to stay usable even during high distress, while giving clinicians familiar weekly matrix & tension-curve PDF reports.

---

## Key Features

- **Daily Goals (*Tagesziel*)**:
  - Weekly 7-day goal view for planning daily goals with read-only achievement indicators.
  - Integrates directly with the Daily Protocol for end-of-day goal evaluation and appears in the weekly PDF report.
- **24-Hour Tension Curve (*Spannungskurve*)**:
  - Tap-to-plot, tap-to-delete active hour points (preserving saved analyses), and drag crosshair preview on a rounded 24-hour canvas with smooth spline interpolation.
  - Optional numbered dots (`1–10`, toggleable in Curve settings) and status-colored high-tension markers (`>= 7`: coral red = unanalyzed, muted rose-plum = analyzed high tension, amber = dissociation) reflected in the grouped `(<7)` / `(≥7)` legend.
  - **Configurable Day Cycle & Intervals**: Set when your day starts and ends (e.g., `04:00 → 04:00`) and choose **30 min**, **1 hour**, or **2 hour** intervals (with independent half-hour crisis/dissociation entries).
  - **Android Home-Screen Widget**: Compact `4×1` quick tension widget (`1–10`) with Material You colors, tap-to-deselect, and configurable background transparency — logs straight to the active interval slot without opening the app.
- **Daily Protocol (*Wochenprotokoll*)**:
  - Card-based daily log with collapsible, progress-badged sections, a compact 1-line daily goal evaluation header, and debounced auto-save.
  - Tracks qualitative events (pleasant events, difficult events, self-efficacy moments), core metrics (distress, self-compassion, suicidal ideation, dissociation, sleep quality, therapy trust, pleasant activities, exercise), *Neue Wege* acceptance states, problem behaviors (urge & action), applied skills, hydration (mL), and weekly highlights.
  - Customizable log layout (including reordering Protocol sections) and archivable custom problem behaviors & *Neue Wege* skills.
- **Weekly Review & Vector PDF Export**:
  - Customizable, reorderable, and archivable Review modules: **Weekly Goals**, **Events of the week**, 7-day *Wochenprotokoll* matrix, smoothed hourly tension pattern comparison, **Weekly Completeness** (*Vollständigkeit der Woche*), **Crisis Analyses Summary** (with *"see dissociation diary"* cross-references), **Dissociation Diary** (*Dissoziationstagebuch*, archivable), **28-Day Skills & Behavior Breakdown**, and **Days Since Last Problem Behavior** counter.
  - Multi-page **A4 landscape vector PDF** export containing the weekly protocol matrix (with daily goals & achievement checkmarks), 7 daily tension-curve pages with chain analyses, and a dedicated **Dissociation Diary** (*Dissoziationstagebuch*) page when active entries exist.
- **Skills Library & Dual *Skillsketten***:
  - Built-in DBT skills library with custom user-defined skills (long-press to edit; delete support with cross-tab safety checks when archived), interactive sensory and distraction exercises (including the 4-step **STOP** skill, refreshable **Mental Math** / **Word Finding** generators, stacked **Bodyscan**, **Stair Climbing** / *Treppenlaufen*, and a **Wise Mind Meditation** audio player with persistent volume).
  - When dissociation features are enabled, separates the Skills tab into **High Tension** and **Dissociation** views with independent skill lists and **5-slot *Skillsketten*** (swipeable in the emergency popup).
- **Crisis Safety, Deferred Chain Analysis & Dissociation Diary (*Dissoziationstagebuch*)**:
  - High tension (`>= 7/10`) or elevated suicidal ideation triggers a calm safety sheet with grounding prompts and configurable trusted/hotline contacts.
  - Tapping a high-tension peak (`>= 7/10`) opens a unified **Category Chooser** (when the Dissociation Diary is enabled in Curve settings) to select either the **5-Step Chain Analysis** (*Situation → Thoughts → Feelings → Behavior → Consequences*) or the **5-Step Dissociation Diary** (*Symptoms → Triggers → Vulnerability & Early Warning Signs → Skills Tried & Helpfulness → Consequences*, automatically reusing the curve point's tension rating).
  - Editing an existing analysis opens directly on Page 1, with `Back` allowing you to switch categories without losing previously entered answers.
- **Emergency Skill Kit**:
  - Always-accessible floating action button across all tabs featuring an animated 10-second paced breathing guide, quick TIPP/crisis skills, configurable crisis contacts, and your personal *Skillskette*.
- **Inline Per-Tab Settings & Notifications**:
  - Unified inline setup mode on Goal, Curve, Log, and Review showing animated, color-coded panels for per-tab **Notifications**, **Tab Settings** (Curve recency window & numbered curve dots; Log section order, layout, problem behaviors & *Neue Wege*), and **Global Settings** (theme/Material You/language controls, default launch tab, day cycle, dissociation features toggle, crisis contacts, and encrypted backups).
- **Bilingual & Themeable**:
  - Full **English** and **German** localization (including the skills library).
  - 6 theme modes: System Material You (default), System Regular, Dark, Light, Material You Dark, and Material You Light.
- **Local-First Privacy & Encrypted Backups**:
  - All data stays on-device in an encrypted SQLite/SQLCipher database (with Android Auto Backup and device-to-device data extraction explicitly disabled via `allowBackup="false"` and `data_extraction_rules.xml`).
  - Export and restore `.logbook` backups encrypted with **AES-256-GCM** using a user-chosen password (with a gentle 14-day backup reminder).
  - Optional per-tab local daily reminder notifications (Goal, Curve, and Log).
  - Global Settings includes a direct link to the online Privacy Policy alongside a *"Not a medical device"* disclaimer (also shown in the first-run welcome dialog).

---

## Platforms & Installation

### Supported Platforms

Logbook is built with Flutter for native mobile and desktop platforms:

| Platform | Status | Notes |
| --- | --- | --- |
| **Android** | Supported | SQLCipher (`sqlcipher_flutter_libs`), local notifications, Material You dynamic color |
| **iOS** | Supported | SQLCipher, local notifications |
| **Linux** | Supported | Native SQLite/SQLCipher, local notifications, `.desktop` entry included; install `gst-plugins-good` for MP3 playback in Wise Mind Meditation |
| **macOS** | Supported | Native SQLite/SQLCipher |
| **Windows** | Supported | Native SQLite/SQLCipher |
| **Web** | Scaffold only | `web/` exists in the repo, but persistence currently relies on `dart:io` / `NativeDatabase` |

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.12.0`)
- Platform build tools for your target OS (Android Studio / Xcode / Linux CMake & GTK / Visual Studio)

### Build & Run from Source

```bash
# 1. Clone the repository
git clone https://github.com/julia-king-edu/logbook-dbt.git
cd logbook-dbt

# 2. Install dependencies
flutter pub get

# 3. (Optional) Regenerate Drift database code if you modify tables
dart run build_runner build --delete-conflicting-outputs

# 4. Run on your connected device or desktop target
flutter run
```

> [!NOTE]
> For release builds, you can pass a custom database key at compile time:
> ```bash
> flutter build apk --dart-define=LOGBOOK_DB_KEY="your-secret-key"
> ```

### Running Tests

```bash
flutter test
```

## Privacy & Disclaimer

- **Privacy**: All data is stored locally on your device in an encrypted SQLCipher database with no analytics, tracking, or cloud sync. See [PRIVACY.md](PRIVACY.md) or https://julia-king.de/logbook/privacy.
- **Disclaimer**: Logbook is a self-help and therapy companion designed to digitize DBT worksheets. It is **not** a medical device, does not provide diagnosis or treatment, and is not a replacement for professional care or emergency services. If you are in immediate danger, contact your local emergency number.

---

## Implementation Details (For Developers)

### Tech Stack & Architecture

- **Framework**: Flutter (Dart `^3.12.0`) with Material 3 and `dynamic_color`.
- **State Management**: Lightweight `ChangeNotifier` (`LogbookAppController`, `LogbookController`) + `ListenableBuilder` / `InheritedWidget` + `FutureBuilder`—no external state-management framework required.
- **Local Persistence**: [Drift](https://drift.simonbinder.eu/) (`schemaVersion = 21` with incremental migrations `1 → 21` and modular `@DriftAccessor` DAOs) backed by `NativeDatabase` and `sqlcipher_flutter_libs` (`PRAGMA key`). See [database_schema.dbml.txt](database_schema.dbml.txt) and [CHANGELOG.md](CHANGELOG.md).
  - Core tables: `LogbookSettings`, `DailyLogs`, `WeeklyReviews`, `TensionLogs`, `CrisisAnalyses`, `DissociationEntries`.
- **Encrypted Backups**: `LogbookBackupService` derives a 256-bit key via `PBKDF2-HMAC-SHA256` with a random 16-byte per-backup salt (`logbook-aes-gcm-v2`, with backward-compatible `v1` HKDF import) and encrypts a JSON database snapshot using `AES-256-GCM` (`cryptography` package), saved/loaded via `file_picker` as `.logbook` files.
- **Vector PDF Reports**: `LogbookPdfReport` uses the `pdf` package with embedded Unicode fonts (`Liberation Sans`) to render A4 landscape vector tables, daily tension plots, and the Dissociation Diary table directly from `DailyProtocolLog`, `TensionPoint`, `CrisisAnalysis`, and `DissociationEntry` models.
- **Notifications**: `LocalCheckInService` schedules daily timezone-aware reminders via `flutter_local_notifications` and `timezone` (resolving the native Android IANA timezone via `MethodChannel`).
- **Localization**: Flutter `gen-l10n` `.arb` files (`app_en.arb`, `app_de.arb`) + `AppLocalizationsExtras` and `SkillsLocalizations` supporting `en` and `de`.

### Project Structure

```text
lib/
├── main.dart                         # App entry point
├── app/
│   ├── logbook_app.dart              # Root app, locale/theme controller, DB initialization
│   └── theme/                        # Theme tokens, dimensions, Material You & dark/light palettes
├── core/
│   ├── database/                     # Drift schema, migrations (v1–v21), DAOs, SQLCipher opener
│   ├── models/                       # DailyProtocolLog, TensionPoint, CrisisAnalysis, DissociationEntry, LogbookConfig
│   └── utils/                        # Cycle-aware date-key helpers (YYYYMMDD) & external URL launcher
├── features/
│   ├── backup/                       # AES-256-GCM .logbook export/import service
│   ├── chain_analysis/               # Unified crisis category chooser, 5-step chain analysis & dissociation diary sheets
│   ├── crisis/                       # Crisis safety sheet & emergency skill kit overlay
│   ├── daily_goal/                   # Weekly daily-goal planner tab (Tagesziel)
│   ├── daily_protocol/               # Daily log tab (sliders, toggles, custom items) + widgets/
│   ├── home/                         # 5-tab NavigationBar shell, LogbookController & inline settings
│   ├── notifications/                # Local daily check-in reminder service
│   ├── reports/                      # A4 landscape vector PDF report generator
│   ├── review/                       # Weekly matrix, hourly pattern averages & PDF export + widgets/
│   ├── shared/                       # Reusable UI components (DaySelector, TabNotificationCard, TabSettingsCard, AppSnackBar)
│   ├── skills/                       # Skills library, 5-slot Skillskette & interactive exercises
│   └── tension_curve/                # 24h tension curve screen, CustomPainter & widgets/
└── l10n/                             # English & German ARB localizations (app + skills/)
test/                                 # Unit and widget tests (l10n, PDF, theme, DB, backup, controller, skills)
```
