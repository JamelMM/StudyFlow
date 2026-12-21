# StudyFlow

StudyFlow is an offline-first learning application built with Flutter. It
organizes learning material, supports focused quizzes, and provides AP1
practice exams with immediate explanations. An ASP.NET Core backend exists in
the same repository and will be connected after the V1 local data model is
stable.

```text
StudyFlow/
|-- backend/      ASP.NET Core Web API and PostgreSQL persistence
|-- frontend/     Flutter application and local ToStore database
`-- README.md
```

The current usable application is the Flutter frontend. It works without a
backend and stores its data locally.

[Open StudyFlow in your browser](https://jamelmm.github.io/StudyFlow/) |
[Frontend documentation](frontend/README.md) |
[Screenshot archive](frontend/README.md#screenshot-archive) |
[AP1 content review / Inhaltspruefung](frontend/docs/content/ap1-content-review.md)

---

## English

### Product Structure

Study Mode uses the following content hierarchy:

```text
Subject
`-- Topic
    |-- Subtopic
    |   `-- Study Notes
    `-- Topic Quiz
        `-- Questions classified by Subtopic
```

A Topic Quiz can be started with one, several, or all of its Subtopics. This
supports both focused practice and mixed revision without duplicating quizzes.

Exam Mode uses a separate model:

```text
Exam Section
|-- Exam Tips
`-- Practice Exams
    `-- Questions and answer options
```

Practice Exam questions can optionally reference a Subtopic. This classification
will later support weakness detection and direct recommendations to the relevant
Study Mode content.

### Current Frontend Features

- Offline-first local use with ToStore persistence
- Subjects, Topics, Subtopics, and Markdown Study Notes
- Local create, edit, and delete flows for Study Mode content
- One Topic Quiz containing questions classified by Subtopic
- Selection of one, multiple, or all Subtopics before starting a quiz
- Randomized quiz questions and answer options
- Immediate correct/incorrect feedback and Markdown explanations
- Quiz result screen with score, percentage, and retry
- No fixed maximum number of quiz questions
- Exam Sections and Markdown Exam Tips
- Practice Exam CRUD for exams, questions, and answer options
- Practice Exam validation with at least three options and exactly one correct answer
- Complete Practice Exam simulation with previous/next navigation
- Preserved answers, immediate feedback, explanations, and final results
- Persisted Practice Exam attempts, selected answers, history, and weakness analysis
- Flashcards with animated reveal and Again, Hard, Good, and Easy scheduling
- Global due-card review queue with persisted progress
- Swipe dashboard for direct access to Study, Quizzes, Cards, and Exams
- Global Quiz and Flashcard libraries grouped by Subject and Topic
- Stable daily Study Note, Quiz, and Flashcard suggestions with Subject filters
- JSON import from pasted text or a selected file
- JSON content export from Settings, reusable with the importer
- Bundled FIAE material: 670 notes, 59 quizzes, 1,449 flashcards and 12 AP1
  simulations. Separate packs include 15 WiSo simulations and 12 AP2 simulations
  with two parts each (24 exam blocks).
- New nested Subtopic seed format and legacy seed compatibility
- Batched JSON import for Practice Exams and Flashcards with duplicate protection
- Compensating rollback when a multi-level import fails
- Responsive phone, tablet, and desktop layouts
- Light and dark themes
- Custom StudyFlow launcher icon
- Riverpod providers, streams, and controllers
- Repository contracts with ToStore-backed implementations

### JSON Seed Import

The current seed format supports:

- Subjects
- Topics
- Subtopics
- Study Notes
- Topic Quizzes
- Questions with Subtopic classification
- Answer options
- Optional Markdown explanations
- Exam Sections and Exam Tips
- Practice Exams, questions, and answer options
- Flashcards without initial progress

Legacy Topics that contain `studyNotes` directly are still accepted. Their
notes are placed in an automatically created `General` Subtopic. In the new
format every quiz question references a Subtopic by its exact name.

The canonical example is:

- [`frontend/docs/study-seed-subtopics-example.json`](frontend/docs/study-seed-subtopics-example.json)

High-volume records are inserted in bounded batches. Reimports reuse matching
parents and skip matching content, while a failed multi-level import removes
the records it created in reverse order. Attempt history and Flashcard progress
remain user-generated data and are not part of a seed.

### Local Database

The current Subtopic schema uses the versioned local database
`studyflow_v2`. The app does not open old pre-V1 database files because their
records could not be migrated safely to the required Subtopic foreign keys.
The files are not deleted, but their data must be converted and imported
manually. This is separate from loading the bundled library.

### Frontend Architecture

```text
Flutter Screen
-> Riverpod Controller / Application Use Case
-> Repository Contract
-> ToStore Repository
-> Local ToStore Database
```

Main frontend folders:

```text
frontend/lib/
|-- core/                    Shared database, theme, and UI building blocks
|-- features/
|   |-- app_shell/           Startup and mode selection
|   |-- exam/                Exam Sections, Tips, and Practice Exams
|   |-- flashcards/          Card management, scheduling, and review
|   |-- quiz/                Topic quizzes and quiz play
|   |-- seed_import/         JSON parsing, validation, and import UI
|   `-- study_content/       Subjects, Topics, Subtopics, and Study Notes
`-- main.dart
```

StudyFlow originally grouped every model, provider, controller, repository, and
screen in a global technical folder. As the application grew, changing one
workflow required searching across many unrelated directories. The frontend now
uses a feature-first structure: files that change together live together.

Larger features keep internal `domain`, `data`, `application`, and
`presentation` layers. This preserves repository abstractions and dependency
direction without introducing a separate feature for every entity. Shared code
belongs in `core` only when it is genuinely used by multiple features.

### Current Backend Status

The backend is an ASP.NET Core Web API organized into API, Application, Domain,
and Infrastructure projects. It already contains the first Subject, Topic, and
Study Note endpoints with Entity Framework Core and PostgreSQL. Backend work is
paused until the V1 frontend models, Practice Exam history, and JSON contracts
are stable.

### Verification

Use the following commands to verify the frontend:

```powershell
flutter analyze
flutter test
```

The suite covers seed parsing and validation, Practice Exam workflows and
attempt persistence, weakness analysis, Flashcard scheduling, daily content
selection, batching, rollback, and Subtopic selection.

### Run the Frontend

The [web app](https://jamelmm.github.io/StudyFlow/) works in the browser and can
also be added to the home screen. Open it online first to prepare offline use.
The library starts empty: import FIAE material (including AP1), WiSo, or AP2 from the import
screen (needs a connection). Browser data are local and do not sync with the APK.
See [PWA build and deployment](frontend/README.md#pwa-build-and-deployment) for the
local build and the manual GitHub Pages workflow.
The [legal notice](https://jamelmm.github.io/StudyFlow/impressum.html) and
[privacy notice](https://jamelmm.github.io/StudyFlow/datenschutz.html) are also available in Settings.

```powershell
cd frontend
flutter pub get
flutter run
```

Build the Android release APK:

```powershell
flutter build apk --release
```

Output:

```text
frontend/build/app/outputs/flutter-apk/app-release.apk
```

The APK is built in release mode but uses the debug signing key. It is for testing,
not for Google Play distribution.

### Remaining V1 Work

- Verify installation, the first import, and offline use in Safari on a physical iPhone
- Verify the first import and preserve existing data when updating the Android APK

---

## Deutsch

### Produktstruktur

Der Study Mode verwendet folgende Hierarchie:

```text
Subject
`-- Topic
    |-- Subtopic
    |   `-- Study Notes
    `-- Topic Quiz
        `-- Nach Subtopic klassifizierte Fragen
```

Vor dem Start eines Topic Quiz koennen ein, mehrere oder alle Subtopics
ausgewaehlt werden. Dadurch sind gezielte Tests und gemischte Wiederholungen mit
demselben Fragenbestand moeglich.

Der Exam Mode verwendet ein getrenntes Modell:

```text
Exam Section
|-- Exam Tips
`-- Practice Exams
    `-- Fragen und Antwortoptionen
```

Practice-Exam-Fragen koennen optional einem Subtopic zugeordnet werden. Diese
Klassifizierung soll spaeter Schwaechen erkennen und direkt zu passenden
Study-Mode-Inhalten fuehren.

### Aktuelle Frontend-Funktionen

- Offline-first Nutzung mit lokaler ToStore-Persistenz
- Subjects, Topics, Subtopics und Markdown Study Notes
- Lokales Erstellen, Bearbeiten und Loeschen von Lerninhalten
- Topic Quiz mit nach Subtopic klassifizierten Fragen
- Auswahl von einem, mehreren oder allen Subtopics vor einem Quiz
- Zufallsreihenfolge fuer Quizfragen und Antworten
- Sofortiges Richtig/Falsch-Feedback und Markdown-Erklaerungen
- Ergebnisbildschirm mit Punktzahl, Prozentwert und Wiederholen
- Keine feste maximale Anzahl von Quizfragen
- Exam Sections und Markdown Exam Tips
- CRUD fuer Practice Exams, Fragen und Antwortoptionen
- Validierung mit mindestens drei Optionen und genau einer richtigen Antwort
- Vollstaendige Practice-Exam-Simulation mit Zurueck/Weiter-Navigation
- Gespeicherte Antworten, direktes Feedback, Erklaerungen und Ergebnis
- Persistierte Versuche, ausgewaehlte Antworten, Verlauf und Schwachstellenanalyse
- Karteikarten mit Animation sowie Again, Hard, Good und Easy
- Globale Warteschlange fuer faellige Karten mit gespeichertem Fortschritt
- Wischbares Dashboard fuer Study, Quizzes, Cards und Exams
- Globale Quiz- und Kartenbibliotheken nach Subject und Topic
- Stabile taegliche Vorschlaege mit Subject-Filtern
- JSON-Import ueber Text oder Dateiauswahl
- Wieder importierbarer JSON-Export ueber die Einstellungen
- Mitgeliefertes FIAE-Lernmaterial: 670 Notizen, 59 Quizze, 1.449 Karteikarten
  und 12 AP1-Simulationen. Separate Pakete enthalten 15 WiSo-Simulationen und
  12 AP2-Simulationen mit je zwei Teilen (24 Pruefungsbloecke).
- Neues verschachteltes Subtopic-Format und Kompatibilitaet mit alten Seeds
- Batch-Import fuer Practice Exams und Karteikarten mit Duplikatschutz
- Kompensierender Rollback bei fehlgeschlagenen mehrstufigen Importen
- Responsive Layouts fuer Smartphone, Tablet und Desktop
- Light Mode, Dark Mode und eigenes App-Icon
- Riverpod-Provider, Streams und Controller
- Repository-Vertraege mit ToStore-Implementierungen

### JSON-Seed-Import

Das aktuelle Format unterstuetzt Subjects, Topics, Subtopics, Study Notes,
Topic Quizzes, klassifizierte Fragen, Antwortoptionen, optionale
Markdown-Erklaerungen, Exam Sections, Exam Tips, Practice Exams und
Karteikarten ohne initialen Fortschritt.

Alte Topics mit direkten `studyNotes` bleiben gueltig. Beim Import werden diese
Notizen einem automatisch erstellten Subtopic `General` zugeordnet. Im neuen
Format verweist jede Quizfrage ueber den exakten Namen auf ein vorhandenes
Subtopic.

Das verbindliche Beispiel befindet sich hier:

- [`frontend/docs/study-seed-subtopics-example.json`](frontend/docs/study-seed-subtopics-example.json)

Grosse Datenmengen werden in begrenzten Batches geschrieben. Reimporte verwenden
passende Elternelemente erneut und ueberspringen identische Inhalte. Bei einem
Fehler werden neu erstellte Datensaetze in umgekehrter Reihenfolge entfernt.
Versuche und Karteikartenfortschritt bleiben nutzergenerierte Daten.

### Lokale Datenbank

Das aktuelle Subtopic-Schema verwendet die versionierte lokale Datenbank
`studyflow_v2`. Alte Pre-V1-Datenbankdateien werden nicht geoeffnet, weil die
erforderlichen Subtopic-Fremdschluessel nicht sicher migriert werden konnten.
Die Dateien werden nicht geloescht; ihre Inhalte muessen konvertiert und
manuell importiert werden. Das Laden der Startbibliothek ist davon getrennt.

### Architektur

```text
Flutter Screen
-> Riverpod Controller / Application Use Case
-> Repository Contract
-> ToStore Repository
-> Lokale ToStore-Datenbank
```

Das Frontend ist nach Features organisiert:

```text
frontend/lib/
|-- core/                    Gemeinsame Datenbank-, Theme- und UI-Bausteine
|-- features/
|   |-- app_shell/           Start und Modusauswahl
|   |-- exam/                Exam Sections, Tips und Practice Exams
|   |-- flashcards/          Kartenverwaltung, Planung und Wiederholung
|   |-- quiz/                Topic Quizzes und Quiz-Ablauf
|   |-- seed_import/         JSON-Parsing, Validierung und Import
|   `-- study_content/       Subjects, Topics, Subtopics und Study Notes
`-- main.dart
```

Urspruenglich lagen Modelle, Provider, Controller, Repositories und Screens in
globalen technischen Ordnern. Mit wachsendem Umfang mussten Aenderungen an
einem Ablauf in vielen getrennten Ordnern gesucht werden. Deshalb liegen jetzt
alle Dateien, die zu einem Feature gehoeren und gemeinsam geaendert werden, am
selben Ort.

Groessere Features behalten intern die Schichten `domain`, `data`,
`application` und `presentation`. Gemeinsamer Code kommt nur dann nach `core`,
wenn er tatsaechlich von mehreren Features verwendet wird.

### Backend-Stand

Das ASP.NET-Core-Backend ist in API, Application, Domain und Infrastructure
aufgeteilt. Erste Endpunkte fuer Subjects, Topics und Study Notes sowie EF Core
und PostgreSQL sind vorhanden. Die Backend-Arbeit wird fortgesetzt, sobald die
V1-Modelle, der Practice-Exam-Verlauf und die JSON-Vertraege stabil sind.

### Pruefung und Ausfuehrung

Die [Web-App](https://jamelmm.github.io/StudyFlow/) laeuft im Browser und kann
zum Startbildschirm hinzugefuegt werden. Fuer die Offline-Nutzung zuerst online
oeffnen. Die Bibliothek startet leer; FIAE-Lernmaterial (inkl. AP1), WiSo und AP2 werden ueber den
Importbildschirm geladen (Internetverbindung noetig).
Browser-Daten bleiben lokal und werden nicht mit der APK synchronisiert.
[Impressum](https://jamelmm.github.io/StudyFlow/impressum.html) und
[Datenschutzerklaerung](https://jamelmm.github.io/StudyFlow/datenschutz.html)
sind auch in den Einstellungen verfuegbar.
Der [PWA-Build und die Veroeffentlichung](frontend/README.md#pwa-build-und-veroeffentlichung)
sind im Frontend-README dokumentiert.

```powershell
cd frontend
flutter pub get
flutter analyze
flutter test
flutter run
```

Release-APK erstellen:

```powershell
flutter build apk --release
```

Die APK wird im Release-Modus gebaut, aber mit dem Debug-Schluessel signiert.
Sie ist fuer Tests gedacht, nicht fuer die Verteilung ueber Google Play.

### Noch offen fuer V1

- Installation, Erstimport und Offline-Nutzung in Safari auf einem iPhone pruefen
- Erstimport und Datenerhalt beim Update der Android-APK pruefen
