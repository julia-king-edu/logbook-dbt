[English](README.md) | **Deutsch**

# Logbook — DBT-Begleit-App

Eine lokale Begleit-App für die **Dialektisch-Behaviorale Therapie (DBT)**. Logbook digitalisiert klassische DBT-Arbeitsblätter (*Wochenprotokoll*,  *Spannungskurve*, *Dissoziationstagebuch*) und präsentiert die eingetragenen Daten in übersichtlichen Wochenmatrix- und Spannungskurven. Export als PDF ist möglich und generiert die gewohnte Übersicht für Therapeut:innen.

<p align="center">
  <img src="docs/screenshots/de/feature_graphic.png" alt="Logbook — DBT-Begleit-App" width="720" />
</p>

<p align="center">
  <img src="docs/screenshots/de/curve.png" alt="Digitale Spannungskurve" width="200" />
  <img src="docs/screenshots/de/chain.png" alt="Interaktive Skillskette" width="200" />
  <img src="docs/screenshots/de/log.png" alt="Tages- & Wochenprotokoll" width="200" />
  <img src="docs/screenshots/de/goals.png" alt="Tages- & Wochenziele" width="200" />
</p>
<p align="center">
  <img src="docs/screenshots/de/review.png" alt="Wöchentliche Zusammenfassungen & PDF-Export" width="200" />
  <img src="docs/screenshots/de/goals-combined.png" alt="Hell- & Dunkel-Themes" width="200" />
  <img src="docs/screenshots/de/review-combined.png" alt="Material You Theme" width="200" />
</p>

---

## Hauptfunktionen

- **Tages- & Wochenziele**:
  - Wöchentliche 7-Tage-Zielansicht zur Planung täglicher Ziele.
  - Eingetragene Ziele tauchen im Tagesprotokoll auf (Auswertung am Tagesende) und sind im wöchentlichen PDF-Bericht enthalten.
- **24-Stunden-Spannungskurve (*Spannungskurve*)**:
  - Tippen zum Eintragen, Editieren oder Löschen von `Spannungspunkten`. 
  - **Konfigurierbarer Tageszyklus & Intervalle**: Frei wählbarer Tagesbeginn (z. B. `04:00 → 04:00`), einstellbares Intervall für die Spannungskurve (alle **30 Min.**, **1 Stunde** oder **2 Stunden**).
  - **Homescreen-Widget**: `4×1`-Widget (`1–10`) mit Material-You-Farben, Abwählen per erneutem Tippen und einstellbarer Hintergrundtransparenz -> trägt ein, ohne die App zu öffnen.
- **Tagesprotokoll (*Wochenprotokoll*)**:
  - Kartenbasiertes Tagesprotokoll mit Tagesziel-Auswertung.
  - Erfasst Tagesevents (angenehme Ereignisse, schwierige Ereignisse, Selbstwirksamkeit), therapierelevante Metriken (Belastung, Selbstmitgefühl, Suizidgedanken, Dissoziation, Schlafqualität, Therapievertrauen, angenehme Aktivitäten, Bewegung), *Neue Wege*, Problemverhalten (Drang & Handlung), angewandte Skills, Trinkmenge (mL) und Wochenhighlights.
  - Protokoll-Layout, Inhalte und Problemverhalten / *Neue Wege* frei anpassbar.
- **Dissoziationsfunktionen**
  - In den Einstellungen können alle auf Dissoziationen bezogenen Funktionen aktiviert/deaktiviert werden. Damit wird die App übersichtlicher, wenn Dissoziationen kein Problem sind. 
- **Wochenrückblick & PDF-Export**:
  - Anpassbare, sortierbare Rückblick-Module: **Wochenziele**, **Ereignisse der Woche**, 7-Tage-*Wochenprotokoll*-Matrix, durchschnittlicher Spannungsverlauf, **Vollständigkeit der Woche**, **Krisenanalysen**, **Dissoziationstagebuch**, ....
  - Export der Daten als PDF möglich. Enthält Wochenprotokoll-Matrix (inkl. Tagesziele), eine Spannungskurve pro Tag inkl. Verhaltensanalysen, sowie das **Dissoziationstagebuch** (falls Dissoziationsfunktionen aktiviert sind). Das Export-Format folgt gängigen DBT-Arbeitsblättern ([Beispiel-PDF](docs/beispiel-wochenbericht-de.pdf)). 
- **Skills-Bibliothek & *Skillsketten***:
  - Integrierte DBT-Skills-Bibliothek (aufgeteilt in Hochstress, Krisenbewältigung, Gefühlsregulation und Achtsamkeit).
  - Eigene Skills hinzufügbar.
  - Bei aktivierten Dissoziationsfunktionen trennt der Skills-Tab zwischen **Hochspannung** und **Dissoziation** mit eigenen Skillsketten.
- **Krisensicherheit, Verhaltensanalyse & Dissoziationstagebuch**:
  - Hohe Anspannung (`>= 7/10`) oder erhöhte Suizidgedanken öffnen ein Popup mit der Skillskette und Notfallkontakten. Auch über dauerhaft vorhandenen Notfall-Button unten rechts erreichbar.
  - Bei Hochspannung (`>= 7/10`) kann eine **Verhaltensanalyse** (*Situation → Gedanken → Gefühle → Verhalten → Konsequenzen*) ausgefüllt werden, um die Situation später in der Therapie weitergeben zu können.
  - Wenn Dissoziationsfunktionen aktiviert wurden, kann alternativ zur Verhaltensanalyse das **Dissoziationstagebuch** ausgefüllt werden (*Symptome → Auslöser → Verwundbarkeit & Frühwarnzeichen → Ausprobierte Skills & Hilfreichkeit → Konsequenzen*). 
- **Einstellungen & Benachrichtigungen**:
  - Globale Einstellungen auf jedem Tab verfügbar (Theme, Sprache (Deutsch & Englisch), Start-Tab, Tagesbeginn, Wochenbeginn, ...).
  - Tab-Spezifische Einstellungen aufgeteilt auf die einzelnen Tabs, um nicht zu überfordern.
  - Optionale Erinnerungen pro Tab (Ziele, Kurve und Protokoll).
- **Datenschutz & verschlüsselte Backups**:
  - Alle Daten sind lokal in einer verschlüsselten SQLite/SQLCipher-Datenbank gespeichert.
  - Android Auto-Backup und Geräteübertragung explizit deaktiviert.
  - Export und Wiederherstellung von `.logbook`-Backups, verschlüsselt mit **AES-256-GCM** und selbst gewähltem Passwort.

---

## Plattformen & Installation

### Installation auf Android

#### Option 1 (Empfohlen): Installieren & automatische Updates über Obtainium

[Obtainium](https://github.com/ImranR98/Obtainium) installiert Logbook direkt aus den GitHub Releases und ermöglicht automatische Updates.

1. Installiere **Obtainium** über die [Obtainium Website](https://obtainium.imranr.dev/) oder F-Droid.
2. Öffne diesen [Obtainium-Direktimport-Link](https://apps.obtainium.imranr.dev/redirect?r=obtainium://app/%7B%22id%22%3A%22com.jk.logbook%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2Fjulia-king-edu%2Flogbook-dbt%22%2C%22author%22%3A%22julia-king-edu%22%2C%22name%22%3A%22Logbook%22%7D) auf deinem Smartphone.
   *(Oder manuell in Obtainium: tippe auf **App hinzufügen**, füge `https://github.com/julia-king-edu/logbook-dbt` ein und tippe auf **Hinzufügen**.)*
3. Tippe auf **Installieren** und erlaube Android die Installation über Obtainium.
4. Obtainium benachrichtigt nun automatisch, wenn neue Versionen verfügbar sind.

#### Option 2: Direkter APK-Download

Lade die neueste `.apk`-Datei aus den [GitHub Releases](https://github.com/julia-king-edu/logbook-dbt/releases/latest) herunter und öffne sie auf deinem Android-Gerät. Bei dieser Option müssen Updates manuell installiert werden.

### Unterstützte Plattformen

Logbook wird mit Flutter für native Mobil- und Desktop-Plattformen entwickelt:

| Plattform | Status | Hinweise |
| --- | --- | --- |
| **Android** | Unterstützt | SQLCipher (`sqlcipher_flutter_libs`), lokale Benachrichtigungen, Material You |
| **iOS** | Theoretisch Kompatibel | SQLCipher, lokale Benachrichtigungen |
| **Linux** | Theoretisch Kompatibel | Natives SQLite/SQLCipher, lokale Benachrichtigungen, `.desktop`-Datei enthalten; für MP3-Wiedergabe bei Wise Mind Meditation `gst-plugins-good` installieren |
| **macOS** | Theoretisch Kompatibel | Natives SQLite/SQLCipher |
| **Windows** | Theoretisch Kompatibel | Natives SQLite/SQLCipher |
| **Web** | Nicht Unterstützt | `web/` existiert im Repo, die Speicherung nutzt aktuell jedoch `dart:io` / `NativeDatabase` |

Releases bestehen aktuell nur für Android.

## Datenschutz & Haftungsausschluss

- **Datenschutz**: Alle Daten werden lokal auf deinem Gerät in einer verschlüsselten SQLCipher-Datenbank gespeichert – ohne Analysedaten, Tracking oder Cloud-Sync. Siehe [PRIVACY.md](PRIVACY.md).
- **Haftungsausschluss**: Logbook ist eine Selbsthilfe- und Therapiebegleit-App zur Digitalisierung von DBT-Arbeitsblättern. Sie ist **kein** Medizinprodukt, stellt keine Diagnosen oder Behandlungen bereit und ersetzt keine professionelle Versorgung oder Notfalldienste. Wende dich in akuter Gefahr bitte an deinen örtlichen Notruf.

---

## Selbst Kompilieren (für Entwickler:innen)

### Voraussetzungen

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.12.0`)
- Plattform-Build-Tools für das Ziel-Betriebssystem (Android Studio / Xcode / Linux CMake & GTK / Visual Studio)

### Aus dem Quellcode bauen & starten

```bash
# 1. Repository klonen
git clone https://github.com/julia-king-edu/logbook-dbt.git
cd logbook-dbt

# 2. Abhängigkeiten installieren
flutter pub get

# 3. (Optional) Drift-Datenbankcode neu generieren
dart run build_runner build --delete-conflicting-outputs

# 4. Auf verbundenem Gerät oder Desktop starten
flutter run
```

> [!NOTE]
> Für Release-Builds lässt sich ein eigener Datenbankschlüssel beim Kompilieren übergeben:
> ```bash
> flutter build apk --dart-define=LOGBOOK_DB_KEY="your-secret-key"
> ```

## Implementierungsdetails (für Entwickler:innen)

### Tech-Stack & Architektur

- **Framework**: Flutter (Dart `^3.12.0`) mit Material 3 und `dynamic_color`.
- **State Management**: Leichtgewichtige `ChangeNotifier` (`LogbookAppController`, `LogbookController`) + `ListenableBuilder` / `InheritedWidget` + `FutureBuilder` – kein externes State-Management-Framework nötig.
- **Lokale Persistenz**: [Drift](https://drift.simonbinder.eu/) (`schemaVersion = 21` mit inkrementellen Migrationen `1 → 21` und modularen `@DriftAccessor`-DAOs) auf Basis von `NativeDatabase` und `sqlcipher_flutter_libs` (`PRAGMA key`). Siehe [database_schema.dbml.txt](database_schema.dbml.txt) und [CHANGELOG.md](CHANGELOG.md).
  - Kerntabellen: `LogbookSettings`, `DailyLogs`, `WeeklyReviews`, `TensionLogs`, `CrisisAnalyses`, `DissociationEntries`.
- **Verschlüsselte Backups**: `LogbookBackupService` leitet einen 256-Bit-Schlüssel per `PBKDF2-HMAC-SHA256` mit zufälligem 16-Byte-Salt (`logbook-aes-gcm-v2`, abwärtskompatibler `v1`-HKDF-Import) ab und verschlüsselt einen JSON-Datenbanksnapshot mit `AES-256-GCM` (`cryptography`-Paket), gespeichert/geladen über `file_picker` als `.logbook`-Datei.
- **Vektor-PDF-Berichte**: `LogbookPdfReport` nutzt das `pdf`-Paket mit eingebetteten Unicode-Schriften (`Liberation Sans`), um A4-Querformat-Vektortabellen, tägliche Spannungskurven und das Dissoziationstagebuch direkt aus den Modellen zu rendern.
- **Benachrichtigungen**: `LocalCheckInService` plant tägliche, zeitzonenbewusste Erinnerungen über `flutter_local_notifications` und `timezone` (inkl. nativer Android-IANA-Zeitzone via `MethodChannel`).
- **Lokalisierung**: Flutter `gen-l10n` `.arb`-Dateien (`app_en.arb`, `app_de.arb`) + `AppLocalizationsExtras` und `SkillsLocalizations` für `en` und `de`.

### Projektstruktur

```text
lib/
├── main.dart                         # App-Einstiegspunkt
├── app/
│   ├── logbook_app.dart              # Root-App, Sprach-/Theme-Controller, DB-Initialisierung
│   └── theme/                        # Theme-Tokens, Maße, Material You & Dunkel-/Hell-Paletten
├── core/
│   ├── database/                     # Drift-Schema, Migrationen (v1–v21), DAOs, SQLCipher-Opener
│   ├── models/                       # DailyProtocolLog, TensionPoint, CrisisAnalysis, DissociationEntry, LogbookConfig
│   └── utils/                        # Zyklusbasierte Datums-Keys (YYYYMMDD)
├── features/
│   ├── backup/                       # AES-256-GCM .logbook Export/Import-Service
│   ├── chain_analysis/               # Kategorieauswahl, 5-Schritte-Verhaltensanalyse & Dissoziationstagebuch
│   ├── crisis/                       # Krisen-Sicherheitsblatt & Notfallkoffer-Overlay
│   ├── daily_goal/                   # Wochen-Tagesziele-Tab (Tagesziel)
│   ├── daily_protocol/               # Tagesprotokoll-Tab (Slider, Toggles, eigene Einträge) + widgets/
│   ├── home/                         # 5-Tab NavigationBar-Shell, LogbookController & Inline-Einstellungen
│   ├── notifications/                # Lokaler Erinnerungs-Service
│   ├── reports/                      # A4-Querformat-Vektor-PDF-Generator
│   ├── review/                       # Wochenmatrix, stündliche Durchschnittswerte & PDF-Export + widgets/
│   ├── shared/                       # Wiederverwendbare UI-Komponenten (DaySelector, TabNotificationCard, TabSettingsCard, AppSnackBar)
│   ├── skills/                       # Skills-Bibliothek, 5-Slot Skillskette & interaktive Übungen
│   └── tension_curve/                # 24h-Spannungskurve, CustomPainter & widgets/
└── l10n/                             # Englische & deutsche ARB-Lokalisierungen (App + skills/)
test/                                 # Unit- und Widget-Tests (l10n, PDF, Theme, DB, Backup, Controller, Skills)
```
