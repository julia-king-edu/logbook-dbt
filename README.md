# Logbook (DBT Companion App)

## Executive Summary

Transposing paper-based Dialectical Behavior Therapy (DBT) worksheets (*Spannungskurve* and *Wochenprotokoll*) into a mobile format presents a classic UX paradox: high tracking burden vs. high cognitive load during crisis.

When patients experience intense distress (high *Spannung*), filling out dense forms or navigating complex menus causes immediate drop-off. Logbook addresses this through micro-interaction design, dynamic user-driven curve plotting, local-first privacy, and therapist-oriented export tools.

## Core UX Philosophy: Zero-Friction Principles

1. **Tap-First, Type-Later:** 90% of tracking uses quick sliders, segmented selectors, and toggles. Text entries are optional during high-tension states.
2. **Dynamic Canvas & User-Controlled Boundaries:** Days start and end whenever the user chooses (for example, 04:00 to 03:59), and curves start blank so users plot points only when needed.
3. **Context-Aware Micro-Check-ins:** Replace daunting end-of-day forms with quick, scheduled or user-triggered 10-second check-ins.
4. **Crisis Mode & Deferred Analysis:** Tension ≥ 7/10 or Suicidal Ideation ≥ 4/6 locks out complex logging and serves grounding skills. Chain analysis prompts are deferred until distress subsides.
5. **100% Local, Encrypted & Backed Up:** Data remains on-device via SQLite with SQLCipher encryption and user-controlled encrypted local backups.

## App Architecture & Data Mapping

```text
                  ┌─────────────────────────────────────────┐
                  │                LOGBOOK                  │
                  └────────────────────┬────────────────────┘
                                       │
         ┌─────────────────────────────┼─────────────────────────────┐
         ▼                             ▼                             ▼
┌───────────────────┐        ┌───────────────────┐        ┌───────────────────┐
│  1. DAILY TRACK   │        │ 2. SPANNUNGSKURVE │        │  3. CLINICIAN DASH│
│  (Wochenprotokoll)│        │   (Tension Curve) │        │ (Session Review)  │
└───────────────────┘        └───────────────────┘        └───────────────────┘
```

## Feature Modules

### 1) Dynamic Daily Protocol (*Wochenprotokoll*)

#### Data points

- **Qualitative Events:** Pleasant events, unpleasant events, self-efficacy moment.
- **Core Metrics (0–5):** Distress, self-compassion, dissociation.
- **Suicidal Ideation (0–6):** Standard DBT scale (`0 = none` to `6 = action`).
- **Custom Target Behaviors:** Configurable behaviors with Urge (0–5) and Action Taken (Yes/No).
- **Custom Skills & Acceptance:** `Neue Wege: (Selbst-)Akzeptanz üben` states (thought of / tried / applied).
- **Basic Needs:** Hydration and sleep tracking.

#### UI / UX implementation

- Card-based daily flow with collapsible sections, sliders, and tappable chip cards.
- Clinical Safety Net: Suicidal ideation `>= 4` triggers immediate safety protocol (local emergency numbers, therapist contact, grounding tools).
- Weekly highlights prompts for most pleasant and unpleasant weekly events.

#### Code-gen specification

```json
{
  "screen": "DailyProtocolScreen",
  "layout": "SingleChildScrollView",
  "theme": "DarkTeal",
  "components": [
    {
      "type": "HeaderWidget",
      "properties": { "title": "Daily Log", "cycleOffset": "04:00-03:59" }
    },
    {
      "type": "SliderCard",
      "id": "distress_metric",
      "label": "Not / Elend (Distress)",
      "range": [0, 5],
      "step": 1,
      "colorGradient": ["#00B4D8", "#FFB703", "#E63946"]
    },
    {
      "type": "SliderCard",
      "id": "suicidal_ideation",
      "label": "Suicidal Ideation",
      "range": [0, 6],
      "triggerThreshold": 4,
      "onThresholdExceeded": "launchSafetyProtocol()"
    },
    {
      "type": "ChipSelectorGroup",
      "id": "target_behaviors",
      "items": ["Urge (0-5)", "Action (Yes/No)"]
    },
    {
      "type": "FAB",
      "id": "emergency_kit_fab",
      "action": "openEmergencyOverlay()"
    }
  ]
}
```

### 2) Freeform Tension Curve (*Spannungskurve*)

#### Data points & UX mechanics

- User-defined day boundaries (e.g., 04:00→03:59).
- Empty canvas with tap-to-add tension points (`1–10`).
- Catmull-Rom spline interpolation to connect points.
- No missing-entry clutter for unlogged segments.

```text
Tension (1-10)
  10 |
   8 |          * (14:30 - Tension 8)
   6 |         / \
   4 |  *-----*   \_______* (21:00 - Tension 3)
   2 | (08:00 - Tension 4)
   0 └───────────────────────────────────────
     04:00          12:00          20:00          03:59 (Custom Cycle)
```

- If a point reaches `>= 7`, activate crisis-mode UI isolation and enqueue deferred chain analysis.
- Deferred wizard sequence: Situation → Thoughts → Feelings → Behavior → Consequences.

#### Code-gen specification

```json
{
  "screen": "SpannungskurveCanvasScreen",
  "customPainter": "SplineCurvePainter",
  "canvasConfig": {
    "xAxisStart": "04:00",
    "xAxisEnd": "03:59",
    "yAxisRange": [1, 10],
    "interpolation": "CatmullRomSpline"
  },
  "interactions": {
    "onTapDown": "addTensionPoint(timestamp, tensionValue)",
    "onPointDrag": "updateTensionPoint(id, newValue)"
  },
  "stateTriggers": [
    {
      "condition": "tension >= 7",
      "actions": [
        "activateCrisisIsolationUI()",
        "enqueueDeferredAnalysis(timestamp)"
      ]
    }
  ]
}
```

### 3) Crisis Mode Isolation Overlay

#### Human UI/UX description

- Full-screen calm navy/teal backdrop that hides complex forms/navigation.
- Immediate TIPP cards:
  - Temperature (ice bag/cold water)
  - Paced breathing (4s inhale, 6s exhale)
  - Paired muscle relaxation (quick guided option)
- One-tap emergency actions for therapist and crisis hotline.

#### Code-gen specification

```json
{
  "screen": "CrisisModeOverlay",
  "type": "ModalOverlay",
  "modalBehavior": "PreventDismissibleWithoutConfirmation",
  "components": [
    {
      "type": "VisualPacedBreaker",
      "inhaleDurationSec": 4,
      "exhaleDurationSec": 6,
      "animation": "ExpandingCircle"
    },
    {
      "type": "GroundingSkillCard",
      "title": "TIPP - Ice Bag / Cold Water",
      "instruction": "Hold ice pack to eyes and cheeks for 30 seconds."
    },
    {
      "type": "DirectActionButtonGroup",
      "buttons": [
        { "label": "Call Therapist", "action": "tel:${therapist_phone}" },
        { "label": "Crisis Helpline", "action": "tel:116123" }
      ]
    }
  ]
}
```

### 4) Therapist Dashboard & Vector Export

#### Human UI/UX description

- Weekly matrix view mirroring paper *Wochenprotokoll*.
- Multi-day curve overlay for weekly pattern spotting.
- Export toolbar for vector PDF + AirPrint/local transfer.

#### Code-gen specification

```json
{
  "screen": "TherapistDashboardScreen",
  "layout": "SplitView",
  "components": [
    {
      "type": "WeeklyMatrixTable",
      "dataSource": "DailyLogRepository",
      "columns": ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"],
      "rows": ["Distress", "Self-Compassion", "Dissociation", "Target Behaviors"]
    },
    {
      "type": "MultiCurveOverlayChart",
      "datasets": ["CurrentWeekSplines", "PreviousWeekSplines"]
    },
    {
      "type": "ExportBar",
      "actions": [
        { "id": "pdf_export", "handler": "PdfReportGenerator.buildA4Vector()" },
        { "id": "airprint", "handler": "PrintingService.directPrint()" }
      ]
    }
  ]
}
```

## Value-Add Features

| Feature | Concept | Purpose |
| --- | --- | --- |
| Emergency Skill Kit | Floating crisis button with TIPP and paced breathing guides | Reduces cognitive overload at high tension (`>= 7`) |
| Configurable Day Cycles | Custom day boundaries (`04:00→03:59`, etc.) | Supports non-standard routines |
| Spline Curve Engine | Tap dots + auto smooth interpolation | Removes rigid hourly prompts |
| Encrypted Local Backups | AES-encrypted `.logbook` export/import | Prevents data loss on device replacement |
| Biometric Lock | FaceID / fingerprint / PIN | Protects sensitive therapy entries |

## Technical Stack (Flutter)

```text
┌─────────────────────────────────────────────────────────────────┐
│                           TECH STACK                            │
├───────────────────┬─────────────────────────────────────────────┤
│ Framework         │ Flutter (Dart) — Cross-platform iOS/Android │
├───────────────────┼─────────────────────────────────────────────┤
│ Local Database    │ Drift (SQLite + SQLCipher Encryption)       │
├───────────────────┼─────────────────────────────────────────────┤
│ State Management  │ Riverpod 2.0 (Clean architecture)           │
├───────────────────┼─────────────────────────────────────────────┤
│ Tension Plotting  │ CustomPainter + Path (Spline Interpolation) │
├───────────────────┼─────────────────────────────────────────────┤
│ PDF Generation    │ pdf & printing Dart packages                │
└───────────────────┴─────────────────────────────────────────────┘
```

## Folder Structure

```text
lib/
├── main.dart                     # App entrypoint
├── app/                          # App shell & theme tokens (dark/light/Material You)
├── core/
│   ├── database/                 # Drift SQLite/SQLCipher schema & persistence
│   ├── models/                   # DailyProtocolLog, TensionPoint, CrisisAnalysis, LogbookConfig
│   └── utils/                    # Shared helpers (e.g. YYYYMMDD date_key conversions)
├── features/
│   ├── backup/                   # Encrypted .logbook backup export/import
│   ├── chain_analysis/           # Deferred 5-step high-tension chain analysis sheet
│   ├── crisis/                   # Crisis safety sheet & emergency skill kit
│   ├── daily_protocol/           # Daily log tab (sliders, toggles, custom items)
│   ├── home/                     # Tabbed shell & settings modal
│   ├── notifications/            # Local daily check-in reminder scheduling
│   ├── reports/                  # Vector A4 PDF report generator
│   ├── review/                   # Weekly review matrix, pattern averages & PDF export
│   ├── shared/                   # Reusable widgets (DaySelector)
│   ├── skills/                   # Skills library, Skillskette & interactive exercises
│   └── tension_curve/            # 24h tension curve plot & CustomPainter
└── l10n/                         # German & English localizations (app + split skills/)
```

## Development Roadmap (4 Weeks)

- **Week 1:** Drift + SQLCipher setup, custom config models, day-cycle offsets.
- **Week 2:** Freehand tension canvas with spline interpolation; daily card flow; suicidal ideation safety trigger.
- **Week 3:** Deferred chain analysis prompts; vector PDF generation matching worksheet templates.
- **Week 4:** Emergency skill kit, local notifications, AES backup/restore, and check-in speed polish (< 30s target).

## Pitch Summary

> Logbook transforms paper DBT tracking into a 30-second daily habit tailored to each patient's routine. With customizable day boundaries, dynamic curve plotting, and isolated crisis intervention, it minimizes logging friction during dysregulation while keeping health data private and encrypted on-device, and still provides clinicians with familiar paper-replica reports.
