# Logbook — DBT Companion App

A local-first, privacy-focused **Dialectical Behavior Therapy (DBT)** companion built with Flutter. Logbook digitizes paper DBT worksheets (*Wochenprotokoll* and *Spannungskurve*) into a fast, low-friction daily habit—designed to stay usable even during high distress, while giving clinicians familiar weekly matrix & tension-curve PDF reports.

---

## Key Features

- **Daily Goals (*Tagesziel*)**:
  - Weekly 7-day goal view for planning daily goals with read-only achievement indicators.
  - Integrates directly with the Daily Protocol for end-of-day goal evaluation and appears in the weekly PDF report.
- **24-Hour Tension Curve (*Spannungskurve*)**:
  - Tap-to-plot and drag crosshair preview on a 24-hour canvas with smooth spline interpolation.
  - **Configurable Day Cycle**: Set when your day starts and ends (e.g., `04:00 → 04:00`) to match your real sleep/wake schedule.
- **Daily Protocol (*Wochenprotokoll*)**:
  - Card-based daily log with collapsible, progress-badged sections, a compact 1-line daily goal evaluation header, and debounced auto-save.
  - Tracks qualitative events (pleasant events, difficult events, self-efficacy moments), core metrics (distress, self-compassion, suicidal ideation, dissociation, sleep quality, therapy trust, pleasant activities, exercise), *Neue Wege* acceptance states, problem behaviors (urge & action), applied skills, hydration (mL), and weekly highlights.
  - Customizable log layout and archivable custom problem behaviors & *Neue Wege* skills.
- **Weekly Review & Vector PDF Export**:
  - Customizable, reorderable, and archivable Review modules: **Weekly Goals**, **Events of the week**, 7-day *Wochenprotokoll* matrix, smoothed hourly tension pattern comparison, **Weekly Completeness** (*Vollständigkeit der Woche*), **Crisis Analyses Summary**, **28-Day Skills & Behavior Breakdown**, and **Days Since Last Problem Behavior** counter.
  - Multi-page **A4 landscape vector PDF** export containing the weekly protocol matrix (with daily goals & achievement checkmarks) and 7 daily tension-curve pages with chain analyses.
- **Skills Library & *Skillskette***:
  - Built-in DBT skills library with search, custom user-defined skills, interactive sensory exercises (with timers and safety warnings), and a **5-slot *Skillskette*** (guided skill chain).
- **Crisis Safety & Deferred Chain Analysis**:
  - High tension (`>= 7/10`) or elevated suicidal ideation triggers a calm safety sheet with grounding prompts and configurable trusted/hotline contacts.
  - Enqueues a **Deferred 5-Step Chain Analysis** (*Situation → Thoughts → Feelings → Behavior → Consequences*) so you are never forced to write long reflections during acute distress.
- **Emergency Skill Kit**:
  - Always-accessible floating action button across all tabs featuring an animated 10-second paced breathing guide, quick TIPP/crisis skills, configurable crisis contacts, and your personal *Skillskette*.
- **Inline Per-Tab Settings & Notifications**:
  - Unified inline setup mode on Goal, Curve, Log, and Review showing animated, color-coded panels for per-tab **Notifications**, **Tab Settings** (Curve recency window; Log layout, problem behaviors & *Neue Wege*), and **Global Settings** (compact theme/Material You/language controls, default launch tab, day cycle, crisis contacts, and encrypted backups).
- **Bilingual & Themeable**:
  - Full **English** and **German** localization (including the skills library).
  - 6 theme modes: System Material You (default), System Regular, Dark, Light, Material You Dark, and Material You Light.
- **Local-First Privacy & Encrypted Backups**:
  - All data stays on-device in an encrypted SQLite/SQLCipher database.
  - Export and restore `.logbook` backups encrypted with **AES-256-GCM** using a user-chosen password.
  - Optional per-tab local daily reminder notifications (Goal, Curve, and Log).

---

## Platforms & Installation

### Supported Platforms

Logbook is built with Flutter for native mobile and desktop platforms:

| Platform | Status | Notes |
| --- | --- | --- |
| **Android** | Supported | SQLCipher (`sqlcipher_flutter_libs`), local notifications, Material You dynamic color |
| **iOS** | Supported | SQLCipher, local notifications |
| **Linux** | Supported | Native SQLite/SQLCipher, local notifications, `.desktop` entry included |
| **macOS** | Supported | Native SQLite/SQLCipher |
| **Windows** | Supported | Native SQLite/SQLCipher |
| **Web** | Scaffold only | `web/` exists in the repo, but persistence currently relies on `dart:io` / `NativeDatabase` |

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.12.0`)
- Platform build tools for your target OS (Android Studio / Xcode / Linux CMake & GTK / Visual Studio)

### Build & Run from Source

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/logbook-dbt.git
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

---

## Implementation Details (For Developers)

### Tech Stack & Architecture

- **Framework**: Flutter (Dart `^3.12.0`) with Material 3 and `dynamic_color`.
- **State Management**: Lightweight `StatefulWidget` + `InheritedWidget` (`LogbookAppController`) + `FutureBuilder`—no external state-management framework required.
- **Local Persistence**: [Drift](https://drift.simonbinder.eu/) (`schemaVersion = 16` with incremental migrations `1 → 16`) backed by `NativeDatabase` and `sqlcipher_flutter_libs` (`PRAGMA key`). See [database_schema.dbml.txt](database_schema.dbml.txt) and [CHANGELOG.md](CHANGELOG.md).
  - Core tables: `LogbookSettings`, `DailyLogs`, `TensionLogs`, `CrisisAnalyses`.
- **Encrypted Backups**: `LogbookBackupService` derives a 256-bit key via `HKDF-SHA256` from the user's password and encrypts a JSON database snapshot using `AES-256-GCM` (`cryptography` package), saved/loaded via `file_picker` as `logbook-aes-gcm-v1` `.logbook` files.
- **Vector PDF Reports**: `LogbookPdfReport` uses the `pdf` package to render A4 landscape vector tables and daily tension plots directly from `DailyProtocolLog`, `TensionPoint`, and `CrisisAnalysis` models.
- **Notifications**: `LocalCheckInService` schedules daily timezone-aware reminders via `flutter_local_notifications` and `timezone`.
- **Localization**: Custom `AppLocalizations` and split `SkillsLocalizations` supporting `en` and `de` with system-locale fallback.

### Project Structure

```text
lib/
├── main.dart                         # App entry point
├── app/
│   ├── logbook_app.dart              # Root app, locale/theme controller, DB initialization
│   └── theme/                        # Theme tokens, dimensions, Material You & dark/light palettes
├── core/
│   ├── database/                     # Drift schema, migrations (v1–v16), SQLCipher opener
│   ├── models/                       # DailyProtocolLog, TensionPoint, CrisisAnalysis, LogbookConfig
│   └── utils/                        # Date-key helpers (YYYYMMDD)
├── features/
│   ├── backup/                       # AES-256-GCM .logbook export/import service
│   ├── chain_analysis/               # Deferred 5-step high-tension chain analysis wizard
│   ├── crisis/                       # Crisis safety sheet & emergency skill kit overlay
│   ├── daily_goal/                   # Weekly daily-goal planner tab (Tagesziel)
│   ├── daily_protocol/               # Daily log tab (sliders, toggles, custom items)
│   ├── home/                         # 5-tab NavigationBar shell (Goal, Curve, Log, Review, Skills) & inline settings
│   ├── notifications/                # Local daily check-in reminder service
│   ├── reports/                      # A4 landscape vector PDF report generator
│   ├── review/                       # Weekly matrix, hourly pattern averages & PDF export
│   ├── shared/                       # Reusable UI components (DaySelector, TabNotificationCard, TabSettingsCard, AppSnackBar)
│   ├── skills/                       # Skills library, 4-slot Skillskette & interactive exercises
│   └── tension_curve/                # 24h tension curve screen & CustomPainter
└── l10n/                             # English & German localizations (app + skills/)
test/                                 # Unit and widget tests (l10n, PDF, theme, DB, protocol, skills)
```
