**English** | [Deutsch](README.de.md)

# Logbook — DBT Companion App

A local companion app for **Dialectical Behavior Therapy (DBT)**. Logbook digitizes classic DBT worksheets (*Weekly Protocol*, *Tension Curve*, *Dissociation Diary*) and presents your entries in clear weekly matrices and tension curves. Exporting to PDF is supported and generates the familiar overview for therapists.

<p align="center">
  <img src="docs/screenshots/en/feature_graphic.png" alt="Logbook — DBT Companion App" width="720" />
</p>

<p align="center">
  <img src="docs/screenshots/en/curve.png" alt="Digital Tension Curve" width="200" />
  <img src="docs/screenshots/en/chain.png" alt="Interactive Skills Chain" width="200" />
  <img src="docs/screenshots/en/log.png" alt="Daily & Weekly Log" width="200" />
  <img src="docs/screenshots/en/goals.png" alt="Daily & Weekly Goals" width="200" />
</p>
<p align="center">
  <img src="docs/screenshots/en/review.png" alt="Weekly Summaries & PDF Export" width="200" />
  <img src="docs/screenshots/en/goals-combined.png" alt="Light & Dark Themes" width="200" />
  <img src="docs/screenshots/en/review-combined.png" alt="Material You Theme" width="200" />
</p>

---

## Key Features

- **Daily & Weekly Goals**:
  - Weekly 7-day goal view for planning daily goals.
  - Entered goals appear in the Daily Protocol (for end-of-day evaluation) and are included in the weekly PDF report.
- **24-Hour Tension Curve (*Spannungskurve*)**:
  - Tap to add, edit, or delete tension points.
  - **Configurable Day Cycle & Intervals**: Freely selectable day start time (e.g. `04:00 → 04:00`) and configurable tension curve interval (every **30 min**, **1 hour**, or **2 hours**).
  - **Home-Screen Widget**: `4×1` widget (`1–10`) with Material You colors, tap-to-deselect, and configurable background transparency — logs straight without opening the app.
- **Daily Protocol (*Wochenprotokoll*)**:
  - Card-based daily log with daily goal evaluation.
  - Tracks daily events (pleasant events, difficult events, self-efficacy), therapy-relevant metrics (distress, self-compassion, suicidal ideation, dissociation, sleep quality, therapy trust, pleasant activities, exercise), *New Ways*, problem behaviors (urge & action), applied skills, hydration (mL), and weekly highlights.
  - Protocol layout, contents, and problem behaviors / *New Ways* are freely customizable.
- **Dissociation Features**:
  - All dissociation-related features can be enabled or disabled in settings, keeping the app simpler when dissociation is not a concern.
- **Weekly Review & PDF Export**:
  - Customizable, reorderable review modules: **Weekly Goals**, **Events of the week**, 7-day *Weekly Protocol* matrix, average tension curve, **Weekly Completeness**, **Crisis Analyses**, **Dissociation Diary**, and more.
  - Data can be exported as PDF, containing the weekly protocol matrix (incl. daily goals), one tension curve per day incl. chain analyses, and the **Dissociation Diary** (if dissociation features are enabled). The export layout follows common DBT worksheets ([example PDF](docs/example-weekly-report-en.pdf)).
- **Skills Library & *Skill Chains***:
  - Built-in DBT skills library (grouped into high distress, crisis survival, emotion regulation, and mindfulness).
  - Custom skills can be added.
  - When dissociation features are enabled, the Skills tab splits into **High Tension** and **Dissociation** with separate skill chains.
- **Crisis Safety, Chain Analysis & Dissociation Diary**:
  - High tension (`>= 7/10`) or elevated suicidal ideation opens a popup with your skill chain and emergency contacts. Also always reachable via the emergency button in the bottom right.
  - At high tension (`>= 7/10`), you can fill out a **Chain Analysis** (*Situation → Thoughts → Feelings → Behavior → Consequences*) so you can share the situation in therapy later.
  - When dissociation features are enabled, you can fill out the **Dissociation Diary** instead (*Symptoms → Triggers → Vulnerability & Early Warning Signs → Skills Tried & Helpfulness → Consequences*).
- **Settings & Notifications**:
  - Global settings available from every tab (theme, language (German & English), default launch tab, day start time, week start day, ...).
  - Tab-specific settings split across individual tabs to avoid clutter.
  - Optional daily reminders per tab (Goals, Curve, and Log).
- **Privacy & Encrypted Backups**:
  - All data is stored locally in an encrypted SQLite/SQLCipher database.
  - Android Auto Backup and device-to-device transfer are explicitly disabled.
  - Export and restore `.logbook` backups encrypted with **AES-256-GCM** using a user-chosen password.

---

## Platforms & Installation

### Install on Android

#### Option 1 (Recommended): Install & Auto-Update with Obtainium

[Obtainium](https://github.com/ImranR98/Obtainium) installs Logbook directly from GitHub Releases and enables automatic updates.

1. Install **Obtainium** from the [Obtainium Website](https://obtainium.imranr.dev/) or F-Droid.
2. Open this [one-tap Obtainium import link](https://apps.obtainium.imranr.dev/redirect?r=obtainium://app/%7B%22id%22%3A%22com.jk.logbook%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2Fjulia-king-edu%2Flogbook-dbt%22%2C%22author%22%3A%22julia-king-edu%22%2C%22name%22%3A%22Logbook%22%7D) on your phone.
   *(Or manually in Obtainium: tap **Add App**, paste `https://github.com/julia-king-edu/logbook-dbt`, and tap **Add**.)*
3. Tap **Install** and allow Android to install apps from Obtainium.
4. Obtainium will now notify you automatically whenever new versions are available.

#### Option 2: Direct APK Download

Download the latest `.apk` file from [GitHub Releases](https://github.com/julia-king-edu/logbook-dbt/releases/latest) and open it on your Android device. With this option, updates need to be installed manually.

### Supported Platforms

Logbook is built with Flutter for native mobile and desktop platforms:

| Platform | Status | Notes |
| --- | --- | --- |
| **Android** | Supported | SQLCipher (`sqlcipher_flutter_libs`), local notifications, Material You |
| **iOS** | Theoretically Compatible | SQLCipher, local notifications |
| **Linux** | Theoretically Compatible | Native SQLite/SQLCipher, local notifications, `.desktop` entry included; install `gst-plugins-good` for MP3 playback in Wise Mind Meditation |
| **macOS** | Theoretically Compatible | Native SQLite/SQLCipher |
| **Windows** | Theoretically Compatible | Native SQLite/SQLCipher |
| **Web** | Not Supported | `web/` exists in the repo, but persistence currently relies on `dart:io` / `NativeDatabase` |

Releases are currently only provided for Android.

## Privacy & Disclaimer

- **Privacy**: All data is stored locally on your device in an encrypted SQLCipher database with no analytics, tracking, or cloud sync. See [PRIVACY.md](PRIVACY.md).
- **Disclaimer**: Logbook is a self-help and therapy companion designed to digitize DBT worksheets. It is **not** a medical device, does not provide diagnosis or treatment, and is not a replacement for professional care or emergency services. If you are in immediate danger, contact your local emergency number.

---

## Build from Source (For Developers)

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

# 3. (Optional) Regenerate Drift database code
dart run build_runner build --delete-conflicting-outputs

# 4. Run on your connected device or desktop target
flutter run
```

> [!NOTE]
> For release builds, you can pass a custom database key at compile time:
> ```bash
> flutter build apk --dart-define=LOGBOOK_DB_KEY="your-secret-key"
> ```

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
│   └── utils/                        # Cycle-aware date-key helpers (YYYYMMDD)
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
