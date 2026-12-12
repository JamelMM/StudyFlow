# StudyFlow Frontend

The StudyFlow frontend is an offline-first Flutter application for organizing
learning material, running focused quizzes, and practising short exams. It uses
ToStore for local persistence and is intentionally independent from the ASP.NET
Core backend during V1 development.

## English

### Current Features

#### Study Mode

- Create, edit, and delete Subjects, Topics, and Subtopics
- Organize Markdown Study Notes inside Subtopics
- Create one question bank / Quiz for each Topic
- Classify every quiz question with a Subtopic
- Select one, several, or all Subtopics before starting a quiz
- Create and edit Markdown questions, answers, and explanations
- Enforce a single correct answer per question
- Randomize questions and answer options during quiz play
- Show immediate correct/incorrect feedback and explanations
- Navigate through quizzes and view final score and percentage
- Retry a quiz with the same Subtopic selection
- Use quizzes without a fixed question limit

#### Exam Mode

- Create, edit, and delete Exam Sections such as AP1 and AP2
- Create and read Markdown Exam Tips
- Create, edit, and delete Practice Exams
- Configure passing percentage and optional duration
- Create and edit Practice Exam questions and explanations
- Optionally associate exam questions with a Subtopic
- Create, edit, and delete answer options
- Require at least three options and exactly one correct answer
- Run complete Practice Exam simulations offline
- Move backwards and forwards while preserving selected answers
- Show immediate feedback, explanations, final score, and percentage
- Persist completed attempts and selected answers
- Browse attempt history and inspect previous results
- Calculate accuracy and weaknesses by Subtopic and Topic
- Recommend relevant notes and filtered quizzes after mistakes

#### Flashcards

- Create, edit, and delete Flashcards inside Subtopics
- Review all due cards from one global queue
- Reveal answers with a card-flip animation
- Rate cards with Again, Hard, Good, and Easy
- Schedule reviews from persisted progress and review intervals
- Browse untracked daily cards selected from one or more Subjects
- Open a global library grouped by Subject and Topic

#### Shared Application Features

- Offline ToStore persistence with foreign keys and cascade rules
- Riverpod repository, stream, controller, and use-case providers
- Repository contracts separating UI and persistence
- JSON import from pasted text or a selected `.json` file
- Swipe dashboard with direct Study, Quiz, Card, and Exam access
- Stable daily Study Note, Quiz, and Flashcard suggestions
- Subject filters for daily Quiz and Flashcard sessions
- Responsive layouts for phone and tablet orientations
- Light and dark themes
- Markdown rendering
- Custom Android, iOS, and Windows launcher icon
- Shared buttons, empty states, SnackBars, and responsive layout widgets

### Screenshots

| Study | Quizzes |
| --- | --- |
| ![Study dashboard](docs/screenshots/dashboard-study.png) | ![Quizzes dashboard](docs/screenshots/dashboard-quizzes.png) |

| Flashcards | Exams |
| --- | --- |
| ![Flashcards dashboard](docs/screenshots/dashboard-cards.png) | ![Exams dashboard](docs/screenshots/dashboard-exams.png) |

| Landscape dashboard | Flashcard study |
| --- | --- |
| ![Landscape dashboard](docs/screenshots/dashboard-study-landscape.png) | ![Landscape flashcard study](docs/screenshots/flashcard-study-landscape.png) |

| Quiz play | Language settings |
| --- | --- |
| ![Landscape quiz](docs/screenshots/quiz-play-landscape.png) | ![Language settings](docs/screenshots/settings-spanish.png) |

The complete visual QA set, including dark mode, Spanish localization, and
landscape dialogs, is available in [`docs/screenshots`](docs/screenshots).

### App Flow

```text
StartScreen
-> Swipe dashboard
   -> Study Mode
      -> Daily Study Notes
      -> SubjectsScreen
         -> TopicsScreen
            -> TopicDetailScreen
               -> SubtopicsScreen
                  -> SubtopicDetailScreen
                     -> StudyNotesScreen
                        -> NoteScreen
               -> QuizzesScreen
                  -> Subtopic selection
                  -> QuizPlayScreen
                     -> QuizResultScreen
                  -> QuizQuestionsScreen
                     -> QuestionDetailScreen
   -> Quizzes -> Global Subject / Topic library or daily suggestions
   -> Cards -> Global Subject / Topic library, daily cards, or due queue
   -> Exam Mode
      -> ExamSectionsScreen
         -> ExamSectionDetailScreen
            -> Exam Tips
            -> Practice Exams
               -> Question and answer management
               -> PracticeExamPlayScreen
                  -> PracticeExamResultScreen
            -> History -> Attempt detail and weakness recommendations
```

### Data Model

```text
Subject 1 --- * Topic
Topic   1 --- * Subtopic
Subtopic 1 -- * StudyNote

Topic 1 ----- 0..1 Quiz
Quiz 1 ------ * Question
Subtopic 1 -- * Question
Question 1 -- * AnswerOption

ExamSection 1 --- * ExamTip
ExamSection 1 --- * PracticeExam
PracticeExam 1 -- * PracticeExamQuestion
PracticeExamQuestion 1 -- * PracticeExamAnswerOption
Subtopic 0..1 --- * PracticeExamQuestion

Subtopic 1 ------ * Flashcard
Flashcard 1 ----- 0..1 FlashcardProgress

PracticeExam 1 -- * ExamAttempt
ExamAttempt 1 --- * ExamAttemptAnswer
```

Deleting a Subtopic deletes its Study Notes and regular quiz questions. A
Practice Exam question is preserved and its optional Subtopic reference is set
to `null`.

### Project Structure

```text
frontend/
|-- docs/
|   |-- architecture/
|   |-- screenshots/
|   `-- study-seed-subtopics-example.json
|-- lib/
|   |-- core/
|   |   |-- database/            ToStore setup and schemas
|   |   |-- theme/               Light and dark Material themes
|   |   `-- widgets/             UI shared by multiple features
|   |-- features/
|   |   |-- app_shell/           Startup and mode selection
|   |   |-- exam/                Exam Mode and Practice Exams
|   |   |-- flashcards/          Card CRUD, scheduling, and review
|   |   |-- quiz/                Topic quizzes and quiz play
|   |   |-- seed_import/         JSON parsing, validation, and import UI
|   |   `-- study_content/       Subject to Study Note hierarchy
|   `-- main.dart
|-- test/                        Tests grouped by feature
|-- pubspec.yaml
`-- README.md
```

#### Architecture Decision: Feature First

The first implementation used global folders such as `models`, `providers`,
`controllers`, `repositories`, and `screens`. That layout was easy to start
with, but a single product change eventually required navigating through many
folders containing unrelated files.

StudyFlow now groups code by product capability. A developer working on a quiz,
an exam, content management, or seed import can find the complete flow under one
feature. Larger features use the following internal layers:

```text
feature/
|-- domain/         Models and repository contracts
|-- data/           ToStore repository implementations
|-- application/    Controllers, providers, and use cases
`-- presentation/   Screens and feature-specific widgets
```

This is a pragmatic feature-first architecture rather than strict Clean
Architecture. Layer boundaries remain useful, but they serve the product flow
instead of scattering it. `core` is reserved for infrastructure and UI that is
actually shared by more than one feature.

The main data flow is:

```text
Screen
-> Riverpod Controller / Application Use Case
-> Repository Contract
-> ToStore Repository
-> Local Database
```

### JSON Seed Import

The importer currently supports:

- Subjects, Topics, and Subtopics
- Markdown Study Notes inside Subtopics
- One Topic Quiz with questions classified by Subtopic
- Answer options and optional Markdown explanations
- Exam Sections and Markdown Exam Tips

Canonical example:

- [Subtopic seed example](docs/study-seed-subtopics-example.json)

A new-format Topic looks like this:

```json
{
  "name": "Programmiergrundlagen",
  "subtopics": [
    {
      "name": "Objektorientierte Programmierung",
      "studyNotes": []
    }
  ],
  "quiz": {
    "name": "Programmiergrundlagen Quiz",
    "questions": [
      {
        "subtopic": "Objektorientierte Programmierung",
        "markdownText": "What does encapsulation protect?",
        "explanationMarkdown": "It protects the internal object state.",
        "answerOptions": [
          {
            "markdownText": "The internal state",
            "isCorrect": true
          },
          {
            "markdownText": "The package manager",
            "isCorrect": false
          }
        ]
      }
    ]
  }
}
```

Legacy Topics containing `studyNotes` directly remain valid. Their notes are
placed in an automatically created `General` Subtopic. With multiple Subtopics,
every question must name an existing Subtopic from the same Topic.

The importer supports Study content, Flashcards, Exam Tips, and Practice Exams.
High-volume child records are inserted in chunks of at most 250 rows. The whole
operation records every created item and rolls them back in reverse order when
any write fails. Each batch is written atomically by ToStore.
Reimporting reuses matching parent entities and skips matching Flashcards.

#### Importer Engineering Note

Android verification exposed two ToStore edge cases: timestamp-based primary
key generation can fail transiently while its ID pool is warming up, and a
global transaction cannot validate a batched child foreign key against a parent
created earlier in that same transaction. The importer now retries only the
known transient key-generation errors, writes atomic chunks, and records every
created item for reverse-order compensating rollback. Real persistence and
validation errors still fail immediately and are shown in the import screen.

The investigation, trade-offs, and rejected global-transaction approach are
documented in [JSON Seed Import Plan](docs/architecture/json-seed-import-plan.md#implementation-retrospective-tostore-batches-and-foreign-keys).

### Local Database Version

The Subtopic schema uses `studyflow_v2`. This clean database version was
introduced because ToStore cannot safely add required Subtopic foreign keys to
already populated pre-V1 tables. Existing old database files are not deleted,
but their content is not read by V2 and must be imported through a converted
seed.

### Verification

```powershell
flutter analyze
flutter test
```

The suite covers:

- Old and new JSON seed formats
- Optional question explanations
- Unknown Subtopic rejection
- Practice Exam data loading and validation
- Practice Exam controllers
- Attempt persistence and rollback
- Weakness calculation and recommendations
- Flashcard scheduling and the global review queue
- Batched seed parsing, validation, and compensating rollback
- Subtopic selection behaviour
- Stable daily Study Note, Quiz, and Flashcard selection

### Run and Build

```powershell
flutter pub get
flutter run
```

Generate the Android release APK:

```powershell
flutter build apk --release
```

Output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

The current application version is `1.0.0+1`.

### Next V1 Steps

Estimated remaining effort: **4-7 focused development days**. The current goal
is an Android V1 release candidate between **December 14 and 18, 2026**, with a
buffer until **December 20, 2026** for device-only issues.

#### Main Navigation And Daily Use

- [x] Persist Practice Exam attempts and selected answers
- [x] Add attempt history, detail, and weakness analysis
- [x] Add Flashcards with Again, Hard, Good, and Easy
- [x] Add a global due-card review queue
- [x] Prototype swipe navigation for Study, Quizzes, Cards, and Exams
- [x] Replace the old mode-selection screen with the approved swipe dashboard
- [x] Add a global Quiz library grouped by Subject and Topic
- [x] Add a global Flashcard library grouped by Subject and Topic
- [x] Add Subject filters and stable daily Quiz and Flashcard suggestions
- [x] Replace Study dashboard placeholders with rotating daily Study Notes

#### Import And Real Data

- [x] Import Practice Exams and Flashcards from JSON
- [x] Add import rollback, duplicate protection, and batched writes
- [ ] Reset the emulator and import the complete seed followed by Flashcards
- [ ] Verify that partial reimports preserve Notes, Quizzes, and existing data
- [ ] Test one complete large StudyFlow seed on a physical Android device

#### Release QA

- [ ] Run the complete test suite and static analysis on the release candidate
- [ ] Verify portrait, landscape, dark mode, small phone, and tablet layouts
- [ ] Verify large-import and 800+ Flashcard performance on a real device
- [x] Remove preview-only navigation and obsolete mode-selection code
- [ ] Finish the complete Android smoke test without losing data
- [ ] Generate and distribute the final V1 release APK

#### After Android V1

- [ ] Build and validate the first Windows desktop release
- [ ] Prepare iOS signing and device testing when a Mac is available

---

## Deutsch

### Aktuelle Funktionen

#### Study Mode

- Subjects, Topics und Subtopics erstellen, bearbeiten und loeschen
- Markdown Study Notes innerhalb von Subtopics organisieren
- Einen gemeinsamen Fragenbestand pro Topic verwalten
- Jede Quizfrage einem Subtopic zuordnen
- Vor dem Quiz ein, mehrere oder alle Subtopics auswaehlen
- Fragen, Antworten und Erklaerungen als Markdown verwalten
- Genau eine richtige Antwort pro Frage sicherstellen
- Fragen und Antwortoptionen zufaellig anordnen
- Direktes Richtig/Falsch-Feedback und Erklaerungen anzeigen
- Ergebnis mit Punktzahl und Prozentwert anzeigen
- Quiz mit derselben Subtopic-Auswahl wiederholen
- Quizze ohne feste maximale Fragenanzahl verwenden

#### Exam Mode

- Exam Sections wie AP1 und AP2 verwalten
- Markdown Exam Tips verwalten
- Practice Exams erstellen, bearbeiten und loeschen
- Bestehensgrenze und optionale Dauer konfigurieren
- Fragen, Erklaerungen und Antwortoptionen verwalten
- Exam-Fragen optional einem Subtopic zuordnen
- Mindestens vier Optionen und genau eine richtige Antwort validieren
- Practice Exams vollstaendig offline durchfuehren
- Mit erhaltenen Antworten vor- und zuruecknavigieren
- Direktes Feedback, Erklaerungen und Endergebnis anzeigen

- Abgeschlossene Versuche und ausgewaehlte Antworten persistieren
- Verlauf und fruehere Ergebnisse anzeigen
- Accuracy und Schwaechen nach Subtopic und Topic berechnen
- Passende Notizen und gefilterte Quizzes nach Fehlern empfehlen

#### Karteikarten

- Karteikarten innerhalb von Subtopics erstellen, bearbeiten und loeschen
- Faellige Karten ueber eine globale Warteschlange wiederholen
- Antworten mit einer Kartenanimation aufdecken
- Mit Again, Hard, Good und Easy bewerten
- Fortschritt und naechsten Termin lokal speichern
- Taegliche Karten aus ausgewaehlten Subjects ohne Fortschrittsaenderung ansehen
- Globale Bibliothek nach Subject und Topic verwenden

#### Gemeinsame Funktionen

- Lokale ToStore-Persistenz mit Foreign Keys und Cascade-Regeln
- Riverpod-Provider, Streams, Controller und Use Cases
- Repository-Vertraege zwischen UI und Persistenz
- JSON-Import ueber Text oder Dateiauswahl
- Wischbares Dashboard mit direktem Zugriff auf alle vier Modi
- Stabile taegliche Vorschlaege fuer Notes, Quizzes und Karteikarten
- Subject-Filter fuer taegliche Quiz- und Kartensitzungen
- Responsive Layouts fuer Smartphone und Tablet
- Light Mode und Dark Mode
- Markdown-Darstellung
- Eigenes App-Icon

### App-Ablauf

```text
StartScreen
-> Wischbares Dashboard
   -> Study Mode
      -> Taegliche Study Notes
      -> Subjects -> Topics -> Subtopics -> Study Notes
   -> Quizzes -> Globale Bibliothek oder taegliche Vorschlaege
   -> Cards -> Globale Bibliothek, taegliche Karten oder faellige Karten
   -> Exam Mode
      -> Exam Sections
         -> Tips
         -> Practice Exams -> Simulation -> Ergebnis
         -> History -> Versuchdetails und Empfehlungen
```

### JSON-Import

Das neue Format verwendet die Hierarchie:

```text
Subject -> Topic -> Subtopic -> Study Note
```

Das Topic besitzt weiterhin das Quiz. Jede Quizfrage verweist ueber `subtopic`
auf den exakten Namen eines Subtopics im selben Topic. Das verbindliche Beispiel
befindet sich unter:

- [Subtopic-Seed-Beispiel](docs/study-seed-subtopics-example.json)

Alte Topics mit direkten `studyNotes` bleiben kompatibel. Ihre Notizen werden
beim Import einem automatisch erzeugten Subtopic `General` zugeordnet.

Der Importer unterstuetzt Lerninhalte, Karteikarten, Pruefungstipps und Practice
Exams. Grosse Kind-Datensaetze werden in Bloecken von maximal 250 Zeilen
geschrieben. Jedes neu angelegte Element wird protokolliert und bei einem Fehler
in umgekehrter Reihenfolge entfernt; ToStore schreibt jeden Batch atomar.
Vorhandene Elternelemente und identische Karteikarten werden beim erneuten
Import wiederverwendet.

#### Technische Erkenntnis Zum Importer

Die Android-Pruefung zeigte zwei ToStore-Randfaelle: Die zeitbasierte
Primaerschluessel-Erzeugung kann waehrend des Aufbaus ihres ID-Pools kurzzeitig
fehlschlagen. Ausserdem kann eine globale Transaktion den Fremdschluessel eines
Batch-Kinddatensatzes nicht gegen ein zuvor in derselben Transaktion erzeugtes
Elternelement pruefen. Der Importer wiederholt deshalb nur bekannte temporaere
Schluesselfehler, schreibt atomare Bloecke und protokolliert alle neuen Elemente
fuer einen kompensierenden Rollback in umgekehrter Reihenfolge. Echte
Persistenz- und Validierungsfehler werden weiterhin sofort angezeigt.

Untersuchung und Abwaegungen stehen im
[JSON Seed Import Plan](docs/architecture/json-seed-import-plan.md#implementation-retrospective-tostore-batches-and-foreign-keys).

### Lokale Datenbank

Das aktuelle Schema verwendet `studyflow_v2`. Die neue lokale Datenbank startet
leer, weil erforderliche Subtopic-Fremdschluessel nicht sicher in bereits
gefuellte Pre-V1-Tabellen eingefuegt werden konnten. Alte Datenbankdateien werden
nicht geloescht; ihre Inhalte muessen ueber einen konvertierten Seed erneut
importiert werden.

### Architekturentscheidung: Feature First

Die erste Version verwendete globale Ordner fuer Modelle, Provider, Controller,
Repositories und Screens. Das war am Anfang einfach, fuehrte aber spaeter dazu,
dass eine funktionale Aenderung ueber viele Ordner mit nicht zusammengehoerigen
Dateien verteilt war.

Der Code ist deshalb jetzt nach Produktfunktionen organisiert: `study_content`,
`quiz`, `exam`, `flashcards`, `seed_import` und `app_shell`. Groessere Features behalten intern
die Schichten `domain`, `data`, `application` und `presentation`. Dadurch bleibt
die Abhaengigkeitsrichtung nachvollziehbar, waehrend alle Dateien eines Ablaufs
nah beieinander liegen. `core` enthaelt nur Datenbank-, Theme- und UI-Code, der
wirklich von mehreren Features gemeinsam genutzt wird.

Diese Struktur ist bewusst pragmatisch und keine starre Clean Architecture. Sie
soll die Suche nach Dateien vereinfachen, zusammengehoerige Aenderungen buendeln
und neue Funktionen wie Verlauf, Karteikarten und Wiederholungsplanung klar
abgrenzen.

### Pruefung, Start und Build

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

Android-Release-APK erstellen:

```powershell
flutter build apk --release
```

Die Tests decken Import, Practice Exams, Versuche, Schwachstellenanalyse,
Karteikartenplanung, taegliche Inhaltsauswahl, Batch-Schreiben und Rollback ab.
Die App-Version ist `1.0.0+1`.

### Naechste V1-Schritte

Geschaetzter Restaufwand: **4-7 konzentrierte Entwicklungstage**. Das aktuelle
Ziel ist ein Android-V1-Release-Candidate zwischen dem **14. und 18. Dezember
2026**, mit Puffer bis zum **20. Dezember 2026** fuer Probleme, die nur auf
echten Geraeten auftreten.

#### Hauptnavigation und taegliche Nutzung

- [x] Practice-Exam-Versuche und ausgewaehlte Antworten persistieren
- [x] Verlauf, Detailansicht und Schwachstellenanalyse implementieren
- [x] Karteikarten mit Again, Hard, Good und Easy implementieren
- [x] Eine globale Warteschlange fuer faellige Karteikarten bereitstellen
- [x] Wischbare Navigation fuer Study, Quizzes, Cards und Exams prototypisieren
- [x] Alte Modusauswahl durch das freigegebene Swipe-Dashboard ersetzen
- [x] Globale Quiz-Bibliothek nach Subjects und Topics gruppieren
- [x] Globale Karteikarten-Bibliothek nach Subjects und Topics gruppieren
- [x] Subject-Filter und stabile taegliche Quiz- und Kartenvorschlaege ergaenzen
- [x] Study-Platzhalter durch rotierende taegliche Study Notes ersetzen

#### Import und echte Daten

- [x] Practice Exams und Karteikarten per JSON importieren
- [x] Import-Rollback, Duplikatschutz und Batch-Import implementieren
- [ ] Emulator zuruecksetzen und kompletten Seed, danach Flashcards importieren
- [ ] Sicherstellen, dass Teilimporte Notes, Quizzes und vorhandene Daten erhalten
- [ ] Einen vollstaendigen grossen Seed auf einem Android-Geraet testen

#### Release-QA

- [ ] Komplette Testsuite und statische Analyse fuer den Release-Candidate ausfuehren
- [ ] Hochformat, Querformat, Dark Mode, kleines Smartphone und Tablet pruefen
- [ ] Grosse Imports und mehr als 800 Karteikarten auf echtem Geraet pruefen
- [x] Reine Preview-Navigation und alte Modusauswahl entfernen
- [ ] Vollstaendigen Android-Smoke-Test ohne Datenverlust abschliessen
- [ ] Die finale V1-APK erstellen und verteilen

#### Nach Android V1

- [ ] Erste Windows-Desktop-Version erstellen und pruefen
- [ ] iOS-Signierung und Geraetetests vorbereiten, sobald ein Mac verfuegbar ist
